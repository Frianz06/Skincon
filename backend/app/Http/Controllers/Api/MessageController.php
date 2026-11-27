<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Consultation;
use App\Models\ConsultationMessage;
use App\Notifications\NewChatMessageNotification;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;

class MessageController extends Controller
{
    /**
     * Get messages for a consultation.
     */
    public function index(Request $request, int $consultationId): JsonResponse
    {
        $user = $request->user();

        $consultation = Consultation::findOrFail($consultationId);

        // Check access
        if ($consultation->patient_id !== $user->id && $consultation->dermatologist_id !== $user->id) {
            return response()->json([
                'success' => false,
                'message' => 'Unauthorized.',
            ], 403);
        }

        $messages = ConsultationMessage::where('consultation_id', $consultationId)
            ->with(['sender', 'product', 'service'])
            ->orderBy('created_at', 'asc')
            ->get();

        // Mark unread messages as read
        ConsultationMessage::where('consultation_id', $consultationId)
            ->where('sender_id', '!=', $user->id)
            ->where('is_read', false)
            ->update([
                'is_read' => true,
                'read_at' => now(),
            ]);

        return response()->json([
            'success' => true,
            'data' => $messages,
        ]);
    }

    /**
     * Send a message in a consultation.
     */
    public function store(Request $request, int $consultationId): JsonResponse
    {
        $user = $request->user();

        $consultation = Consultation::findOrFail($consultationId);

        // Check access
        if ($consultation->patient_id !== $user->id && $consultation->dermatologist_id !== $user->id) {
            return response()->json([
                'success' => false,
                'message' => 'Unauthorized.',
            ], 403);
        }

        // Check if chat is open
        if (!$consultation->is_chat_open) {
            return response()->json([
                'success' => false,
                'message' => 'Chat is not available for this consultation.',
            ], 422);
        }

        $validated = $request->validate([
            'message' => 'required_without:image|nullable|string|max:5000',
            'image' => 'required_without:message|nullable|image|max:5120', // 5MB max
        ]);

        $senderType = $consultation->patient_id === $user->id ? 'patient' : 'dermatologist';
        $messageType = 'text';
        $imagePath = null;
        $imageMetadata = null;

        // Handle image upload
        if ($request->hasFile('image')) {
            $image = $request->file('image');
            $imagePath = $image->store("consultations/{$consultationId}/messages", 'public');
            $messageType = 'image';

            $imageMetadata = [
                'width' => getimagesize($image)[0] ?? null,
                'height' => getimagesize($image)[1] ?? null,
                'size_bytes' => $image->getSize(),
                'mime_type' => $image->getMimeType(),
            ];
        }

        $message = ConsultationMessage::create([
            'consultation_id' => $consultationId,
            'sender_id' => $user->id,
            'sender_type' => $senderType,
            'message_type' => $messageType,
            'message' => $validated['message'] ?? null,
            'image_path' => $imagePath,
            'image_metadata' => $imageMetadata,
        ]);

        $message->load('sender');

        // Notify the other party about the new message
        $recipientId = $consultation->patient_id === $user->id
            ? $consultation->dermatologist_id
            : $consultation->patient_id;

        if ($recipientId) {
            $recipient = \App\Models\User::find($recipientId);
            if ($recipient) {
                $recipient->notify(new NewChatMessageNotification($message));
            }
        }

        // TODO: Broadcast message via Pusher for real-time

        // Acknowledge the patient. Never let this break their actual message.
        if ($senderType === 'patient') {
            try {
                app(\App\Services\ChatAutoReplyService::class)->replyToConsultation($consultation);
            } catch (\Throwable $e) {
                \Illuminate\Support\Facades\Log::error('Consultation auto-reply failed', [
                    'consultation_id' => $consultation->id,
                    'error' => $e->getMessage(),
                ]);
            }
        }

        return response()->json([
            'success' => true,
            'data' => $message,
        ], 201);
    }

