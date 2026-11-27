<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\PlatformCommission;
use App\Models\TenantSubscription;
use App\Services\CommissionService;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class PlatformFinanceController extends Controller
{
    public function __construct(
        private readonly CommissionService $commissionService
    ) {}

    /**
     * GET /api/platform/finance/dashboard
     * Platform-wide finance dashboard stats.
     */
    public function dashboard(Request $request): JsonResponse
    {
        $user = $request->user();

        if (!$user->bypassesRbac() && !$user->can('view_platform_finance')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $totalCommissions = PlatformCommission::sum('commission_amount');
        $pendingCommissions = PlatformCommission::pending()->sum('commission_amount');
        $settledCommissions = PlatformCommission::settled()->sum('commission_amount');
        $totalGross = PlatformCommission::sum('gross_amount');

        // Monthly trend (last 6 months)
        $monthlyTrend = PlatformCommission::select(
            DB::raw("DATE_FORMAT(created_at, '%Y-%m') as month"),
            DB::raw('SUM(gross_amount) as gross'),
            DB::raw('SUM(commission_amount) as commission'),
            DB::raw('COUNT(*) as count')
        )
            ->where('created_at', '>=', now()->subMonths(6)->startOfMonth())
            ->groupBy('month')
            ->orderBy('month')
            ->get();

        // By source type
        $bySource = PlatformCommission::select(
            'source_type',
            DB::raw('SUM(commission_amount) as total'),
            DB::raw('COUNT(*) as count')
        )
            ->groupBy('source_type')
            ->get();

        // Active subscriptions count
        $activeSubscriptions = TenantSubscription::where('status', 'active')
            ->where('ends_at', '>', now())
            ->count();

        $subscriptionRevenue = TenantSubscription::where('status', 'active')
            ->sum('price_at_purchase');

        return response()->json([
            'success' => true,
            'data' => [
                'total_gross' => (float) $totalGross,
                'total_commissions' => (float) $totalCommissions,
                'pending_commissions' => (float) $pendingCommissions,
                'settled_commissions' => (float) $settledCommissions,
                'monthly_trend' => $monthlyTrend,
                'by_source' => $bySource,
                'active_subscriptions' => $activeSubscriptions,
                'subscription_revenue' => (float) $subscriptionRevenue,
            ],
        ]);
    }

    /**
     * GET /api/platform/finance/commissions
     * List all commissions with filters.
     */
    public function commissions(Request $request): JsonResponse
    {
        $user = $request->user();

        if (!$user->bypassesRbac() && !$user->can('view_platform_finance')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $query = PlatformCommission::with('tenant');

        if ($request->filled('status')) {
            $query->where('status', $request->status);
        }

        if ($request->filled('source_type')) {
            $query->where('source_type', $request->source_type);
        }

        if ($request->filled('tenant_id')) {
            $query->where('tenant_id', $request->tenant_id);
        }

        $query->orderBy('created_at', 'desc');

        $perPage = $request->get('per_page', 15);
        $commissions = $query->paginate($perPage);

        return response()->json([
            'success' => true,
            'data' => $commissions->items(),
            'meta' => [
                'current_page' => $commissions->currentPage(),
                'last_page' => $commissions->lastPage(),
                'per_page' => $commissions->perPage(),
                'total' => $commissions->total(),
            ],
        ]);
    }

    /**
     * POST /api/platform/finance/commissions/{id}/settle
     * Mark a commission as settled.
     */
    public function settle(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        if (!$user->bypassesRbac() && !$user->can('manage_platform_finance')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $commission = PlatformCommission::findOrFail($id);

        if ($commission->status === 'settled') {
            return response()->json([
                'success' => false,
                'message' => 'Commission is already settled.',
            ], 422);
        }

        $this->commissionService->settleCommission($commission);

        return response()->json([
            'success' => true,
            'message' => 'Commission settled successfully.',
            'data' => $commission->fresh()->load('tenant'),
        ]);
    }

    /**
     * GET /api/platform/finance/subscriptions
     * List all tenant subscriptions.
     */
    public function subscriptions(Request $request): JsonResponse
    {
        $user = $request->user();

        if (!$user->bypassesRbac() && !$user->can('view_platform_subscriptions')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $query = TenantSubscription::with('tenant');

        if ($request->filled('status')) {
            $query->where('status', $request->status);
        }

        if ($request->filled('plan')) {
            $query->where('plan', $request->plan);
        }

        $query->orderBy('created_at', 'desc');

        $perPage = $request->get('per_page', 15);
        $subscriptions = $query->paginate($perPage);

        return response()->json([
            'success' => true,
            'data' => $subscriptions->items(),
            'meta' => [
                'current_page' => $subscriptions->currentPage(),
                'last_page' => $subscriptions->lastPage(),
                'per_page' => $subscriptions->perPage(),
                'total' => $subscriptions->total(),
            ],
        ]);
    }
}
