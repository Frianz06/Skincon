<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\PlatformCommission;
use App\Models\PlatformSetting;
use App\Models\TenantSubscription;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class TenantFinanceController extends Controller
{
    /**
     * GET /api/tenant/finance/dashboard
     * Tenant-scoped finance dashboard.
     */
    public function dashboard(Request $request): JsonResponse
    {
        $user = $request->user();

        if (!$user->bypassesRbac() && !$user->can('view_tenant_finance')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $tenantId = $user->tenant_id;

        if (!$tenantId) {
            return response()->json(['success' => false, 'message' => 'No tenant context.'], 422);
        }

        $totalGross = PlatformCommission::forTenant($tenantId)->sum('gross_amount');
        $totalCommission = PlatformCommission::forTenant($tenantId)->sum('commission_amount');
        $totalNet = PlatformCommission::forTenant($tenantId)->sum('net_amount');

        // By source type
        $bySource = PlatformCommission::forTenant($tenantId)
            ->select(
                'source_type',
                DB::raw('SUM(gross_amount) as gross'),
                DB::raw('SUM(commission_amount) as commission'),
                DB::raw('SUM(net_amount) as net'),
                DB::raw('COUNT(*) as count')
            )
            ->groupBy('source_type')
            ->get();

        // Monthly trend (last 6 months)
        $monthlyTrend = PlatformCommission::forTenant($tenantId)
            ->select(
                DB::raw("DATE_FORMAT(created_at, '%Y-%m') as month"),
                DB::raw('SUM(gross_amount) as gross'),
                DB::raw('SUM(commission_amount) as commission'),
                DB::raw('SUM(net_amount) as net')
            )
            ->where('created_at', '>=', now()->subMonths(6)->startOfMonth())
            ->groupBy('month')
            ->orderBy('month')
            ->get();

        // Current subscription
        $tenant = $user->tenant;
        $subscription = $tenant?->activeSubscription();

        return response()->json([
            'success' => true,
            'data' => [
                'total_gross' => (float) $totalGross,
                'total_commission' => (float) $totalCommission,
                'total_net' => (float) $totalNet,
                'by_source' => $bySource,
                'monthly_trend' => $monthlyTrend,
                'subscription' => $subscription ? [
                    'plan' => $subscription->plan,
                    'status' => $subscription->status,
                    'ends_at' => $subscription->ends_at,
                    'days_remaining' => $subscription->daysRemaining(),
                ] : null,
                'current_plan' => $tenant?->subscription_plan ?? 'free',
            ],
        ]);
    }

    /**
     * GET /api/tenant/finance/commissions
     * List tenant's commission records.
     */
    public function commissions(Request $request): JsonResponse
    {
        $user = $request->user();

        if (!$user->bypassesRbac() && !$user->can('view_tenant_commissions')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $tenantId = $user->tenant_id;

        if (!$tenantId) {
            return response()->json(['success' => false, 'message' => 'No tenant context.'], 422);
        }

        $query = PlatformCommission::forTenant($tenantId);

        if ($request->filled('source_type')) {
            $query->where('source_type', $request->source_type);
        }

        if ($request->filled('status')) {
            $query->where('status', $request->status);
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
     * GET /api/tenant/finance/subscription
     * View current subscription status.
     */
    public function subscription(Request $request): JsonResponse
    {
        $user = $request->user();

        if (!$user->bypassesRbac() && !$user->can('manage_tenant_subscription')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $tenant = $user->tenant;

        if (!$tenant) {
            return response()->json(['success' => false, 'message' => 'No tenant context.'], 422);
        }

        $activeSubscription = $tenant->activeSubscription();

        // Get plan prices
        $prices = [
            'basic' => (float) PlatformSetting::get('subscription_price_basic', 0),
            'premium' => (float) PlatformSetting::get('subscription_price_premium', 2999),
            'enterprise' => (float) PlatformSetting::get('subscription_price_enterprise', 9999),
        ];

        return response()->json([
            'success' => true,
            'data' => [
                'current_plan' => $tenant->subscription_plan,
                'subscription' => $activeSubscription,
                'plans' => $prices,
                'is_premium' => $tenant->isPremium(),
            ],
        ]);
    }

    /**
     * POST /api/tenant/finance/subscription/upgrade
     * Upgrade tenant subscription plan.
     */
    public function upgrade(Request $request): JsonResponse
    {
        $user = $request->user();

        if (!$user->bypassesRbac() && !$user->can('manage_tenant_subscription')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $request->validate([
            'plan' => 'required|in:basic,premium,enterprise',
            'payment_reference' => 'nullable|string|max:255',
        ]);

        $tenant = $user->tenant;

        if (!$tenant) {
            return response()->json(['success' => false, 'message' => 'No tenant context.'], 422);
        }

        $plan = $request->plan;
        $priceKey = "subscription_price_{$plan}";
        $price = (float) PlatformSetting::get($priceKey, 0);

        // Create subscription record
        $subscription = TenantSubscription::create([
            'tenant_id' => $tenant->id,
            'plan' => $plan,
            'price_at_purchase' => $price,
            'starts_at' => now(),
            'ends_at' => now()->addMonth(),
            'status' => 'active',
            'payment_reference' => $request->payment_reference,
            'auto_renew' => false,
        ]);

        // Update tenant's plan
        $tenant->update([
            'subscription_plan' => $plan,
            'subscription_expires_at' => $subscription->ends_at,
        ]);

        return response()->json([
            'success' => true,
            'message' => "Subscription upgraded to {$plan}.",
            'data' => $subscription->load('tenant'),
        ]);
    }
}