    /**
     * Mark a message as read.
     */
    public function markAsRead(Request $request, int $messageId): JsonResponse
    {
        $user = $request->user();

        $message = ConsultationMessage::with('consultation')->findOrFail($messageId);
        $consultation = $message->consultation;

        // Check access
        if ($consultation->patient_id !== $user->id && $consultation->dermatologist_id !== $user->id) {
            return response()->json([
                'success' => false,
                'message' => 'Unauthorized.',
            ], 403);
        }

        // Only mark as read if not the sender
        if ($message->sender_id !== $user->id) {
            $message->markAsRead();
        }

        return response()->json([
            'success' => true,
            'data' => $message,
        ]);
    }

    /**
     * Get unread message count for a consultation.
     */
    public function unreadCount(Request $request, int $consultationId): JsonResponse
    {
        $user = $request->user();

        $consultation = Consultation::findOrFail($consultationId);

        // Check access
        if ($consultation->patient_id !== $user->id && $consultation->dermatologist_id !== $user->id) {
            return response()->json([
                'success' => false,
                'message' => 'Unauthorized.',
            ], 403);
        }

        $count = ConsultationMessage::where('consultation_id', $consultationId)
            ->where('sender_id', '!=', $user->id)
            ->where('is_read', false)
            ->count();

        return response()->json([
            'success' => true,
            'data' => ['count' => $count],
        ]);
    }

    /**
     * Get total unread messages across all active consultations.
     */
    public function totalUnread(Request $request): JsonResponse
    {
        $user = $request->user();

        // Get all active consultation IDs for this user
        $consultationIds = Consultation::where(function ($q) use ($user) {
            $q->where('patient_id', $user->id)
                ->orWhere('dermatologist_id', $user->id);
        })
            ->whereIn('status', ['assigned', 'in_progress'])
            ->pluck('id');

        $count = ConsultationMessage::whereIn('consultation_id', $consultationIds)
            ->where('sender_id', '!=', $user->id)
            ->where('is_read', false)
            ->count();

        return response()->json([
            'success' => true,
            'data' => ['count' => $count],
        ]);
    }

    /**
     * Delete a message (soft delete).
     */
    public function destroy(Request $request, int $messageId): JsonResponse
    {
        $user = $request->user();

        $message = ConsultationMessage::with('consultation')->findOrFail($messageId);

        // Only sender can delete their own message
        if ($message->sender_id !== $user->id) {
            return response()->json([
                'success' => false,
                'message' => 'Unauthorized.',
            ], 403);
        }

        // Can only delete within 5 minutes of sending
        if ($message->created_at->diffInMinutes(now()) > 5) {
            return response()->json([
                'success' => false,
                'message' => 'Messages can only be deleted within 5 minutes of sending.',
            ], 422);
        }

        // Delete image if exists
        if ($message->image_path) {
            Storage::disk('public')->delete($message->image_path);
        }

        $message->delete();

        return response()->json([
            'success' => true,
            'message' => 'Message deleted.',
        ]);
    }

    /**
     * Send a product/service recommendation in the chat.
     */
    public function sendRecommendation(Request $request, int $consultationId): JsonResponse
    {
        $user = $request->user();

        $consultation = Consultation::findOrFail($consultationId);

        // Only dermatologist can send recommendations
        if ($consultation->dermatologist_id !== $user->id) {
            return response()->json([
                'success' => false,
                'message' => 'Only the dermatologist can send recommendations.',
            ], 403);
        }

        // Check if chat is open
        if (!$consultation->is_chat_open) {
            return response()->json([
                'success' => false,
                'message' => 'Chat is not available for this consultation.',
            ], 422);
        }

        $validated = $request->validate([
            'product_id' => 'required_without:service_id|nullable|exists:products,id',
            'service_id' => 'required_without:product_id|nullable|exists:services,id',
            'message' => 'nullable|string|max:1000',
        ]);

        $message = ConsultationMessage::createRecommendation(
            $consultationId,
            $user->id,
            $validated['product_id'] ?? null,
            $validated['service_id'] ?? null,
            $validated['message'] ?? null
        );

        // Load relationships for response
        $message->load(['sender', 'product', 'service']);

        // Notify patient about the recommendation
        $patient = \App\Models\User::find($consultation->patient_id);
        if ($patient) {
            $patient->notify(new NewChatMessageNotification($message));
        }

        return response()->json([
            'success' => true,
            'message' => 'Recommendation sent successfully.',
            'data' => $message,
        ], 201);
    }
}
