<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\CrmConversation;
use App\Models\CrmMessage;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class CrmConversationController extends Controller
{
    /**
     * List tenant conversations with filters.
     */
    public function index(Request $request): JsonResponse
    {
        $user = $request->user();

        if (!$user->bypassesRbac() && !$user->can('view_crm_conversations')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $query = CrmConversation::with(['user', 'assignee', 'latestMessage.sender'])
            ->where('tenant_id', $user->tenant_id);

        // Filters
        if ($request->filled('status')) {
            $query->where('status', $request->status);
        }
        if ($request->filled('category')) {
            $query->where('category', $request->category);
        }
        if ($request->filled('priority')) {
            $query->where('priority', $request->priority);
        }
        if ($request->filled('assigned_to')) {
            if ($request->assigned_to === 'unassigned') {
                $query->unassigned();
            } else {
                $query->assignedTo($request->assigned_to);
            }
        }
        if ($request->filled('search')) {
            $search = $request->search;
            $query->where(function ($q) use ($search) {
                $q->where('subject', 'like', "%{$search}%")
                  ->orWhereHas('user', function ($uq) use ($search) {
                      $uq->where('name', 'like', "%{$search}%");
                  });
            });
        }

        $conversations = $query->orderByDesc('last_message_at')
            ->orderByDesc('created_at')
            ->paginate($request->get('per_page', 15));

        // Append unread count for each conversation
        $conversations->getCollection()->transform(function ($conversation) use ($user) {
            $conversation->unread_count = $conversation->messages()
                ->where('sender_type', CrmMessage::SENDER_PATIENT)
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
     * Show conversation detail with messages.
     */
    public function show(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        if (!$user->bypassesRbac() && !$user->can('view_crm_conversations')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $conversation = CrmConversation::with(['user', 'assignee', 'customer', 'messages.sender'])
            ->where('tenant_id', $user->tenant_id)
            ->findOrFail($id);

        // Auto-mark patient messages as read
        $conversation->messages()
            ->where('sender_type', CrmMessage::SENDER_PATIENT)
            ->where('is_read', false)
            ->update(['is_read' => true, 'read_at' => now()]);

        return response()->json([
            'success' => true,
            'data' => $conversation,
        ]);
    }

    /**
     * Assign conversation to a staff member.
     */
    public function assign(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        if (!$user->bypassesRbac() && !$user->can('manage_crm_conversations')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $validated = $request->validate([
            'assigned_to' => 'required|exists:users,id',
        ]);

        $conversation = CrmConversation::where('tenant_id', $user->tenant_id)->findOrFail($id);
        $conversation->assignTo($validated['assigned_to']);

        $assignee = \App\Models\User::find($validated['assigned_to']);
        CrmMessage::createSystemMessage(
            $conversation->id,
            "Conversation assigned to {$assignee->name}",
            $user->id
        );

        return response()->json([
            'success' => true,
            'data' => $conversation->fresh(['user', 'assignee']),
            'message' => 'Conversation assigned successfully.',
        ]);
    }

    /**
     * Update conversation status (resolve/close/reopen).
     */
    public function updateStatus(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        if (!$user->bypassesRbac() && !$user->can('manage_crm_conversations')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $validated = $request->validate([
            'status' => 'required|in:resolved,closed,open',
        ]);

        $conversation = CrmConversation::where('tenant_id', $user->tenant_id)->findOrFail($id);

        switch ($validated['status']) {
            case 'resolved':
                $conversation->resolve();
                CrmMessage::createSystemMessage($conversation->id, "Conversation resolved by {$user->name}", $user->id);
                break;
            case 'closed':
                $conversation->close();
                CrmMessage::createSystemMessage($conversation->id, "Conversation closed by {$user->name}", $user->id);
                break;
            case 'open':
                $conversation->reopen();
                CrmMessage::createSystemMessage($conversation->id, "Conversation reopened by {$user->name}", $user->id);
                break;
        }

        return response()->json([
            'success' => true,
            'data' => $conversation->fresh(['user', 'assignee']),
            'message' => 'Conversation status updated.',
        ]);
    }

    /**
     * Update conversation priority.
     */
    public function updatePriority(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        if (!$user->bypassesRbac() && !$user->can('manage_crm_conversations')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $validated = $request->validate([
            'priority' => 'required|in:low,normal,high,urgent',
        ]);

        $conversation = CrmConversation::where('tenant_id', $user->tenant_id)->findOrFail($id);
        $conversation->update(['priority' => $validated['priority']]);

        return response()->json([
            'success' => true,
            'data' => $conversation->fresh(['user', 'assignee']),
            'message' => 'Priority updated.',
        ]);
    }

    /**
     * Get conversation statistics for the tenant.
     */
    public function statistics(Request $request): JsonResponse
    {
        $user = $request->user();

        if (!$user->bypassesRbac() && !$user->can('view_crm_conversations')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $tenantId = $user->tenant_id;

        $stats = [
            'by_status' => [
                'open' => CrmConversation::where('tenant_id', $tenantId)->where('status', 'open')->count(),
                'awaiting_patient' => CrmConversation::where('tenant_id', $tenantId)->where('status', 'awaiting_patient')->count(),
                'awaiting_staff' => CrmConversation::where('tenant_id', $tenantId)->where('status', 'awaiting_staff')->count(),
                'resolved' => CrmConversation::where('tenant_id', $tenantId)->where('status', 'resolved')->count(),
                'closed' => CrmConversation::where('tenant_id', $tenantId)->where('status', 'closed')->count(),
            ],
            'by_category' => CrmConversation::where('tenant_id', $tenantId)
                ->open()
                ->selectRaw('category, count(*) as count')
                ->groupBy('category')
                ->pluck('count', 'category'),
            'unassigned' => CrmConversation::where('tenant_id', $tenantId)->open()->unassigned()->count(),
            'avg_resolution_hours' => round(
                CrmConversation::where('tenant_id', $tenantId)
                    ->whereNotNull('resolved_at')
                    ->selectRaw('AVG(TIMESTAMPDIFF(HOUR, created_at, resolved_at)) as avg_hours')
                    ->value('avg_hours') ?? 0,
                1
            ),
        ];

        return response()->json([
            'success' => true,
            'data' => $stats,
        ]);
    }
}
