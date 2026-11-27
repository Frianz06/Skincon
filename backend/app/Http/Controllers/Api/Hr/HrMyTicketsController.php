<?php

namespace App\Http\Controllers\Api\Hr;

use App\Http\Controllers\Controller;
use App\Models\HrTicket;
use App\Models\HrTicketMessage;
use App\Notifications\NewHrTicketMessageNotification;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Storage;

class HrMyTicketsController extends Controller
{
    /**
     * List employee's own HR tickets.
     */
    public function index(Request $request): JsonResponse
    {
        $user = $request->user();

        $tickets = HrTicket::with(['assignee', 'latestMessage.sender'])
            ->where('user_id', $user->id)
            ->orderByDesc('last_message_at')
            ->orderByDesc('created_at')
            ->paginate($request->get('per_page', 15));

        // Append unread count
        $tickets->getCollection()->transform(function ($ticket) {
            $ticket->unread_count = $ticket->messages()
                ->where('sender_type', HrTicketMessage::SENDER_SUPPORT_AGENT)
                ->where('is_read', false)
                ->count();
            return $ticket;
        });

        return response()->json([
            'success' => true,
            'data' => $tickets->items(),
            'meta' => [
                'current_page' => $tickets->currentPage(),
                'last_page' => $tickets->lastPage(),
                'per_page' => $tickets->perPage(),
                'total' => $tickets->total(),
            ],
        ]);
    }

    /**
     * Create a new HR ticket.
     */
    public function store(Request $request): JsonResponse
    {
        $user = $request->user();

        $validated = $request->validate([
            'subject' => 'required|string|max:255',
            'category' => 'required|in:billing,technical_issue,account,feature_request,clinic_setup,subscription,compliance,bug_report,other',
            'message' => 'required|string|max:5000',
        ]);

        $ticket = DB::transaction(function () use ($user, $validated) {
            $ticket = HrTicket::create([
                'tenant_id' => $user->tenant_id,
                'user_id' => $user->id,
                'subject' => $validated['subject'],
                'category' => $validated['category'],
                'status' => HrTicket::STATUS_OPEN,
                'priority' => HrTicket::PRIORITY_NORMAL,
                'last_message_at' => now(),
            ]);

            // Create initial message
            HrTicketMessage::create([
                'hr_ticket_id' => $ticket->id,
                'sender_id' => $user->id,
                'sender_type' => HrTicketMessage::SENDER_TENANT_USER,
                'message_type' => HrTicketMessage::TYPE_TEXT,
                'message' => $validated['message'],
            ]);

            return $ticket;
        });

        return response()->json([
            'success' => true,
            'data' => $ticket->load(['assignee', 'messages.sender']),
            'message' => 'HR ticket created.',
        ], 201);
    }

    /**
     * Show a specific ticket (employee's own).
     */
    public function show(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        $ticket = HrTicket::with(['assignee', 'messages.sender'])
            ->where('user_id', $user->id)
            ->findOrFail($id);

        // Auto-mark HR manager messages as read
        $ticket->messages()
            ->where('sender_type', HrTicketMessage::SENDER_SUPPORT_AGENT)
            ->where('is_read', false)
            ->update(['is_read' => true, 'read_at' => now()]);

        return response()->json([
            'success' => true,
            'data' => $ticket,
        ]);
    }

    /**
     * Get messages for polling.
     */
    public function messages(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        $ticket = HrTicket::where('user_id', $user->id)->findOrFail($id);

        $messages = HrTicketMessage::where('hr_ticket_id', $id)
            ->with('sender')
            ->orderBy('created_at', 'asc')
            ->get();

        // Auto-mark HR manager messages as read
        HrTicketMessage::where('hr_ticket_id', $id)
            ->where('sender_type', HrTicketMessage::SENDER_SUPPORT_AGENT)
            ->where('is_read', false)
            ->update(['is_read' => true, 'read_at' => now()]);

        return response()->json([
            'success' => true,
            'data' => $messages,
        ]);
    }

    /**
     * Send a message as employee.
     */
    public function sendMessage(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        $ticket = HrTicket::where('user_id', $user->id)->findOrFail($id);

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
            $imagePath = $image->store("hr-helpdesk/{$id}/messages", 'public');
            $messageType = HrTicketMessage::TYPE_IMAGE;

            $imageMetadata = [
                'width' => getimagesize($image)[0] ?? null,
                'height' => getimagesize($image)[1] ?? null,
                'size_bytes' => $image->getSize(),
                'mime_type' => $image->getMimeType(),
            ];
        }

        $message = HrTicketMessage::create([
            'hr_ticket_id' => $id,
            'sender_id' => $user->id,
            'sender_type' => HrTicketMessage::SENDER_TENANT_USER,
            'message_type' => $messageType,
            'message' => $validated['message'] ?? null,
            'image_path' => $imagePath,
            'image_metadata' => $imageMetadata,
        ]);

        // Update ticket timestamp
        $ticket->update(['last_message_at' => now()]);

        $message->load('sender');

        // Notify assigned HR manager
        if ($ticket->assigned_to) {
            $manager = \App\Models\User::find($ticket->assigned_to);
            if ($manager) {
                $manager->notify(new NewHrTicketMessageNotification($message, $ticket));
            }
        }

        return response()->json([
            'success' => true,
            'data' => $message,
        ], 201);
    }

    /**
     * Get total unread count across all employee's tickets.
     */
    public function unreadCount(Request $request): JsonResponse
    {
        $user = $request->user();

        $ticketIds = HrTicket::where('user_id', $user->id)
            ->open()
            ->pluck('id');

        $count = HrTicketMessage::whereIn('hr_ticket_id', $ticketIds)
            ->where('sender_type', HrTicketMessage::SENDER_SUPPORT_AGENT)
            ->where('is_read', false)
            ->count();

        return response()->json([
            'success' => true,
            'data' => ['count' => $count],
        ]);
    }
}
