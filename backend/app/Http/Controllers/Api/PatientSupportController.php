<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\CrmConversation;
use App\Models\CrmCustomer;
use App\Models\CrmMessage;
use App\Notifications\NewSupportMessageNotification;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Storage;

class PatientSupportController extends Controller
{
    /**
     * List patient's own support conversations.
     */
    public function index(Request $request): JsonResponse
    {
        $user = $request->user();

        $conversations = CrmConversation::with(['assignee', 'latestMessage.sender', 'tenant.clinics'])
            ->withoutGlobalScope('tenant')
            ->where('user_id', $user->id)
            ->orderByDesc('last_message_at')
            ->orderByDesc('created_at')
            ->paginate($request->get('per_page', 15));

        // Append unread count
        $conversations->getCollection()->transform(function ($conversation) {
            $conversation->unread_count = $conversation->messages()
                ->where('sender_type', CrmMessage::SENDER_STAFF)
                ->where('is_read', false)
                ->count();
            return $conversation;
        });

        return response()->json([
            'success' => true,
            'data' => $conversations->items(),
            'meta' => [
                'current_page' => $conversations->currentPage(),
                'last_page' => $conversations->lastPage(),
                'per_page' => $conversations->perPage(),
                'total' => $conversations->total(),
            ],
        ]);
    }

    /**
     * Create a new support conversation.
     */
    public function store(Request $request): JsonResponse
    {
        $user = $request->user();

        $validated = $request->validate([
            'tenant_id' => 'required|exists:tenants,id',
            'subject' => 'required|string|max:255',
            'category' => 'required|in:general,order,consultation,appointment,product,billing,complaint,other',
            'message' => 'required|string|max:5000',
            'related_type' => 'nullable|string|in:App\\Models\\Order,App\\Models\\Consultation,App\\Models\\Appointment',
            'related_id' => 'nullable|integer',
        ]);

        $conversation = DB::transaction(function () use ($user, $validated) {
            // Auto-link CRM customer if exists
            $customerId = null;
            if (class_exists(CrmCustomer::class)) {
                $customer = CrmCustomer::where('tenant_id', $validated['tenant_id'])
                    ->where('user_id', $user->id)
                    ->first();
                $customerId = $customer?->id;
            }

            $conversation = CrmConversation::create([
                'tenant_id' => $validated['tenant_id'],
                'user_id' => $user->id,
                'customer_id' => $customerId,
                'subject' => $validated['subject'],
                'category' => $validated['category'],
                'status' => CrmConversation::STATUS_AWAITING_STAFF,
                'related_type' => $validated['related_type'] ?? null,
                'related_id' => $validated['related_id'] ?? null,
                'last_message_at' => now(),
            ]);

            // Create initial message
            CrmMessage::create([
                'conversation_id' => $conversation->id,
                'sender_id' => $user->id,
                'sender_type' => CrmMessage::SENDER_PATIENT,
                'message_type' => CrmMessage::TYPE_TEXT,
                'message' => $validated['message'],
            ]);

            // Auto-log CRM interaction if CrmInteraction model exists
            if (class_exists(\App\Models\CrmInteraction::class) && $customerId) {
                \App\Models\CrmInteraction::create([
                    'tenant_id' => $validated['tenant_id'],
                    'customer_id' => $customerId,
                    'user_id' => $user->id,
                    'type' => 'support_chat',
                    'subject' => $validated['subject'],
                    'notes' => 'Support conversation initiated by patient.',
                    'related_type' => CrmConversation::class,
                    'related_id' => $conversation->id,
                ]);
            }

            return $conversation;
        });

        // Acknowledge the patient. Outside the transaction on purpose: a failed
        // auto-reply must not roll back the conversation they just opened.
        try {
            app(\App\Services\ChatAutoReplyService::class)->replyToSupport($conversation);
        } catch (\Throwable $e) {
            \Illuminate\Support\Facades\Log::error('Support auto-reply failed on conversation open', [
                'conversation_id' => $conversation->id,
                'error' => $e->getMessage(),
            ]);
        }

        return response()->json([
            'success' => true,
            'data' => $conversation->load(['assignee', 'messages.sender']),
            'message' => 'Support conversation created.',
        ], 201);
    }

