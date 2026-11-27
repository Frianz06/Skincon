<?php

namespace App\Http\Controllers\Api\Hr;

use App\Http\Controllers\Controller;
use App\Models\HrTicket;
use App\Models\HrTicketMessage;
use App\Notifications\NewHrTicketMessageNotification;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;

class HrTicketChatController extends Controller
{
    /**
     * Get messages for a ticket (support agent side).
     */
    public function index(Request $request, int $ticketId): JsonResponse
    {
        $user = $request->user();

        if (!$user->bypassesRbac() && !$user->can('view_support_tickets')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $ticket = HrTicket::withoutTenantScope()->findOrFail($ticketId);

        $messages = HrTicketMessage::where('hr_ticket_id', $ticketId)
            ->with('sender')
            ->orderBy('created_at', 'asc')
            ->get();

        // Auto-mark tenant_user messages as read for support agents
        HrTicketMessage::where('hr_ticket_id', $ticketId)
            ->where('sender_type', HrTicketMessage::SENDER_TENANT_USER)
            ->where('is_read', false)
            ->update(['is_read' => true, 'read_at' => now()]);

        return response()->json([
            'success' => true,
            'data' => $messages,
        ]);
    }

    /**
     * Send message as support agent.
     */
    public function store(Request $request, int $ticketId): JsonResponse
    {
        $user = $request->user();

        if (!$user->bypassesRbac() && !$user->can('manage_support_tickets')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $ticket = HrTicket::withoutTenantScope()->findOrFail($ticketId);

        if (!$ticket->isActive()) {
            return response()->json([
                'success' => false,
                'message' => 'This ticket is not active.',
            ], 422);
        }

        $validated = $request->validate([
            'message' => 'required_without:image|nullable|string|max:5000',
            'image' => 'required_without:message|nullable|image|max:5120',
        ]);

        $messageType = HrTicketMessage::TYPE_TEXT;
        $imagePath = null;
        $imageMetadata = null;

        if ($request->hasFile('image')) {
            $image = $request->file('image');
            $imagePath = $image->store("hr-helpdesk/{$ticketId}/messages", 'public');
            $messageType = HrTicketMessage::TYPE_IMAGE;

            $imageMetadata = [
                'width' => getimagesize($image)[0] ?? null,
                'height' => getimagesize($image)[1] ?? null,
                'size_bytes' => $image->getSize(),
                'mime_type' => $image->getMimeType(),
            ];
        }

        $message = HrTicketMessage::create([
            'hr_ticket_id' => $ticketId,
            'sender_id' => $user->id,
            'sender_type' => HrTicketMessage::SENDER_SUPPORT_AGENT,
            'message_type' => $messageType,
            'message' => $validated['message'] ?? null,
            'image_path' => $imagePath,
            'image_metadata' => $imageMetadata,
        ]);

        // Update ticket timestamp
        $ticket->update(['last_message_at' => now()]);

        $message->load('sender');

        // Notify tenant user
        $employee = \App\Models\User::find($ticket->user_id);
        if ($employee) {
            $employee->notify(new NewHrTicketMessageNotification($message, $ticket));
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

        $message = HrTicketMessage::with('ticket')->findOrFail($messageId);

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
