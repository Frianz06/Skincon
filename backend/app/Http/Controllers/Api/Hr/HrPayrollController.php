<?php

namespace App\Http\Controllers\Api\Hr;

use App\Http\Controllers\Controller;
use App\Models\HrPayrollApproval;
use App\Models\HrPayrollItem;
use App\Models\HrPayrollRun;
use App\Models\HrPayslip;
use App\Models\User;
use App\Notifications\PayrollSubmittedForApproval;
use App\Notifications\PayslipAvailable;
use App\Services\PayrollComputationService;
use Illuminate\Database\QueryException;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Log;

class HrPayrollController extends Controller
{
    public function __construct(
        private readonly PayrollComputationService $payrollService
    ) {}

    /**
     * List payroll runs.
     */
    public function index(Request $request): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('view_hr_payroll') && !$user->can('manage_hr_payroll')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $query = HrPayrollRun::with(['creator:id,name', 'clinic:id,name']);

        if ($request->filled('clinic_id')) {
            $query->where('clinic_id', $request->clinic_id);
        }

        if ($request->filled('status')) {
            $query->status($request->status);
        }

        if ($request->filled('start_date') && $request->filled('end_date')) {
            $query->forPeriod($request->start_date, $request->end_date);
        }

        $payrollRuns = $query->orderBy('created_at', 'desc')
            ->paginate($request->get('per_page', 15));