    /**
     * Show a specific conversation (patient's own).
     */
    public function show(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        $conversation = CrmConversation::with(['assignee', 'messages.sender', 'tenant.clinics'])
            ->withoutGlobalScope('tenant')
            ->where('user_id', $user->id)
            ->findOrFail($id);

        // Auto-mark staff messages as read
        $conversation->messages()
            ->where('sender_type', CrmMessage::SENDER_STAFF)
            ->where('is_read', false)
            ->update(['is_read' => true, 'read_at' => now()]);

        return response()->json([
            'success' => true,
            'data' => $conversation,
        ]);
    }

    /**
     * Get messages for polling.
     */
    public function messages(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        $conversation = CrmConversation::withoutGlobalScope('tenant')->where('user_id', $user->id)->findOrFail($id);

        $messages = CrmMessage::where('conversation_id', $id)
            ->with('sender')
            ->orderBy('created_at', 'asc')
            ->get();

        // Auto-mark staff messages as read
        CrmMessage::where('conversation_id', $id)
            ->where('sender_type', CrmMessage::SENDER_STAFF)
            ->where('is_read', false)
            ->update(['is_read' => true, 'read_at' => now()]);

        return response()->json([
            'success' => true,
            'data' => $messages,
        ]);
    }

    /**
     * Send a message as patient.
     */
    public function sendMessage(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        $conversation = CrmConversation::withoutGlobalScope('tenant')->where('user_id', $user->id)->findOrFail($id);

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
            $imagePath = $image->store("support/{$id}/messages", 'public');
            $messageType = CrmMessage::TYPE_IMAGE;

            $imageMetadata = [
                'width' => getimagesize($image)[0] ?? null,
                'height' => getimagesize($image)[1] ?? null,
                'size_bytes' => $image->getSize(),
                'mime_type' => $image->getMimeType(),
            ];
        }

        $message = CrmMessage::create([
            'conversation_id' => $id,
            'sender_id' => $user->id,
            'sender_type' => CrmMessage::SENDER_PATIENT,
            'message_type' => $messageType,
            'message' => $validated['message'] ?? null,
            'image_path' => $imagePath,
            'image_metadata' => $imageMetadata,
        ]);

        // Update conversation status and timestamp
        $conversation->update([
            'status' => CrmConversation::STATUS_AWAITING_STAFF,
            'last_message_at' => now(),
        ]);

        $message->load('sender');

        // Notify assigned staff (or all eligible staff if unassigned)
        if ($conversation->assigned_to) {
            $staff = \App\Models\User::find($conversation->assigned_to);
            if ($staff) {
                $staff->notify(new NewSupportMessageNotification($message, $conversation));
            }
        }

        try {
            app(\App\Services\ChatAutoReplyService::class)->replyToSupport($conversation);
        } catch (\Throwable $e) {
            \Illuminate\Support\Facades\Log::error('Support auto-reply failed', [
                'conversation_id' => $conversation->id,
                'error' => $e->getMessage(),
            ]);
        }

        return response()->json([
            'success' => true,
            'data' => $message,
        ], 201);
    }

    /**
     * Get total unread count across all patient's conversations.
     */
    public function unreadCount(Request $request): JsonResponse
    {
        $user = $request->user();

        $conversationIds = CrmConversation::withoutGlobalScope('tenant')
            ->where('user_id', $user->id)
            ->open()
            ->pluck('id');

        $count = CrmMessage::whereIn('conversation_id', $conversationIds)
            ->where('sender_type', CrmMessage::SENDER_STAFF)
            ->where('is_read', false)
            ->count();

        return response()->json([
            'success' => true,
            'data' => ['count' => $count],
        ]);
    }
}
