<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\CrmConversation;
use App\Models\CrmMessage;
use App\Notifications\NewSupportMessageNotification;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;

class CrmChatController extends Controller
{
    /**
     * Get messages for a conversation (staff side).
     */
    public function index(Request $request, int $conversationId): JsonResponse
    {
        $user = $request->user();

        if (!$user->bypassesRbac() && !$user->can('view_crm_conversations')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $conversation = CrmConversation::where('tenant_id', $user->tenant_id)->findOrFail($conversationId);

        $messages = CrmMessage::where('conversation_id', $conversationId)
            ->with('sender')
            ->orderBy('created_at', 'asc')
            ->get();

        // Auto-mark patient messages as read
        CrmMessage::where('conversation_id', $conversationId)
            ->where('sender_type', CrmMessage::SENDER_PATIENT)
            ->where('is_read', false)
            ->update(['is_read' => true, 'read_at' => now()]);

        return response()->json([
            'success' => true,
            'data' => $messages,
        ]);
    }

    /**
     * Send message as staff.
     */
    public function store(Request $request, int $conversationId): JsonResponse
    {
        $user = $request->user();

        if (!$user->bypassesRbac() && !$user->can('manage_crm_conversations')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $conversation = CrmConversation::where('tenant_id', $user->tenant_id)->findOrFail($conversationId);

        if (!$conversation->isActive()) {
            return response()->json([
                'success' => false,
                'message' => 'This conversation is not active.',
            ], 422);
        }

        $validated = $request->validate([
            'message' => 'required_without:image|nullable|string|max:5000',
            'image' => 'required_without:message|nullable|image|max:5120',
        ]);

        $messageType = CrmMessage::TYPE_TEXT;
        $imagePath = null;
        $imageMetadata = null;

        if ($request->hasFile('image')) {
            $image = $request->file('image');
            $imagePath = $image->store("support/{$conversationId}/messages", 'public');
            $messageType = CrmMessage::TYPE_IMAGE;

            $imageMetadata = [
                'width' => getimagesize($image)[0] ?? null,
                'height' => getimagesize($image)[1] ?? null,
                'size_bytes' => $image->getSize(),
                'mime_type' => $image->getMimeType(),
            ];
        }

        $message = CrmMessage::create([
            'conversation_id' => $conversationId,
            'sender_id' => $user->id,
            'sender_type' => CrmMessage::SENDER_STAFF,
            'message_type' => $messageType,
            'message' => $validated['message'] ?? null,
            'image_path' => $imagePath,
            'image_metadata' => $imageMetadata,
        ]);

        // Update conversation status and timestamp
        $conversation->update([
            'status' => CrmConversation::STATUS_AWAITING_PATIENT,
            'last_message_at' => now(),
        ]);

        $message->load('sender');

        // Notify patient
        $patient = \App\Models\User::find($conversation->user_id);
        if ($patient) {
            $patient->notify(new NewSupportMessageNotification($message, $conversation));
        }

        return response()->json([
            'success' => true,
            'data' => $message,
        ], 201);
    }

    /**
     * Delete a message (sender only, 5-min window).
     */
    public function destroy(Request $request, int $messageId): JsonResponse
    {
        $user = $request->user();

        $message = CrmMessage::with('conversation')->findOrFail($messageId);

        // Only sender can delete
        if ($message->sender_id !== $user->id) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        // 5-minute window
        if ($message->created_at->diffInMinutes(now()) > 5) {
            return response()->json([
                'success' => false,
                'message' => 'Messages can only be deleted within 5 minutes of sending.',
            ], 422);
        }

        if ($message->image_path) {
            Storage::disk('public')->delete($message->image_path);
        }

        $message->delete();

        return response()->json([
            'success' => true,
            'message' => 'Message deleted.',
        ]);
    }
}