        return response()->json([
            'success' => true,
            'data' => $payrollRuns->items(),
            'meta' => [
                'current_page' => $payrollRuns->currentPage(),
                'last_page' => $payrollRuns->lastPage(),
                'per_page' => $payrollRuns->perPage(),
                'total' => $payrollRuns->total(),
            ],
        ]);
    }

    /**
     * Create a new payroll run.
     */
    public function store(Request $request): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('manage_hr_payroll')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $validated = $request->validate([
            'period_start' => 'required|date',
            'period_end' => 'required|date|after:period_start',
            'pay_date' => 'required|date|after_or_equal:period_end',
            'pay_frequency' => 'required|in:monthly,semi_monthly,weekly',
            'cutoff_number' => 'required_if:pay_frequency,semi_monthly|nullable|integer|in:1,2',
            'clinic_id' => 'nullable|exists:clinics,id',
            'notes' => 'nullable|string',
        ]);

        $validated['created_by'] = $request->user()->id;
        $validated['status'] = 'draft';

        try {
            $payrollRun = HrPayrollRun::create($validated);
        } catch (QueryException $e) {
            if ($e->errorInfo[1] === 1062) {
                return response()->json([
                    'success' => false,
                    'message' => 'A payroll run for this period already exists. Please check existing payroll runs.',
                ], 422);
            }
            throw $e;
        }

        $payrollRun->load(['creator:id,name']);

        return response()->json([
            'success' => true,
            'data' => $payrollRun,
            'message' => 'Payroll run created successfully.',
        ], 201);
    }

    /**
     * Show a payroll run with items.
     */
    public function show(Request $request, int $id): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('view_hr_payroll') && !$user->can('manage_hr_payroll')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $payrollRun = HrPayrollRun::with([
            'clinic:id,name',
            'creator:id,name',
            'approver:id,name',
            'releasedByUser:id,name',
            'payrollItems.employee.user:id,name',
            'payrollItems.employee.workSchedule:id,name',
            'payrollItems.employee.clinic:id,name',
            'approvals.approver:id,name',
        ])->findOrFail($id);

        return response()->json([
            'success' => true,
            'data' => $payrollRun,
        ]);
    }

    /**
     * Compute payroll items for a run.
     */
    public function compute(Request $request, int $id): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('manage_hr_payroll')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $payrollRun = HrPayrollRun::findOrFail($id);

        if (!$payrollRun->isDraft() && !$payrollRun->isRejected()) {
            return response()->json([
                'success' => false,
                'message' => 'Payroll can only be computed in draft or rejected status.',
            ], 422);
        }

        $request->validate([
            'employee_ids' => 'nullable|array',
            'employee_ids.*' => 'integer|exists:hr_employees,id',
        ]);

        $employeeIds = $request->input('employee_ids');
        $warnings = $this->payrollService->computePayroll($payrollRun, $employeeIds);

        // Warn if period includes future dates
        if ($payrollRun->period_end->isFuture()) {
            $futureDays = now()->startOfDay()->diffInDays($payrollRun->period_end);
            $warnings[] = [
                'type' => 'future_period',
                'message' => "This payroll period includes {$futureDays} future day(s). Days without attendance records will be counted as absent. Re-compute after the period ends for accurate results.",
            ];
        }

        $payrollRun->load('payrollItems.employee.user:id,name');

        return response()->json([
            'success' => true,
            'data' => $payrollRun,
            'warnings' => $warnings,
            'message' => 'Payroll computed successfully.',
        ]);
    }

    /**
     * Submit payroll for approval.
     */
    public function submitForApproval(Request $request, int $id): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('manage_hr_payroll')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $payrollRun = HrPayrollRun::findOrFail($id);

        if (!$payrollRun->canSubmitForApproval()) {
            return response()->json([
                'success' => false,
                'message' => 'Payroll cannot be submitted for approval in its current status.',
            ], 422);
        }

        if ($payrollRun->payrollItems()->count() === 0) {
            return response()->json([
                'success' => false,
                'message' => 'Cannot submit empty payroll. Compute payroll first.',
            ], 422);
        }

        $payrollRun->update(['status' => 'pending_approval']);

        // Notify approvers (owner of same tenant)
        try {
            $approvers = User::where('tenant_id', $request->user()->tenant_id)
                ->whereHas('roles', fn ($q) => $q->whereIn('name', ['owner']))
                ->get();
            foreach ($approvers as $approver) {
                $approver->notify(new PayrollSubmittedForApproval($payrollRun));
            }
        } catch (\Exception $e) {
            Log::error('Failed to send payroll submission notification: ' . $e->getMessage());
        }

        return response()->json([
            'success' => true,
            'data' => $payrollRun,
            'message' => 'Payroll submitted for approval.',
        ]);
    }

    /**
     * Approve a payroll run.
     */
    public function approve(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        // Owner or users with approve_hr_payroll permission can approve
        if (!$user->bypassesRbac() && !$user->hasRole('owner') && !$user->can('approve_hr_payroll')) {
            return response()->json([
                'success' => false,
                'message' => 'Unauthorized to approve payroll.',
            ], 403);
        }

        $payrollRun = HrPayrollRun::findOrFail($id);

        if (!$payrollRun->canApprove()) {
            return response()->json([
                'success' => false,
                'message' => 'Payroll cannot be approved in its current status.',
            ], 422);
        }

        // Ensure payroll has items before approving
        if ($payrollRun->payrollItems()->count() === 0) {
            return response()->json([
                'success' => false,
                'message' => 'Cannot approve empty payroll. Compute payroll first.',
            ], 422);
        }

        $validated = $request->validate([
            'comments' => 'nullable|string|max:500',
        ]);

        DB::transaction(function () use ($payrollRun, $request, $validated) {
            $payrollRun->update([
                'status' => 'approved',
                'approved_by' => $request->user()->id,
                'approved_at' => now(),
            ]);

            // Record approval
            HrPayrollApproval::create([
                'tenant_id' => $payrollRun->tenant_id,
                'payroll_run_id' => $payrollRun->id,
                'approval_level' => 1,
                'approver_id' => $request->user()->id,
                'status' => 'approved',
                'comments' => $validated['comments'] ?? null,
                'acted_at' => now(),
            ]);
        });

        return response()->json([
            'success' => true,
            'data' => $payrollRun,
            'message' => 'Payroll approved.',
        ]);
    }

    /**
     * Reject a payroll run.
     */
    public function reject(Request $request, int $id): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->hasRole('owner') && !$user->can('approve_hr_payroll')) {
            return response()->json([
                'success' => false,
                'message' => 'Unauthorized to reject payroll.',
            ], 403);
        }

        $payrollRun = HrPayrollRun::findOrFail($id);

        if (!$payrollRun->canReject()) {
            return response()->json([
                'success' => false,
                'message' => 'Payroll cannot be rejected in its current status.',
            ], 422);
        }

        $validated = $request->validate([
            'rejection_reason' => 'required|string|max:500',
        ]);

        DB::transaction(function () use ($payrollRun, $request, $validated) {
            $payrollRun->update([
                'status' => 'rejected',
                'rejection_reason' => $validated['rejection_reason'],
            ]);

            HrPayrollApproval::create([
                'tenant_id' => $payrollRun->tenant_id,
                'payroll_run_id' => $payrollRun->id,
                'approval_level' => 1,
                'approver_id' => $request->user()->id,
                'status' => 'rejected',
                'comments' => $validated['rejection_reason'],
                'acted_at' => now(),
            ]);
        });

        return response()->json([
            'success' => true,
            'data' => $payrollRun,
            'message' => 'Payroll rejected.',
        ]);
    }

    /**
     * Release payroll (finalize and generate payslips).
     */
    public function release(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        // Owner or users with release_hr_payroll permission can release
        if (!$user->bypassesRbac() && !$user->hasRole('owner') && !$user->can('release_hr_payroll')) {
            return response()->json([
                'success' => false,
                'message' => 'Unauthorized to release payroll.',
            ], 403);
        }

        $payrollRun = HrPayrollRun::findOrFail($id);

        if (!$payrollRun->canRelease()) {
            return response()->json([
                'success' => false,
                'message' => 'Payroll can only be released after approval.',
            ], 422);
        }

        $payslips = DB::transaction(function () use ($payrollRun, $request) {
            $payrollRun->update([
                'status' => 'released',
                'released_by' => $request->user()->id,
                'released_at' => now(),
            ]);

            // Generate payslips for each item
            $payslips = [];
            foreach ($payrollRun->payrollItems as $item) {
                $payslips[] = HrPayslip::create([
                    'tenant_id' => $payrollRun->tenant_id,
                    'payroll_item_id' => $item->id,
                    'employee_id' => $item->employee_id,
                ]);
            }

            return $payslips;
        });

        // Notify employees that payslips are available
        try {
            foreach ($payslips as $payslip) {
                $payslip->load('employee.user');
                if ($payslip->employee?->user) {
                    $payslip->employee->user->notify(new PayslipAvailable($payslip));
                }
            }
        } catch (\Exception $e) {
            Log::error('Failed to send payslip notifications: ' . $e->getMessage());
        }

        return response()->json([
            'success' => true,
            'data' => $payrollRun,
            'message' => 'Payroll released. Payslips generated.',
        ]);
    }

    /**
     * Approve and release payroll in one step (owner shortcut).
     */
    public function approveAndRelease(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        if (!$user->bypassesRbac() && !$user->hasRole('owner')) {
            return response()->json([
                'success' => false,
                'message' => 'Only the clinic owner can approve and release payroll.',
            ], 403);
        }

        $payrollRun = HrPayrollRun::findOrFail($id);

        if (!$payrollRun->canApprove()) {
            return response()->json([
                'success' => false,
                'message' => 'Payroll cannot be approved in its current status.',
            ], 422);
        }

        if ($payrollRun->payrollItems()->count() === 0) {
            return response()->json([
                'success' => false,
                'message' => 'Cannot approve empty payroll. Compute payroll first.',
            ], 422);
        }

        $payslips = DB::transaction(function () use ($payrollRun, $request) {
            // Approve first, then release
            $payrollRun->update([
                'status' => 'approved',
                'approved_by' => $request->user()->id,
                'approved_at' => now(),
            ]);

            // Then release
            $payrollRun->update([
                'status' => 'released',
                'released_by' => $request->user()->id,
                'released_at' => now(),
            ]);

            HrPayrollApproval::create([
                'tenant_id' => $payrollRun->tenant_id,
                'payroll_run_id' => $payrollRun->id,
                'approval_level' => 1,
                'approver_id' => $request->user()->id,
                'status' => 'approved',
                'comments' => 'Approved and released by owner.',
                'acted_at' => now(),
            ]);

            // Generate payslips
            $payslips = [];
            foreach ($payrollRun->payrollItems as $item) {
                $payslips[] = HrPayslip::create([
                    'tenant_id' => $payrollRun->tenant_id,
                    'payroll_item_id' => $item->id,
                    'employee_id' => $item->employee_id,
                ]);
            }

            return $payslips;
        });

        // Notify employees that payslips are available
        try {
            foreach ($payslips as $payslip) {
                $payslip->load('employee.user');
                if ($payslip->employee?->user) {
                    $payslip->employee->user->notify(new PayslipAvailable($payslip));
                }
            }
        } catch (\Exception $e) {
            Log::error('Failed to send payslip notifications: ' . $e->getMessage());
        }

        return response()->json([
            'success' => true,
            'data' => $payrollRun,
            'message' => 'Payroll approved and released. Payslips generated.',
        ]);
    }

    /**
     * Delete a payroll run (draft only).
     */
    public function destroy(Request $request, int $id): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('manage_hr_payroll')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $payrollRun = HrPayrollRun::findOrFail($id);

        if (!$payrollRun->isDraft()) {
            return response()->json([
                'success' => false,
                'message' => 'Only draft payroll runs can be deleted.',
            ], 422);
        }

        $payrollRun->payrollItems()->delete();
        $payrollRun->delete();

        return response()->json([
            'success' => true,
            'message' => 'Payroll run deleted.',
        ]);
    }
}
