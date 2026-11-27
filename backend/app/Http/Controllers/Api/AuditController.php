<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\AuditLog;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class AuditController extends Controller
{
    /**
     * List audit logs with filtering and pagination.
     */
    public function index(Request $request): JsonResponse
    {
        $user = $request->user();

        $query = AuditLog::query()
            ->with(['user:id,name,email'])
            ->orderBy('created_at', 'desc');

        // Super admin can see all logs, others only see their tenant's logs
        if (!$user->bypassesRbac()) {
            $query->where('tenant_id', $user->tenant_id);
        } elseif ($request->has('tenant_id')) {
            // Super admin can filter by tenant
            $query->where('tenant_id', $request->tenant_id);
        }

        // Filter by category
        if ($request->has('category')) {
            $query->where('action_category', $request->category);
        }

        // Filter by action
        if ($request->has('action')) {
            $query->where('action', $request->action);
        }

        // Filter by user
        if ($request->has('user_id')) {
            $query->where('user_id', $request->user_id);
        }

        // Filter by entity type
        if ($request->has('entity_type')) {
            $query->where('auditable_type', 'like', '%' . $request->entity_type . '%');
        }

        // Filter by entity ID
        if ($request->has('entity_id')) {
            $query->where('auditable_id', $request->entity_id);
        }

        // Filter by date range
        if ($request->has('date_from')) {
            $query->where('created_at', '>=', $request->date_from);
        }
        if ($request->has('date_to')) {
            $query->where('created_at', '<=', $request->date_to . ' 23:59:59');
        }

        // Search in description or user name
        if ($request->has('search')) {
            $search = $request->search;
            $query->where(function ($q) use ($search) {
                $q->where('description', 'like', "%{$search}%")
                  ->orWhere('user_name', 'like', "%{$search}%")
                  ->orWhere('auditable_name', 'like', "%{$search}%");
            });
        }

        $perPage = min($request->get('per_page', 25), 100);
        $logs = $query->paginate($perPage);

        return response()->json([
            'success' => true,
            'data' => $logs->items(),
            'meta' => [
                'current_page' => $logs->currentPage(),
                'last_page' => $logs->lastPage(),
                'per_page' => $logs->perPage(),
                'total' => $logs->total(),
            ],
        ]);
    }

    /**
     * Show a single audit log entry.
     */
    public function show(Request $request, int $id): JsonResponse
    {
        $user = $request->user();
        
        $log = AuditLog::with(['user:id,name,email', 'tenant:id,name'])->findOrFail($id);

        // Authorization: non-super-admins can only view their tenant's logs
        if (!$user->bypassesRbac() && $log->tenant_id !== $user->tenant_id) {
            return response()->json([
                'success' => false,
                'message' => 'Unauthorized',
            ], 403);
        }

        return response()->json([
            'success' => true,
            'data' => $log,
        ]);
    }

    /**
     * Get available filter options.
     */
    public function filters(Request $request): JsonResponse
    {
        $user = $request->user();

        $query = AuditLog::query();
        
        if (!$user->bypassesRbac()) {
            $query->where('tenant_id', $user->tenant_id);
        }

        // Get unique categories
        $categories = $query->clone()
            ->select('action_category')
            ->distinct()
            ->pluck('action_category')
            ->filter()
            ->values();

        // Get unique actions
        $actions = $query->clone()
            ->select('action')
            ->distinct()
            ->pluck('action')
            ->filter()
            ->values();

        // Get unique entity types
        $entityTypes = $query->clone()
            ->select('auditable_type')
            ->distinct()
            ->pluck('auditable_type')
            ->filter()
            ->map(fn($type) => class_basename($type))
            ->unique()
            ->values();

        return response()->json([
            'success' => true,
            'data' => [
                'categories' => $categories,
                'actions' => $actions,
                'entity_types' => $entityTypes,
            ],
        ]);
    }

    /**
     * Get audit statistics/summary.
     */
    public function statistics(Request $request): JsonResponse
    {
        $user = $request->user();

        $query = AuditLog::query();
        
        if (!$user->bypassesRbac()) {
            $query->where('tenant_id', $user->tenant_id);
        } elseif ($request->has('tenant_id')) {
            $query->where('tenant_id', $request->tenant_id);
        }

        // Date range (default: last 30 days)
        $dateFrom = $request->get('date_from', now()->subDays(30)->startOfDay());
        $dateTo = $request->get('date_to', now()->endOfDay());
        
        $query->whereBetween('created_at', [$dateFrom, $dateTo]);

        // Total logs
        $total = $query->clone()->count();

        // By category
        $byCategory = $query->clone()
            ->selectRaw('action_category, COUNT(*) as count')
            ->groupBy('action_category')
            ->pluck('count', 'action_category');

        // By action
        $byAction = $query->clone()
            ->selectRaw('action, COUNT(*) as count')
            ->groupBy('action')
            ->pluck('count', 'action');

        // By day (for charts)
        $byDay = $query->clone()
            ->selectRaw('DATE(created_at) as date, COUNT(*) as count')
            ->groupBy('date')
            ->orderBy('date')
            ->pluck('count', 'date');

        // Recent activity by user
        $byUser = $query->clone()
            ->selectRaw('user_id, user_name, COUNT(*) as count')
            ->whereNotNull('user_id')
            ->groupBy('user_id', 'user_name')
            ->orderByDesc('count')
            ->limit(10)
            ->get();

        return response()->json([
            'success' => true,
            'data' => [
                'total' => $total,
                'by_category' => $byCategory,
                'by_action' => $byAction,
                'by_day' => $byDay,
                'by_user' => $byUser,
                'date_range' => [
                    'from' => $dateFrom,
                    'to' => $dateTo,
                ],
            ],
        ]);
    }

    /**
     * Get audit logs for a specific entity.
     */
    public function forEntity(Request $request): JsonResponse
    {
        $user = $request->user();

        $request->validate([
            'type' => 'required|string',
            'id' => 'required|integer',
        ]);

        $query = AuditLog::query()
            ->where('auditable_type', 'like', '%' . $request->type . '%')
            ->where('auditable_id', $request->id)
            ->orderBy('created_at', 'desc');

        if (!$user->bypassesRbac()) {
            $query->where('tenant_id', $user->tenant_id);
        }

        $logs = $query->limit(100)->get();

        return response()->json([
            'success' => true,
            'data' => $logs,
        ]);
    }

    /**
     * Export audit logs (returns data for CSV/PDF generation).
     */
    public function export(Request $request): JsonResponse
    {
        $user = $request->user();

        // Authorization: Only admins can export
        if (!$user->bypassesRbac() && !$user->hasRole(['owner', 'branch_manager'])) {
            return response()->json([
                'success' => false,
                'message' => 'Unauthorized',
            ], 403);
        }

        $query = AuditLog::query()
            ->orderBy('created_at', 'desc');

        if (!$user->bypassesRbac()) {
            $query->where('tenant_id', $user->tenant_id);
        } elseif ($request->has('tenant_id')) {
            $query->where('tenant_id', $request->tenant_id);
        }

        // Apply same filters as index
        if ($request->has('category')) {
            $query->where('action_category', $request->category);
        }
        if ($request->has('action')) {
            $query->where('action', $request->action);
        }
        if ($request->has('date_from')) {
            $query->where('created_at', '>=', $request->date_from);
        }
        if ($request->has('date_to')) {
            $query->where('created_at', '<=', $request->date_to . ' 23:59:59');
        }

        // Limit export size
        $logs = $query->limit(5000)->get([
            'id',
            'user_name',
            'user_email',
            'action',
            'action_category',
            'auditable_name',
            'description',
            'ip_address',
            'created_at',
        ]);

        return response()->json([
            'success' => true,
            'data' => $logs,
            'message' => 'Export data retrieved successfully',
        ]);
    }
}
