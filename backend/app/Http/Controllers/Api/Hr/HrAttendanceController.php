<?php

namespace App\Http\Controllers\Api\Hr;

use App\Http\Controllers\Controller;
use App\Models\ClinicHoliday;
use App\Models\HrEmployee;
use App\Models\HrPayrollConfig;
use App\Models\HrPayrollRun;
use App\Models\HrTimeEntry;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Carbon;

class HrAttendanceController extends Controller
{
    /**
     * List time entries with filters.
     */
    public function index(Request $request): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('view_hr_attendance')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized'], 403);
        }

        $query = HrTimeEntry::with([
            'employee.user:id,name',
            'employee.workSchedule:id,name',
            'overtimeApprover:id,name',
        ]);

        if ($request->filled('clinic_id')) {
            $query->where('clinic_id', $request->clinic_id);
        }

        if ($request->filled('employee_id')) {
            $query->where('employee_id', $request->employee_id);
        }

        if ($request->filled('date')) {
            $query->forDate($request->date);
        }

        if ($request->filled('start_date') && $request->filled('end_date')) {
            $query->forPeriod($request->start_date, $request->end_date);
        }

        if ($request->filled('status')) {
            $query->status($request->status);
        }

        if ($request->filled('search')) {
            $search = $request->search;
            $query->whereHas('employee.user', function ($q) use ($search) {
                $q->where('name', 'like', "%{$search}%");
            });
        }

        if ($request->filled('work_schedule_id')) {
            $query->whereHas('employee', function ($q) use ($request) {
                $q->where('work_schedule_id', $request->work_schedule_id);
            });
        }

        if ($request->filled('overtime_status')) {
            $query->where('overtime_status', $request->overtime_status)
                  ->where('is_overtime_legacy', false);
        }

        $entries = $query->orderBy('date', 'desc')
            ->orderBy('clock_in', 'desc')
            ->paginate($request->get('per_page', 15));

        return response()->json([
            'success' => true,
            'data' => $entries->items(),
            'meta' => [
                'current_page' => $entries->currentPage(),
                'last_page' => $entries->lastPage(),
                'per_page' => $entries->perPage(),
                'total' => $entries->total(),
            ],
        ]);
    }

    /**
     * Clock in an employee using their assigned schedule.
     */
    public function clockIn(Request $request): JsonResponse
    {
        $user = $request->user();
        $employee = HrEmployee::with('workSchedule.days')->where('user_id', $user->id)->first();

        if (!$employee) {
            // Auto-create HR employee record for team members
            if (!$user->tenant_id) {
                return response()->json([
                    'success' => false,
                    'message' => 'No tenant assigned to this user.',
                ], 403);
            }

            $employee = HrEmployee::create([
                'tenant_id' => $user->tenant_id,
                'user_id' => $user->id,
                'date_hired' => $user->created_at->toDateString(),
                'employment_type' => 'full_time',
                'employment_status' => 'active',
            ]);
            $employee->load('workSchedule.days');
        }

        // Check if already clocked in today
        $today = now()->toDateString();
        $existing = HrTimeEntry::where('employee_id', $employee->id)
            ->forDate($today)
            ->first();

        if ($existing && $existing->isClockedIn()) {
            return response()->json([
                'success' => false,
                'message' => 'You are already clocked in today.',
            ], 422);
        }

        if ($existing) {
            return response()->json([
                'success' => false,
                'message' => 'You already have a time entry for today.',
            ], 422);
        }

        $validated = $request->validate([
            'latitude' => 'nullable|numeric',
            'longitude' => 'nullable|numeric',
            'address' => 'nullable|string|max:255',
        ]);

        $now = now();
        $dayOfWeek = $now->dayOfWeek;

        // Get schedule config for today
        $schedule = $employee->workSchedule;
        $dayConfig = $schedule?->getDayConfig($dayOfWeek);
        $isRestDay = $dayConfig ? $dayConfig->is_rest_day : $now->isWeekend();

        // Get payroll config for grace period
        $config = HrPayrollConfig::getForTenant($employee->tenant_id);
        $gracePeriod = $config->grace_period_minutes;

        // Determine scheduled times
        $scheduledStart = $dayConfig && !$isRestDay ? $dayConfig->start_time : null;
        $scheduledEnd = $dayConfig && !$isRestDay ? $dayConfig->end_time : null;

        // Check if holiday
        $holiday = ClinicHoliday::withoutGlobalScopes()
            ->where('tenant_id', $employee->tenant_id)
            ->forDate($today)
            ->first();

        // Compute late minutes
        $isLate = false;
        $lateMinutes = 0;
        if ($scheduledStart && !$isRestDay) {
            $expectedStart = Carbon::parse($today . ' ' . $scheduledStart);
            $graceEnd = $expectedStart->copy()->addMinutes($gracePeriod);
            if ($now->isAfter($graceEnd)) {
                $isLate = true;
                $lateMinutes = (int) $now->diffInMinutes($expectedStart);
            }
        }

        $entry = HrTimeEntry::create([
            'clinic_id' => $employee->clinic_id,
            'employee_id' => $employee->id,
            'date' => $today,
            'clock_in' => $now,
            'clock_in_latitude' => $validated['latitude'] ?? null,
            'clock_in_longitude' => $validated['longitude'] ?? null,
            'clock_in_address' => $validated['address'] ?? null,
            'status' => 'clocked_in',
            'scheduled_start' => $scheduledStart,
            'scheduled_end' => $scheduledEnd,
            'is_rest_day_work' => $isRestDay,
            'is_holiday_work' => $holiday !== null,
            'holiday_type' => $holiday?->type,
            'is_late' => $isLate,
            'late_minutes' => $lateMinutes,
        ]);

        $entry->load('employee.user:id,name');

        return response()->json([
            'success' => true,
            'data' => $entry,
            'message' => 'Clocked in successfully.',
        ], 201);
    }

    /**
     * Clock out an employee using their assigned schedule.
     */
    public function clockOut(Request $request): JsonResponse
    {
        $user = $request->user();
        $employee = HrEmployee::with('workSchedule.days')->where('user_id', $user->id)->first();

        if (!$employee) {
            return response()->json([
                'success' => false,
                'message' => 'No HR employee record found for this user.',
            ], 404);
        }

        $today = now()->toDateString();
        $entry = HrTimeEntry::where('employee_id', $employee->id)
            ->forDate($today)
            ->clockedIn()
            ->first();

        if (!$entry) {
            return response()->json([
                'success' => false,
                'message' => 'No active clock-in found for today.',
            ], 422);
        }

        $validated = $request->validate([
            'latitude' => 'nullable|numeric',
            'longitude' => 'nullable|numeric',
            'address' => 'nullable|string|max:255',
            'break_minutes' => 'nullable|integer|min:0',
        ]);

        $now = now();
        $config = HrPayrollConfig::getForTenant($employee->tenant_id);

        // Get schedule config
        $dayConfig = $employee->workSchedule?->getDayConfig($now->dayOfWeek);
        $scheduledEnd = $entry->scheduled_end;

        // Calculate break minutes from schedule if not manually provided
        $breakMinutes = $validated['break_minutes'] ?? $entry->break_minutes;
        if ($breakMinutes == 0 && $dayConfig && !$dayConfig->is_rest_day) {
            $breakMinutes = $dayConfig->getBreakMinutes();
        }

        // Calculate total hours
        $diffMinutes = $entry->clock_in->diffInMinutes($now);
        $workMinutes = $diffMinutes - $breakMinutes;
        $totalHours = round($workMinutes / 60, 2);

        // Compute undertime
        $isUndertime = false;
        $undertimeMinutes = 0;
        if ($scheduledEnd && !$entry->is_rest_day_work) {
            $expectedEnd = Carbon::parse($today . ' ' . $scheduledEnd);
            if ($now->isBefore($expectedEnd)) {
                $isUndertime = true;
                $undertimeMinutes = (int) $now->diffInMinutes($expectedEnd);
            }
        }

        // Detect overtime (but do NOT auto-approve — HR must review).
        // Run against the in-memory entry with clock_out already set so the helper
        // sees the final state.
        $entry->clock_out = $now;
        $otFields = $entry->computeOvertimeFields((int) $config->minimum_ot_minutes);

        $entry->update(array_merge([
            'clock_out' => $now,
            'clock_out_latitude' => $validated['latitude'] ?? null,
            'clock_out_longitude' => $validated['longitude'] ?? null,
            'clock_out_address' => $validated['address'] ?? null,
            'break_minutes' => $breakMinutes,
            'status' => 'clocked_out',
            'total_hours' => $totalHours,
            'is_undertime' => $isUndertime,
            'undertime_minutes' => $undertimeMinutes,
        ], $otFields));

        $entry->load('employee.user:id,name');

        return response()->json([
            'success' => true,
            'data' => $entry,
            'message' => 'Clocked out successfully.',
        ]);
    }

    /**
     * Show a single time entry.
     */
    public function show(Request $request, int $id): JsonResponse
    {
        $user = $request->user();
        $entry = HrTimeEntry::with([
            'employee.user:id,name,email',
            'employee.workSchedule:id,name',
            'adjustedByUser:id,name',
            'overtimeApprover:id,name',
        ])->findOrFail($id);

        // Employees may view only their own entries; otherwise require attendance permission.
        $isOwnEntry = $entry->employee && $entry->employee->user_id === $user->id;
        if (!$isOwnEntry && !$user->bypassesRbac() && !$user->can('view_hr_attendance')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized'], 403);
        }

        return response()->json([
            'success' => true,
            'data' => $entry,
        ]);
    }

    /**
     * Adjust a time entry (admin action).
     */
    public function adjust(Request $request, int $id): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('manage_hr_attendance')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized'], 403);
        }

        $entry = HrTimeEntry::findOrFail($id);

        // Block adjustment if a payroll run covering this date is already approved/released.
        $lockingRun = HrPayrollRun::withoutGlobalScopes()
            ->where('tenant_id', $entry->tenant_id)
            ->where('period_start', '<=', $entry->date)
            ->where('period_end', '>=', $entry->date)
            ->whereIn('status', ['approved', 'released'])
            ->first();

        if ($lockingRun) {
            return response()->json([
                'success' => false,
                'message' => "Payroll run {$lockingRun->payroll_number} for this period is already {$lockingRun->status}. Time entries cannot be adjusted.",
            ], 422);
        }

        // overtime_hours intentionally excluded — OT must flow through approve/reject endpoints.
        $validated = $request->validate([
            'clock_in' => 'sometimes|date',
            'clock_out' => 'sometimes|date|after:clock_in',
            'break_minutes' => 'sometimes|integer|min:0',
            'adjustment_reason' => 'required|string|max:500',
        ]);

        $validated['adjusted_by'] = $request->user()->id;
        $validated['status'] = 'adjusted';

        $entry->update($validated);

        // Recalculate total hours if clock times changed
        if (isset($validated['clock_in']) || isset($validated['clock_out'])) {
            $entry->refresh();
            $totalHours = $entry->calculateTotalHours();
            if ($totalHours !== null) {
                $entry->update(['total_hours' => $totalHours]);
            }

            // Always recompute OT detection when clock times change. If the entry was previously
            // approved/rejected, resetting to 'pending' forces HR to re-review with the new times —
            // this prevents stale approved_overtime_hours from being paid out on altered data.
            if (!$entry->is_overtime_legacy) {
                $config = HrPayrollConfig::getForTenant($entry->tenant_id);
                $entry->update($entry->computeOvertimeFields((int) $config->minimum_ot_minutes));
            }
        }

        $entry->load(['employee.user:id,name', 'adjustedByUser:id,name']);

        return response()->json([
            'success' => true,
            'data' => $entry,
            'message' => 'Time entry adjusted successfully.',
        ]);
    }

    /**
     * Approve detected overtime for a time entry.
     */
    public function approveOvertime(Request $request, int $id): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('approve_hr_overtime')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized'], 403);
        }

        $entry = HrTimeEntry::with('employee:id,user_id')->findOrFail($id);

        // Prevent self-approval — the approver must not be the employee whose entry this is.
        if ($entry->employee && $entry->employee->user_id === $user->id && !$user->bypassesRbac()) {
            return response()->json([
                'success' => false,
                'message' => 'You cannot approve your own overtime.',
            ], 403);
        }

        if ($entry->is_overtime_legacy) {
            return response()->json([
                'success' => false,
                'message' => 'Legacy attendance entries cannot have overtime approved.',
            ], 422);
        }

        if ($entry->overtime_status === 'none' || $entry->detected_overtime_minutes <= 0) {
            return response()->json([
                'success' => false,
                'message' => 'No overtime was detected on this entry.',
            ], 422);
        }

        // Block approval if a payroll run covering this date is already approved or released.
        $lockingRun = HrPayrollRun::withoutGlobalScopes()
            ->where('tenant_id', $entry->tenant_id)
            ->where('period_start', '<=', $entry->date)
            ->where('period_end', '>=', $entry->date)
            ->whereIn('status', ['approved', 'released'])
            ->first();

        if ($lockingRun) {
            return response()->json([
                'success' => false,
                'message' => "Payroll run {$lockingRun->payroll_number} for this period is already {$lockingRun->status}. Late overtime approvals must be handled in the next payroll cycle.",
            ], 422);
        }

        $detectedHours = round($entry->detected_overtime_minutes / 60, 2);

        $validated = $request->validate([
            'approved_hours' => ['required', 'numeric', 'min:0', 'max:' . $detectedHours],
            'overtime_type' => ['nullable', 'in:regular,rest_day,regular_holiday,special_holiday'],
            'notes' => ['nullable', 'string', 'max:500'],
        ]);

        $approvedHours = round((float) $validated['approved_hours'], 2);

        // Validate overtime_type against the entry's day context — HR cannot upgrade a regular day
        // to a holiday/rest-day rate (would inflate OT pay). Allow downgrade (e.g. regular on rest day).
        $requestedType = $validated['overtime_type'] ?? $entry->overtime_type ?? 'regular';
        $allowedTypes = ['regular'];
        if ($entry->is_rest_day_work) $allowedTypes[] = 'rest_day';
        if ($entry->is_holiday_work && $entry->holiday_type === 'regular') $allowedTypes[] = 'regular_holiday';
        if ($entry->is_holiday_work && $entry->holiday_type === 'special') $allowedTypes[] = 'special_holiday';

        if (!in_array($requestedType, $allowedTypes, true)) {
            return response()->json([
                'success' => false,
                'message' => "Overtime type '{$requestedType}' is not allowed for this day. Allowed: " . implode(', ', $allowedTypes) . '.',
                'errors' => ['overtime_type' => ['Selected type is not valid for this day context.']],
            ], 422);
        }

        if (abs($approvedHours - $detectedHours) > 0.005 && empty($validated['notes'])) {
            return response()->json([
                'success' => false,
                'message' => 'A note is required when approved hours differ from detected hours.',
                'errors' => ['notes' => ['A reason/note is required when adjusting the approved hours.']],
            ], 422);
        }

        $entry->update([
            'overtime_status' => 'approved',
            'overtime_type' => $requestedType,
            'approved_overtime_hours' => $approvedHours,
            'overtime_hours' => $approvedHours,
            'overtime_approved_by' => $user->id,
            'overtime_approved_at' => now(),
            'overtime_notes' => $validated['notes'] ?? null,
        ]);

        $entry->load(['employee.user:id,name', 'overtimeApprover:id,name']);

        return response()->json([
            'success' => true,
            'data' => $entry,
            'message' => 'Overtime approved.',
        ]);
    }

    /**
     * Reject detected overtime for a time entry.
     */
    public function rejectOvertime(Request $request, int $id): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('approve_hr_overtime')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized'], 403);
        }

        $entry = HrTimeEntry::with('employee:id,user_id')->findOrFail($id);

        if ($entry->employee && $entry->employee->user_id === $user->id && !$user->bypassesRbac()) {
            return response()->json([
                'success' => false,
                'message' => 'You cannot reject your own overtime.',
            ], 403);
        }

        if ($entry->is_overtime_legacy) {
            return response()->json([
                'success' => false,
                'message' => 'Legacy attendance entries cannot be modified.',
            ], 422);
        }

        if ($entry->overtime_status === 'none') {
            return response()->json([
                'success' => false,
                'message' => 'No overtime was detected on this entry.',
            ], 422);
        }

        $lockingRun = HrPayrollRun::withoutGlobalScopes()
            ->where('tenant_id', $entry->tenant_id)
            ->where('period_start', '<=', $entry->date)
            ->where('period_end', '>=', $entry->date)
            ->whereIn('status', ['approved', 'released'])
            ->first();

        if ($lockingRun) {
            return response()->json([
                'success' => false,
                'message' => "Payroll run {$lockingRun->payroll_number} for this period is already {$lockingRun->status} and cannot be modified.",
            ], 422);
        }

        $validated = $request->validate([
            'notes' => ['nullable', 'string', 'max:500'],
        ]);

        $entry->update([
            'overtime_status' => 'rejected',
            'approved_overtime_hours' => 0,
            'overtime_hours' => 0,
            'overtime_approved_by' => $user->id,
            'overtime_approved_at' => now(),
            'overtime_notes' => $validated['notes'] ?? null,
        ]);

        $entry->load(['employee.user:id,name', 'overtimeApprover:id,name']);

        return response()->json([
            'success' => true,
            'data' => $entry,
            'message' => 'Overtime rejected.',
        ]);
    }

    /**
     * Get attendance summary for an employee for a period.
     */
    public function employeeSummary(Request $request, int $employeeId): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('view_hr_attendance')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized'], 403);
        }

        $request->validate([
            'start_date' => 'required|date',
            'end_date' => 'required|date|after_or_equal:start_date',
        ]);

        $entries = HrTimeEntry::where('employee_id', $employeeId)
            ->forPeriod($request->start_date, $request->end_date)
            ->get();

        return response()->json([
            'success' => true,
            'data' => [
                'employee_id' => $employeeId,
                'period' => [
                    'start' => $request->start_date,
                    'end' => $request->end_date,
                ],
                'total_entries' => $entries->count(),
                'total_hours' => round($entries->sum('total_hours'), 2),
                'total_overtime_hours' => round($entries->sum('overtime_hours'), 2),
                'late_count' => $entries->where('is_late', true)->count(),
                'total_late_minutes' => $entries->sum('late_minutes'),
                'undertime_count' => $entries->where('is_undertime', true)->count(),
                'total_undertime_minutes' => $entries->sum('undertime_minutes'),
                'entries' => $entries,
            ],
        ]);
    }

    /**
     * Get current attendance status for the logged-in user.
     */
    public function myStatus(Request $request): JsonResponse
    {
        $employee = HrEmployee::with('workSchedule:id,name')
            ->where('user_id', $request->user()->id)->first();

        if (!$employee) {
            return response()->json([
                'success' => true,
                'data' => [
                    'has_employee_record' => false,
                ],
            ]);
        }

        $today = now()->toDateString();
        $entry = HrTimeEntry::where('employee_id', $employee->id)
            ->forDate($today)
            ->first();

        return response()->json([
            'success' => true,
            'data' => [
                'has_employee_record' => true,
                'employee_id' => $employee->id,
                'schedule' => $employee->workSchedule,
                'today_entry' => $entry,
                'is_clocked_in' => $entry?->isClockedIn() ?? false,
            ],
        ]);
    }
}
