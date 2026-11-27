<?php

namespace App\Http\Controllers\Api\Hr;

use App\Http\Controllers\Controller;
use App\Models\HrTicket;
use App\Models\HrTicketMessage;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class HrTicketController extends Controller
{
    /**
     * List tenant HR tickets with filters.
     */
    public function index(Request $request): JsonResponse
    {
        $user = $request->user();

        if (!$user->bypassesRbac() && !$user->can('view_support_tickets')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        // Support agents see ALL tickets across all tenants
        $query = HrTicket::withoutTenantScope()
            ->with(['user', 'assignee', 'tenant', 'latestMessage.sender']);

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

        $tickets = $query->orderByDesc('last_message_at')
            ->orderByDesc('created_at')
            ->paginate($request->get('per_page', 15));

        // Append unread count for each ticket (tenant_user messages unread for support agents)
        $tickets->getCollection()->transform(function ($ticket) {
            $ticket->unread_count = $ticket->messages()
                ->where('sender_type', HrTicketMessage::SENDER_TENANT_USER)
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
     * Show ticket detail.
     */
    public function show(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        if (!$user->bypassesRbac() && !$user->can('view_support_tickets')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $ticket = HrTicket::withoutTenantScope()
            ->with(['user', 'assignee', 'tenant', 'messages.sender'])
            ->findOrFail($id);

        // Auto-mark tenant_user messages as read for support agents
        $ticket->messages()
            ->where('sender_type', HrTicketMessage::SENDER_TENANT_USER)
            ->where('is_read', false)
            ->update(['is_read' => true, 'read_at' => now()]);

        return response()->json([
            'success' => true,
            'data' => $ticket,
        ]);
    }

    /**
     * Assign ticket to an HR manager/staff.
     */
    public function assign(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        if (!$user->bypassesRbac() && !$user->can('manage_support_tickets')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $validated = $request->validate([
            'assigned_to' => 'required|exists:users,id',
        ]);

        $ticket = HrTicket::withoutTenantScope()->findOrFail($id);
        $ticket->assignTo($validated['assigned_to']);

        if ($ticket->status === HrTicket::STATUS_OPEN) {
            $ticket->update(['status' => HrTicket::STATUS_IN_PROGRESS]);
        }

        $assignee = \App\Models\User::find($validated['assigned_to']);
        HrTicketMessage::createSystemMessage(
            $ticket->id,
            "Ticket assigned to {$assignee->name}",
            $user->id
        );

        return response()->json([
            'success' => true,
            'data' => $ticket->fresh(['user', 'assignee']),
            'message' => 'Ticket assigned successfully.',
        ]);
    }

    /**
     * Update ticket status (resolve/close/reopen/in_progress).
     */
    public function updateStatus(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        if (!$user->bypassesRbac() && !$user->can('manage_support_tickets')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $validated = $request->validate([
            'status' => 'required|in:open,in_progress,resolved,closed',
        ]);

        $ticket = HrTicket::withoutTenantScope()->findOrFail($id);

        switch ($validated['status']) {
            case 'resolved':
                $ticket->resolve();
                HrTicketMessage::createSystemMessage($ticket->id, "Ticket resolved by {$user->name}", $user->id);
                break;
            case 'closed':
                $ticket->close();
                HrTicketMessage::createSystemMessage($ticket->id, "Ticket closed by {$user->name}", $user->id);
                break;
            case 'open':
                $ticket->reopen();
                HrTicketMessage::createSystemMessage($ticket->id, "Ticket reopened by {$user->name}", $user->id);
                break;
            case 'in_progress':
                $ticket->update(['status' => HrTicket::STATUS_IN_PROGRESS]);
                HrTicketMessage::createSystemMessage($ticket->id, "Ticket marked in progress by {$user->name}", $user->id);
                break;
        }

        return response()->json([
            'success' => true,
            'data' => $ticket->fresh(['user', 'assignee']),
            'message' => 'Ticket status updated.',
        ]);
    }

    /**
     * Update ticket priority.
     */
    public function updatePriority(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        if (!$user->bypassesRbac() && !$user->can('manage_support_tickets')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $validated = $request->validate([
            'priority' => 'required|in:low,normal,high,urgent',
        ]);

        $ticket = HrTicket::withoutTenantScope()->findOrFail($id);
        $ticket->update(['priority' => $validated['priority']]);

        return response()->json([
            'success' => true,
            'data' => $ticket->fresh(['user', 'assignee']),
            'message' => 'Priority updated.',
        ]);
    }

    /**
     * Get users who can be assigned to support tickets.
     */
    public function assignableUsers(Request $request): JsonResponse
    {
        $user = $request->user();

        if (!$user->bypassesRbac() && !$user->can('manage_support_tickets')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        // Get platform admins and staff with support ticket permissions
        $users = \App\Models\User::where(function ($q) {
                $q->where('access_level', 0)
                  ->orWhere('user_type', 'platform_admin')
                  ->orWhere('user_type', 'super_admin');
            })
            ->orWhereHas('permissions', function ($q) {
                $q->where('name', 'manage_support_tickets');
            })
            ->orWhereHas('roles', function ($q) {
                $q->whereHas('permissions', function ($q2) {
                    $q2->where('name', 'manage_support_tickets');
                });
            })
            ->select('id', 'name', 'email', 'user_type')
            ->orderBy('name')
            ->get();

        return response()->json([
            'success' => true,
            'data' => $users,
        ]);
    }

    /**
     * Get ticket statistics for the tenant.
     */
    public function statistics(Request $request): JsonResponse
    {
        $user = $request->user();

        if (!$user->bypassesRbac() && !$user->can('view_support_tickets')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        // Platform-wide statistics for support agents
        $baseQuery = HrTicket::withoutTenantScope();

        $stats = [
            'by_status' => [
                'open' => (clone $baseQuery)->where('status', 'open')->count(),
                'in_progress' => (clone $baseQuery)->where('status', 'in_progress')->count(),
                'resolved' => (clone $baseQuery)->where('status', 'resolved')->count(),
                'closed' => (clone $baseQuery)->where('status', 'closed')->count(),
            ],
            'by_category' => (clone $baseQuery)
                ->open()
                ->selectRaw('category, count(*) as count')
                ->groupBy('category')
                ->pluck('count', 'category'),
            'unassigned' => (clone $baseQuery)->open()->unassigned()->count(),
            'avg_resolution_hours' => round(
                (clone $baseQuery)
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
