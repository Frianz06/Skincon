<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\CrmCustomer;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class CrmReportController extends Controller
{
    public function acquisition(Request $request): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('view_crm_customers')) {
            return response()->json(['success' => false, 'message' => 'Forbidden'], 403);
        }

        $tenantId = $user->tenant_id;
        $months = (int) $request->get('months', 6);

        $data = CrmCustomer::where('tenant_id', $tenantId)
            ->where('created_at', '>=', now()->subMonths($months)->startOfMonth())
            ->select(
                DB::raw("DATE_FORMAT(created_at, '%Y-%m') as month"),
                'source',
                DB::raw('COUNT(*) as count')
            )
            ->groupBy('month', 'source')
            ->orderBy('month')
            ->get();

        return response()->json([
            'success' => true,
            'data' => $data,
        ]);
    }

    public function segments(Request $request): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('view_crm_customers')) {
            return response()->json(['success' => false, 'message' => 'Forbidden'], 403);
        }

        $tenantId = $user->tenant_id;

        $data = CrmCustomer::where('tenant_id', $tenantId)
            ->select(
                'segment',
                DB::raw('COUNT(*) as customer_count'),
                DB::raw('SUM(lifetime_value) as total_lifetime_value'),
                DB::raw('AVG(lifetime_value) as avg_lifetime_value')
            )
            ->groupBy('segment')
            ->get();

        return response()->json([
            'success' => true,
            'data' => $data,
        ]);
    }

    public function topCustomers(Request $request): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('view_crm_customers')) {
            return response()->json(['success' => false, 'message' => 'Forbidden'], 403);
        }

        $tenantId = $user->tenant_id;
        $limit = min((int) $request->get('limit', 10), 50);

        $data = CrmCustomer::where('tenant_id', $tenantId)
            ->with('user:id,name,email')
            ->orderByDesc('lifetime_value')
            ->limit($limit)
            ->get(['id', 'user_id', 'first_name', 'last_name', 'email', 'segment', 'lifetime_value', 'total_orders', 'total_consultations', 'total_appointments', 'last_purchase_at']);

        return response()->json([
            'success' => true,
            'data' => $data,
        ]);
    }
}
