<?php

namespace App\Http\Controllers\Api\Hr;

use App\Http\Controllers\Controller;
use App\Models\HrEmployee;
use App\Models\HrLeaveBalance;
use App\Models\HrLeaveRequest;
use App\Models\HrLeaveType;
use App\Models\User;
use App\Notifications\LeaveRequestActioned;
use App\Notifications\LeaveRequestSubmitted;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Log;

class HrLeaveController extends Controller
{
    /**
     * List leave requests with filters.
     */
    public function index(Request $request): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('view_hr_leaves')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized'], 403);
        }

        $query = HrLeaveRequest::with([
            'employee.user:id,name',
            'leaveType:id,name,code',
            'reviewer:id,name',
        ]);

        if ($request->filled('clinic_id')) {
            $query->where('clinic_id', $request->clinic_id);
        }

        if ($request->filled('employee_id')) {
            $query->where('employee_id', $request->employee_id);
        }

        if ($request->filled('status')) {
            $query->status($request->status);
        }

        if ($request->filled('leave_type_id')) {
            $query->where('leave_type_id', $request->leave_type_id);
        }

        if ($request->filled('start_date') && $request->filled('end_date')) {
            $query->forPeriod($request->start_date, $request->end_date);
        }

        $requests = $query->orderBy('created_at', 'desc')
            ->paginate($request->get('per_page', 15));

        return response()->json([
            'success' => true,
            'data' => $requests->items(),
            'meta' => [
                'current_page' => $requests->currentPage(),
                'last_page' => $requests->lastPage(),
                'per_page' => $requests->perPage(),
                'total' => $requests->total(),
            ],
        ]);
    }

    /**
     * File a leave request.
     */
    public function store(Request $request): JsonResponse
    {
        $user = $request->user();

        // Auto-resolve employee_id from authenticated user if not provided
        if (! $request->filled('employee_id')) {
            $hrEmployee = HrEmployee::where('user_id', $user->id)->first();
            if (! $hrEmployee) {
                return response()->json([
                    'success' => false,
                    'message' => 'No HR employee record found for your account. Please contact your administrator.',
                ], 422);
            }
            $request->merge(['employee_id' => $hrEmployee->id]);
        } elseif (! $user->bypassesRbac() && ! $user->can('manage_hr_leaves')) {
            // Non-admin users can only file leave for themselves
            $ownEmployee = HrEmployee::where('user_id', $user->id)->first();
            if (! $ownEmployee || (int) $request->employee_id !== $ownEmployee->id) {
                return response()->json([
                    'success' => false,
                    'message' => 'You can only file leave requests for yourself.',
                ], 403);
            }
        }

        $validated = $request->validate([
            'employee_id' => 'required|exists:hr_employees,id',
            'leave_type_id' => 'required|exists:hr_leave_types,id',
            'start_date' => 'required|date|after_or_equal:today',
            'end_date' => 'required|date|after_or_equal:start_date',
            'is_half_day' => 'boolean',
            'half_day_period' => 'required_if:is_half_day,true|nullable|in:am,pm',
            'reason' => 'required|string|max:1000',
        ]);

        $leaveType = HrLeaveType::findOrFail($validated['leave_type_id']);

        // Calculate total days
        $totalDays = $this->calculateLeaveDays(
            $validated['start_date'],
            $validated['end_date'],
            $validated['is_half_day'] ?? false
        );

        $validated['total_days'] = $totalDays;

        // Check leave balance
        $balance = HrLeaveBalance::where('employee_id', $validated['employee_id'])
            ->where('leave_type_id', $validated['leave_type_id'])
            ->forYear(date('Y'))
            ->first();

        if ($balance && !$balance->hasEnoughBalance($totalDays)) {
            return response()->json([
                'success' => false,
                'message' => "Insufficient leave balance. Remaining: {$balance->remaining_days} days.",
            ], 422);
        }

        // Check for overlapping approved/pending requests
        $overlap = HrLeaveRequest::where('employee_id', $validated['employee_id'])
            ->whereIn('status', ['pending', 'approved'])
            ->where(function ($q) use ($validated) {
                $q->whereBetween('start_date', [$validated['start_date'], $validated['end_date']])
                  ->orWhereBetween('end_date', [$validated['start_date'], $validated['end_date']])
                  ->orWhere(function ($q2) use ($validated) {
                      $q2->where('start_date', '<=', $validated['start_date'])
                         ->where('end_date', '>=', $validated['end_date']);
                  });
            })
            ->exists();

        if ($overlap) {
            return response()->json([
                'success' => false,
                'message' => 'You already have a leave request for the overlapping dates.',
            ], 422);
        }

        // Auto-set clinic_id from employee
        $employee = HrEmployee::find($validated['employee_id']);
        $validated['clinic_id'] = $employee?->clinic_id;

        $leaveRequest = DB::transaction(function () use ($validated, $balance, $totalDays) {
            $leaveRequest = HrLeaveRequest::create($validated);

            // Update pending days in balance
            if ($balance) {
                $balance->pending_days += $totalDays;
                $balance->recalculate();
            }

            return $leaveRequest;
        });

        $leaveRequest->load([
            'employee.user:id,name',
            'leaveType:id,name,code',
        ]);

        // Notify approvers (owner + branch_manager of same tenant)
        try {
            $approvers = User::where('tenant_id', $user->tenant_id)
                ->whereHas('roles', fn ($q) => $q->whereIn('name', ['owner', 'branch_manager']))
                ->get();
            foreach ($approvers as $approver) {
                $approver->notify(new LeaveRequestSubmitted($leaveRequest));
            }
        } catch (\Exception $e) {
            Log::error('Failed to send leave request notification: ' . $e->getMessage());
        }

        return response()->json([
            'success' => true,
            'data' => $leaveRequest,
            'message' => 'Leave request submitted successfully.',
        ], 201);
    }

    /**
     * Show a leave request.
     */
    public function show(Request $request, int $id): JsonResponse
    {
        $leaveRequest = HrLeaveRequest::with([
            'employee.user:id,name,email',
            'leaveType:id,name,code,is_paid',
            'reviewer:id,name',
        ])->findOrFail($id);

        return response()->json([
            'success' => true,
            'data' => $leaveRequest,
        ]);
    }

    /**
     * Approve a leave request.
     */
    public function approve(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        // Only owner (or platform_admin with bypass) can give final leave approval
        if (!$user->bypassesRbac() && !$user->hasRole('owner')) {
            return response()->json([
                'success' => false,
                'message' => 'Only the clinic owner can approve leave requests.',
            ], 403);
        }

        try {
            $leaveRequest = HrLeaveRequest::findOrFail($id);

            if (!$leaveRequest->isPending()) {
                return response()->json([
                    'success' => false,
                    'message' => 'Only pending leave requests can be approved.',
                ], 422);
            }

            $validated = $request->validate([
                'reviewer_notes' => 'nullable|string|max:500',
            ]);

            DB::transaction(function () use ($leaveRequest, $request, $validated) {
                $leaveRequest->update([
                    'status' => 'approved',
                    'reviewed_by' => $request->user()->id,
                    'reviewed_at' => now(),
                    'reviewer_notes' => $validated['reviewer_notes'] ?? null,
                ]);

                // Move days from pending to used
                $balance = HrLeaveBalance::where('employee_id', $leaveRequest->employee_id)
                    ->where('leave_type_id', $leaveRequest->leave_type_id)
                    ->forYear(date('Y'))
                    ->first();

                if ($balance) {
                    $balance->pending_days -= $leaveRequest->total_days;
                    $balance->used_days += $leaveRequest->total_days;
                    $balance->recalculate();
                }
            });

            $leaveRequest->load([
                'employee.user:id,name',
                'leaveType:id,name,code',
                'reviewer:id,name',
            ]);

            // Notify the employee
            try {
                $leaveRequest->employee->user->notify(new LeaveRequestActioned($leaveRequest, 'approved'));
            } catch (\Exception $e) {
                Log::error('Failed to send leave approval notification: ' . $e->getMessage());
            }

            return response()->json([
                'success' => true,
                'data' => $leaveRequest,
                'message' => 'Leave request approved.',
            ]);
        } catch (\Exception $e) {
            Log::error('Leave approve failed', [
                'leave_id' => $id,
                'user_id' => $user->id,
                'error' => $e->getMessage(),
                'trace' => $e->getTraceAsString(),
            ]);

            return response()->json([
                'success' => false,
                'message' => 'Failed to approve leave request: ' . $e->getMessage(),
            ], 500);
        }
    }

    /**
     * Reject a leave request.
     */
    public function reject(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        // Only owner/branch_manager (or platform_admin) can reject leave requests
        if (!$user->bypassesRbac() && !$user->hasAnyRole(['owner', 'branch_manager'])) {
            return response()->json([
                'success' => false,
                'message' => 'You do not have permission to reject leave requests.',
            ], 403);
        }

        try {
            $leaveRequest = HrLeaveRequest::findOrFail($id);

            if (!$leaveRequest->isPending()) {
                return response()->json([
                    'success' => false,
                    'message' => 'Only pending leave requests can be rejected.',
                ], 422);
            }

            $validated = $request->validate([
                'reviewer_notes' => 'required|string|max:500',
            ]);

            DB::transaction(function () use ($leaveRequest, $request, $validated) {
                $leaveRequest->update([
                    'status' => 'rejected',
                    'reviewed_by' => $request->user()->id,
                    'reviewed_at' => now(),
                    'reviewer_notes' => $validated['reviewer_notes'],
                ]);

                // Release pending days
                $balance = HrLeaveBalance::where('employee_id', $leaveRequest->employee_id)
                    ->where('leave_type_id', $leaveRequest->leave_type_id)
                    ->forYear(date('Y'))
                    ->first();

                if ($balance) {
                    $balance->pending_days -= $leaveRequest->total_days;
                    $balance->recalculate();
                }
            });

            $leaveRequest->load(['employee.user:id,name', 'leaveType:id,name,code']);

            // Notify the employee
            try {
                $leaveRequest->employee->user->notify(new LeaveRequestActioned($leaveRequest, 'rejected'));
            } catch (\Exception $e) {
                Log::error('Failed to send leave rejection notification: ' . $e->getMessage());
            }

            return response()->json([
                'success' => true,
                'data' => $leaveRequest,
                'message' => 'Leave request rejected.',
            ]);
        } catch (\Illuminate\Validation\ValidationException $e) {
            throw $e; // Let Laravel handle validation errors normally
        } catch (\Exception $e) {
            Log::error('Leave reject failed', [
                'leave_id' => $id,
                'user_id' => $request->user()->id,
                'error' => $e->getMessage(),
                'trace' => $e->getTraceAsString(),
            ]);

            return response()->json([
                'success' => false,
                'message' => 'Failed to reject leave request: ' . $e->getMessage(),
            ], 500);
        }
    }

    /**
     * Cancel a leave request (by employee).
     */
    public function cancel(Request $request, int $id): JsonResponse
    {
        try {
            $leaveRequest = HrLeaveRequest::findOrFail($id);

            // Check: user must be the leave owner, or a manager/owner
            $user = $request->user();
            $isLeaveOwner = false;
            if ($leaveRequest->employee && $leaveRequest->employee->user_id === $user->id) {
                $isLeaveOwner = true;
            }

            if (!$isLeaveOwner && !$user->bypassesRbac() && !$user->hasAnyRole(['owner', 'branch_manager'])) {
                return response()->json([
                    'success' => false,
                    'message' => 'You can only cancel your own leave requests.',
                ], 403);
            }

            if (!$leaveRequest->canBeCancelled()) {
                return response()->json([
                    'success' => false,
                    'message' => 'This leave request cannot be cancelled.',
                ], 422);
            }

            DB::transaction(function () use ($leaveRequest) {
                $previousStatus = $leaveRequest->status;
                $leaveRequest->update(['status' => 'cancelled']);

                $balance = HrLeaveBalance::where('employee_id', $leaveRequest->employee_id)
                    ->where('leave_type_id', $leaveRequest->leave_type_id)
                    ->forYear(date('Y'))
                    ->first();

                if ($balance) {
                    if ($previousStatus === 'pending') {
                        $balance->pending_days -= $leaveRequest->total_days;
                    } elseif ($previousStatus === 'approved') {
                        $balance->used_days -= $leaveRequest->total_days;
                    }
                    $balance->recalculate();
                }
            });

            return response()->json([
                'success' => true,
                'message' => 'Leave request cancelled.',
            ]);
        } catch (\Exception $e) {
            Log::error('Leave cancel failed', [
                'leave_id' => $id,
                'user_id' => $request->user()->id,
                'error' => $e->getMessage(),
                'trace' => $e->getTraceAsString(),
            ]);

            return response()->json([
                'success' => false,
                'message' => 'Failed to cancel leave request: ' . $e->getMessage(),
            ], 500);
        }
    }

    /**
     * Get leave balances for an employee.
     */
    public function balances(Request $request, int $employeeId): JsonResponse
    {
        $year = $request->get('year', date('Y'));

        $balances = HrLeaveBalance::with('leaveType:id,name,code,is_paid')
            ->whereHas('leaveType') // Exclude orphaned balances
            ->where('employee_id', $employeeId)
            ->forYear($year)
            ->get();

        // Auto-initialize balances if none exist for this year
        if ($balances->isEmpty()) {
            $employee = HrEmployee::find($employeeId);
            if ($employee) {
                $leaveTypes = HrLeaveType::active()->get();
                foreach ($leaveTypes as $leaveType) {
                    HrLeaveBalance::firstOrCreate(
                        [
                            'employee_id' => $employee->id,
                            'leave_type_id' => $leaveType->id,
                            'year' => $year,
                        ],
                        [
                            'tenant_id' => $employee->tenant_id,
                            'total_days' => $leaveType->default_days_per_year,
                            'used_days' => 0,
                            'pending_days' => 0,
                            'remaining_days' => $leaveType->default_days_per_year,
                            'carried_over_days' => 0,
                        ]
                    );
                }

                $balances = HrLeaveBalance::with('leaveType:id,name,code,is_paid')
                    ->where('employee_id', $employeeId)
                    ->forYear($year)
                    ->get();
            }
        }

        return response()->json([
            'success' => true,
            'data' => $balances,
        ]);
    }

    /**
     * Initialize leave balances for an employee (admin action).
     */
    public function initializeBalances(Request $request, int $employeeId): JsonResponse
    {
        $year = $request->get('year', date('Y'));

        $employee = HrEmployee::findOrFail($employeeId);
        $leaveTypes = HrLeaveType::active()->get();

        $balances = [];
        foreach ($leaveTypes as $leaveType) {
            $balance = HrLeaveBalance::firstOrCreate(
                [
                    'employee_id' => $employee->id,
                    'leave_type_id' => $leaveType->id,
                    'year' => $year,
                ],
                [
                    'tenant_id' => $employee->tenant_id,
                    'total_days' => $leaveType->default_days_per_year,
                    'used_days' => 0,
                    'pending_days' => 0,
                    'remaining_days' => $leaveType->default_days_per_year,
                    'carried_over_days' => 0,
                ]
            );
            $balances[] = $balance;
        }

        return response()->json([
            'success' => true,
            'data' => $balances,
            'message' => 'Leave balances initialized.',
        ]);
    }

    /**
     * Update a specific leave balance (admin/owner action).
     */
    public function updateBalance(Request $request, int $balanceId): JsonResponse
    {
        $user = $request->user();

        if (! $user->bypassesRbac() && ! $user->can('manage_hr_leaves')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $balance = HrLeaveBalance::with('leaveType:id,name', 'employee.user:id,name')->findOrFail($balanceId);

        $validated = $request->validate([
            'total_days' => 'required|numeric|min:0',
            'carried_over_days' => 'sometimes|numeric|min:0',
        ]);

        $balance->total_days = $validated['total_days'];
        if (isset($validated['carried_over_days'])) {
            $balance->carried_over_days = $validated['carried_over_days'];
        }
        $balance->recalculate();

        return response()->json([
            'success' => true,
            'data' => $balance->fresh(['leaveType:id,name', 'employee.user:id,name']),
            'message' => 'Leave balance updated successfully.',
        ]);
    }

    /**
     * Get all leave balances (admin view) with employee info.
     */
    public function allBalances(Request $request): JsonResponse
    {
        $user = $request->user();

        if (! $user->bypassesRbac() && ! $user->can('manage_hr_leaves')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $year = $request->get('year', date('Y'));

        $query = HrLeaveBalance::with([
            'leaveType:id,name,code',
            'employee:id,user_id,department_id,position_id',
            'employee.user:id,name,email',
            'employee.department:id,name',
            'employee.position:id,title',
        ])
            ->whereHas('leaveType') // Exclude orphaned balances (deleted leave types)
            ->forYear($year);

        if ($request->filled('employee_id')) {
            $query->where('employee_id', $request->employee_id);
        }

        if ($request->filled('leave_type_id')) {
            $query->where('leave_type_id', $request->leave_type_id);
        }

        $balances = $query->get();

        // Group by employee for easier frontend consumption
        $grouped = $balances->groupBy('employee_id')->map(function ($employeeBalances) {
            $first = $employeeBalances->first();
            return [
                'employee_id' => $first->employee_id,
                'employee_name' => $first->employee?->user?->name ?? 'N/A',
                'employee_email' => $first->employee?->user?->email ?? '',
                'department' => $first->employee?->department?->name ?? 'Unassigned',
                'position' => $first->employee?->position?->title ?? '—',
                'balances' => $employeeBalances->map(fn($b) => [
                    'id' => $b->id,
                    'leave_type_id' => $b->leave_type_id,
                    'leave_type_name' => $b->leaveType->name,
                    'leave_type_code' => $b->leaveType->code,
                    'total_days' => $b->total_days,
                    'used_days' => $b->used_days,
                    'pending_days' => $b->pending_days,
                    'remaining_days' => $b->remaining_days,
                    'carried_over_days' => $b->carried_over_days,
                ])->values(),
            ];
        })->values();

        return response()->json([
            'success' => true,
            'data' => $grouped,
        ]);
    }

    /**
     * Get my leave requests (for logged-in employee).
     */
    public function myLeaves(Request $request): JsonResponse
    {
        $employee = HrEmployee::where('user_id', $request->user()->id)->first();

        if (!$employee) {
            return response()->json([
                'success' => true,
                'data' => [],
            ]);
        }

        $query = HrLeaveRequest::with(['leaveType:id,name,code', 'reviewer:id,name'])
            ->where('employee_id', $employee->id);

        if ($request->filled('status')) {
            $query->status($request->status);
        }

        $requests = $query->orderBy('created_at', 'desc')->get();

        return response()->json([
            'success' => true,
            'data' => $requests,
        ]);
    }

    /**
     * Calculate leave days between two dates (excluding weekends).
     */
    private function calculateLeaveDays(string $startDate, string $endDate, bool $isHalfDay): float
    {
        if ($isHalfDay) {
            return 0.5;
        }

        $start = \Carbon\Carbon::parse($startDate);
        $end = \Carbon\Carbon::parse($endDate);
        $days = 0;

        while ($start->lte($end)) {
            if (!$start->isWeekend()) {
                $days++;
            }
            $start->addDay();
        }

        return (float) $days;
    }
}
