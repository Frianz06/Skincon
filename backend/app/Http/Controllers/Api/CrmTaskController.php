<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\CrmTask;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class CrmTaskController extends Controller
{
    public function index(Request $request): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('view_crm_tasks')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $query = CrmTask::with(['customer', 'assignee'])
            ->where('tenant_id', $user->tenant_id);

        if ($request->filled('status')) {
            $query->where('status', $request->status);
        }
        if ($request->filled('priority')) {
            $query->byPriority($request->priority);
        }
        if ($request->filled('assigned_to')) {
            $query->assignedTo($request->assigned_to);
        }
        if ($request->filled('customer_id')) {
            $query->where('customer_id', $request->customer_id);
        }
        if ($request->boolean('overdue')) {
            $query->overdue();
        }

        // Portable priority ordering — MySQL's FIELD() does not exist in SQLite,
        // which the test suite runs on.
        $tasks = $query->orderByRaw(
                "CASE priority"
                . " WHEN 'urgent' THEN 1"
                . " WHEN 'high' THEN 2"
                . " WHEN 'medium' THEN 3"
                . " WHEN 'low' THEN 4"
                . " ELSE 5 END"
            )
            ->orderBy('due_date')
            ->paginate($request->get('per_page', 15));

        return response()->json([
            'success' => true,
            'data' => $tasks->items(),
            'meta' => [
                'current_page' => $tasks->currentPage(),
                'last_page' => $tasks->lastPage(),
                'per_page' => $tasks->perPage(),
                'total' => $tasks->total(),
            ],
        ]);
    }

    public function store(Request $request): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('manage_crm_tasks')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $validated = $request->validate([
            'customer_id' => 'required|exists:crm_customers,id',
            'assigned_to' => 'nullable|exists:users,id',
            'title' => 'required|string|max:255',
            'description' => 'nullable|string',
            'due_date' => 'nullable|date',
            'priority' => 'nullable|in:low,medium,high,urgent',
        ]);

        $validated['tenant_id'] = $user->tenant_id;
        $task = CrmTask::create($validated);

        return response()->json([
            'success' => true,
            'data' => $task->load(['customer', 'assignee']),
            'message' => 'Task created.',
        ], 201);
    }

    public function update(Request $request, int $id): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('manage_crm_tasks')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $task = CrmTask::where('tenant_id', $user->tenant_id)->findOrFail($id);
        $validated = $request->validate([
            'assigned_to' => 'nullable|exists:users,id',
            'title' => 'sometimes|string|max:255',
            'description' => 'nullable|string',
            'due_date' => 'nullable|date',
            'priority' => 'nullable|in:low,medium,high,urgent',
            'status' => 'nullable|in:pending,in_progress,completed,cancelled',
        ]);

        $task->update($validated);

        return response()->json([
            'success' => true,
            'data' => $task->load(['customer', 'assignee']),
            'message' => 'Task updated.',
        ]);
    }

    public function complete(Request $request, int $id): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('manage_crm_tasks')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $task = CrmTask::where('tenant_id', $user->tenant_id)->findOrFail($id);
        $task->markCompleted();

        return response()->json([
            'success' => true,
            'data' => $task->load(['customer', 'assignee']),
            'message' => 'Task completed.',
        ]);
    }

    public function destroy(Request $request, int $id): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('manage_crm_tasks')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $task = CrmTask::where('tenant_id', $user->tenant_id)->findOrFail($id);
        $task->delete();

        return response()->json(['success' => true, 'message' => 'Task deleted.']);
    }
}
