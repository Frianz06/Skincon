<?php

namespace App\Http\Controllers\Api\Hr;

use App\Http\Controllers\Controller;
use App\Models\HrPayrollConfig;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class HrPayrollConfigController extends Controller
{
    public function show(Request $request): JsonResponse
    {
        $user = $request->user();

        if (!$user->bypassesRbac() && !$user->can('manage_hr_payroll_config') && !$user->can('view_hr_payroll')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $tenantId = $user->tenant_id;
        if (!$tenantId && app()->bound('current_tenant') && app('current_tenant')) {
            $tenantId = app('current_tenant')->id;
        }

        if (!$tenantId) {
            return response()->json(['success' => false, 'message' => 'No tenant context.'], 422);
        }

        $config = HrPayrollConfig::getForTenant($tenantId);

        return response()->json([
            'success' => true,
            'data' => $config,
        ]);
    }

    public function update(Request $request): JsonResponse
    {
        $user = $request->user();

        if (!$user->bypassesRbac() && !$user->can('manage_hr_payroll_config')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $tenantId = $user->tenant_id;
        if (!$tenantId && app()->bound('current_tenant') && app('current_tenant')) {
            $tenantId = app('current_tenant')->id;
        }

        $validated = $request->validate([
            'grace_period_minutes' => 'sometimes|integer|min:0|max:120',
            'late_deduction_type' => 'sometimes|in:per_minute_salary,fixed,none',
            'late_deduction_rate' => 'sometimes|numeric|min:0',
            'undertime_deduction_type' => 'sometimes|in:per_minute_salary,fixed,none',
            'undertime_deduction_rate' => 'sometimes|numeric|min:0',
            'ot_regular_multiplier' => 'sometimes|numeric|min:1|max:5',
            'ot_rest_day_multiplier' => 'sometimes|numeric|min:1|max:5',
            'ot_regular_holiday_multiplier' => 'sometimes|numeric|min:1|max:5',
            'ot_special_holiday_multiplier' => 'sometimes|numeric|min:1|max:5',
            'regular_holiday_rate' => 'sometimes|numeric|min:1|max:5',
            'special_holiday_rate' => 'sometimes|numeric|min:1|max:5',
            'night_diff_multiplier' => 'sometimes|numeric|min:1|max:3',
            'night_diff_start' => 'sometimes|date_format:H:i',
            'night_diff_end' => 'sometimes|date_format:H:i',
            'minimum_ot_minutes' => 'sometimes|integer|min:0|max:120',
            'require_ot_approval' => 'sometimes|boolean',
        ]);

        $config = HrPayrollConfig::getForTenant($tenantId);
        $config->update($validated);

        return response()->json([
            'success' => true,
            'data' => $config,
            'message' => 'Payroll configuration updated successfully.',
        ]);
    }
}
