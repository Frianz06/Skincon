<?php

namespace App\Http\Controllers\Api\Hr;

use App\Http\Controllers\Controller;
use App\Models\HrEmployee;
use App\Models\HrPayslip;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class HrPayslipController extends Controller
{
    /**
     * List payslips with filters.
     */
    public function index(Request $request): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('view_hr_payslips') && !$user->can('manage_hr_payroll')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized'], 403);
        }

        $query = HrPayslip::with([
            'employee.user:id,name',
            'payrollItem.payrollRun:id,payroll_number,period_start,period_end,pay_date',
        ]);

        if ($request->filled('employee_id')) {
            $query->where('employee_id', $request->employee_id);
        }

        $payslips = $query->orderBy('created_at', 'desc')
            ->paginate($request->get('per_page', 15));

        return response()->json([
            'success' => true,
            'data' => $payslips->items(),
            'meta' => [
                'current_page' => $payslips->currentPage(),
                'last_page' => $payslips->lastPage(),
                'per_page' => $payslips->perPage(),
                'total' => $payslips->total(),
            ],
        ]);
    }

    /**
     * Show a payslip detail.
     */
    public function show(Request $request, int $id): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('view_hr_payslips') && !$user->can('manage_hr_payroll')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized'], 403);
        }

        $payslip = HrPayslip::with([
            'employee.user:id,name,email',
            'employee.department:id,name',
            'employee.position:id,title',
            'payrollItem',
            'payrollItem.payrollRun:id,payroll_number,period_start,period_end,pay_date',
        ])->findOrFail($id);

        // Mark as viewed
        if (!$payslip->viewed_at) {
            $payslip->update(['viewed_at' => now()]);
        }

        return response()->json([
            'success' => true,
            'data' => $payslip,
        ]);
    }

    /**
     * Get my payslips (for logged-in employee).
     */
    public function myPayslips(Request $request): JsonResponse
    {
        $employee = HrEmployee::where('user_id', $request->user()->id)->first();

        if (!$employee) {
            return response()->json([
                'success' => true,
                'data' => [],
            ]);
        }

        $payslips = HrPayslip::with([
            'payrollItem',
            'payrollItem.payrollRun:id,payroll_number,period_start,period_end,pay_date',
        ])
            ->where('employee_id', $employee->id)
            ->orderBy('created_at', 'desc')
            ->get();

        return response()->json([
            'success' => true,
            'data' => $payslips,
        ]);
    }
}
