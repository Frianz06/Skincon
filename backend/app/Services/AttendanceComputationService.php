<?php

namespace App\Services;

use App\Models\ClinicHoliday;
use App\Models\HrEmployee;
use App\Models\HrLeaveRequest;
use App\Models\HrTimeEntry;
use Illuminate\Support\Carbon;

class AttendanceComputationService
{
    /**
     * Get full attendance summary for an employee for a payroll period.
     */
    public function getSummary(HrEmployee $employee, string $periodStart, string $periodEnd): array
    {
        $schedule = $employee->workSchedule;
        $scheduleDays = $schedule?->days?->keyBy('day_of_week') ?? collect();

        $entries = HrTimeEntry::where('employee_id', $employee->id)
            ->forPeriod($periodStart, $periodEnd)
            ->get()
            ->keyBy(fn ($e) => Carbon::parse($e->date)->format('Y-m-d'));

        $approvedLeaves = $this->getApprovedLeaveDates($employee->id, $periodStart, $periodEnd);
        $holidays = $this->getHolidayDates($employee->tenant_id, $periodStart, $periodEnd);

        $scheduledDays = 0;
        $daysWorked = 0;
        $absentDays = 0;
        $totalHours = 0;
        $totalLateMinutes = 0;
        $totalUndertimeMinutes = 0;
        $totalOvertimeHours = 0;
        $restDayWorkDays = 0;
        $holidayWorkDays = 0;
        $leaveDaysPaid = 0;
        $leaveDaysUnpaid = 0;

        // OT breakdown by type
        $overtimeBreakdown = [
            'regular' => 0,
            'rest_day' => 0,
            'regular_holiday' => 0,
            'special_holiday' => 0,
        ];

        // Holiday work breakdown
        $holidayWorkBreakdown = [
            'regular' => 0,
            'special' => 0,
        ];

        // Leave breakdown keyed by leave type code
        // ['VL' => ['code' => 'VL', 'name' => 'Vacation Leave', 'days' => 2.5, 'is_paid' => true]]
        $leaveBreakdown = [];

        $cursor = Carbon::parse($periodStart);
        $end = Carbon::parse($periodEnd);

        while ($cursor->lte($end)) {
            $dateStr = $cursor->format('Y-m-d');
            $dayOfWeek = $cursor->dayOfWeek; // 0=Sun ... 6=Sat
            $dayConfig = $scheduleDays->get($dayOfWeek);

            $isRestDay = $dayConfig ? $dayConfig->is_rest_day : $cursor->isWeekend();
            $isScheduledWorkDay = !$isRestDay;
            $holidayType = $holidays[$dateStr] ?? null;

            if ($isScheduledWorkDay) {
                $scheduledDays++;
            }

            $entry = $entries->get($dateStr);
            $leaveInfo = $approvedLeaves[$dateStr] ?? null;

            if ($entry) {
                // Employee worked this day
                $daysWorked++;
                $totalHours += (float) ($entry->total_hours ?? 0);
                $totalLateMinutes += (int) $entry->late_minutes;
                $totalUndertimeMinutes += (int) $entry->undertime_minutes;

                // Only HR-approved, non-legacy overtime contributes to payable OT.
                $isPayableOt = !$entry->is_overtime_legacy && $entry->overtime_status === 'approved';
                $otHours = $isPayableOt ? (float) ($entry->overtime_hours ?? 0) : 0.0;
                $totalOvertimeHours += $otHours;

                // Bucket by stored overtime_type (set by HR at approval) with fallback to day context.
                $bucket = $entry->overtime_type;
                if (!$bucket || !isset($overtimeBreakdown[$bucket])) {
                    if ($isRestDay) $bucket = 'rest_day';
                    elseif ($holidayType === 'regular') $bucket = 'regular_holiday';
                    elseif ($holidayType === 'special') $bucket = 'special_holiday';
                    else $bucket = 'regular';
                }
                $overtimeBreakdown[$bucket] += $otHours;

                if ($isRestDay) {
                    $restDayWorkDays++;
                } elseif ($holidayType === 'regular') {
                    $holidayWorkDays++;
                    $holidayWorkBreakdown['regular']++;
                } elseif ($holidayType === 'special') {
                    $holidayWorkDays++;
                    $holidayWorkBreakdown['special']++;
                }
            } elseif ($leaveInfo && $isScheduledWorkDay && !$holidayType) {
                // On approved leave — only count on scheduled working days that
                // are not holidays. Rest days / holidays don't burn leave balance
                // and aren't counted as paid/unpaid leave for payroll purposes.
                $dayFraction = (float) ($leaveInfo['day_fraction'] ?? 1.0);

                if ($leaveInfo['is_paid']) {
                    $leaveDaysPaid += $dayFraction;
                } else {
                    $leaveDaysUnpaid += $dayFraction;
                }

                $code = $leaveInfo['code'] ?? 'UNKNOWN';
                if (!isset($leaveBreakdown[$code])) {
                    $leaveBreakdown[$code] = [
                        'code' => $code,
                        'name' => $leaveInfo['name'] ?? $code,
                        'is_paid' => (bool) $leaveInfo['is_paid'],
                        'days' => 0.0,
                    ];
                }
                $leaveBreakdown[$code]['days'] += $dayFraction;

                // Half-day leave with no time entry → remaining half is absent.
                if ($dayFraction < 1.0) {
                    $absentDays += (1.0 - $dayFraction);
                }
            } elseif ($isScheduledWorkDay && !$holidayType) {
                // No entry, no leave, not a holiday → absent
                $absentDays++;
            }
            // If it's a holiday and no entry — employee gets holiday pay (not absent)

            $cursor->addDay();
        }

        // Round fractional leave/absent day totals to 2 decimals for stable output.
        $leaveBreakdownOut = array_values(array_map(function ($row) {
            $row['days'] = round($row['days'], 2);
            return $row;
        }, $leaveBreakdown));

        return [
            'scheduled_days' => $scheduledDays,
            'days_worked' => $daysWorked,
            'absent_days' => round($absentDays, 2),
            'total_hours' => round($totalHours, 2),
            'total_late_minutes' => $totalLateMinutes,
            'total_undertime_minutes' => $totalUndertimeMinutes,
            'total_overtime_hours' => round($totalOvertimeHours, 2),
            'rest_day_work_days' => $restDayWorkDays,
            'holiday_days_worked' => $holidayWorkDays,
            'leave_days_paid' => round($leaveDaysPaid, 2),
            'leave_days_unpaid' => round($leaveDaysUnpaid, 2),
            'overtime_breakdown' => $overtimeBreakdown,
            'holiday_work_breakdown' => $holidayWorkBreakdown,
            'leave_breakdown' => $leaveBreakdownOut,
        ];
    }

    /**
     * Get scheduled working days count for an employee in a period.
     */
    public function getScheduledWorkDays(HrEmployee $employee, string $start, string $end): int
    {
        $schedule = $employee->workSchedule;
        $scheduleDays = $schedule?->days?->keyBy('day_of_week') ?? collect();

        $count = 0;
        $cursor = Carbon::parse($start);
        $endDate = Carbon::parse($end);

        while ($cursor->lte($endDate)) {
            $dayConfig = $scheduleDays->get($cursor->dayOfWeek);
            $isRestDay = $dayConfig ? $dayConfig->is_rest_day : $cursor->isWeekend();

            if (!$isRestDay) {
                $count++;
            }
            $cursor->addDay();
        }

        return $count;
    }

    /**
     * Check if a date is a rest day for an employee.
     */
    public function isRestDay(HrEmployee $employee, string $date): bool
    {
        $dayOfWeek = Carbon::parse($date)->dayOfWeek;
        $dayConfig = $employee->workSchedule?->getDayConfig($dayOfWeek);

        return $dayConfig ? $dayConfig->is_rest_day : Carbon::parse($date)->isWeekend();
    }

    /**
     * Check if a date is a holiday for a tenant. Returns holiday type or null.
     */
    public function isHoliday(int $tenantId, string $date): ?string
    {
        $holiday = ClinicHoliday::withoutGlobalScopes()
            ->where('tenant_id', $tenantId)
            ->forDate($date)
            ->first();

        return $holiday?->type;
    }

    /**
     * Get all approved leave dates for an employee in a period.
     * Returns ['Y-m-d' => ['is_paid' => bool, 'code' => string, 'name' => string, 'day_fraction' => float]]
     */
    public function getApprovedLeaveDates(int $employeeId, string $start, string $end): array
    {
        $leaves = HrLeaveRequest::where('employee_id', $employeeId)
            ->where('status', 'approved')
            ->where(function ($q) use ($start, $end) {
                $q->whereBetween('start_date', [$start, $end])
                  ->orWhereBetween('end_date', [$start, $end])
                  ->orWhere(function ($q2) use ($start, $end) {
                      $q2->where('start_date', '<=', $start)
                         ->where('end_date', '>=', $end);
                  });
            })
            ->with('leaveType:id,code,name,is_paid')
            ->get();

        $dates = [];
        foreach ($leaves as $leave) {
            $type = $leave->leaveType;
            // Skip leaves with a broken leave_type FK so payroll doesn't silently
            // deduct pay from an undefined "unpaid unknown" entry.
            if (!$type) {
                continue;
            }
            $isPaid = (bool) $type->is_paid;
            $code = $type->code;
            $name = $type->name;
            $dayFraction = $leave->is_half_day ? 0.5 : 1.0;

            $cursor = Carbon::parse($leave->start_date);
            $leaveEnd = Carbon::parse($leave->end_date);

            while ($cursor->lte($leaveEnd)) {
                $dateStr = $cursor->format('Y-m-d');
                if ($dateStr >= $start && $dateStr <= $end) {
                    $dates[$dateStr] = [
                        'is_paid' => $isPaid,
                        'code' => $code,
                        'name' => $name,
                        'day_fraction' => $dayFraction,
                    ];
                }
                $cursor->addDay();
            }
        }

        return $dates;
    }

    /**
     * Get all holidays for a tenant in a period.
     * Returns ['Y-m-d' => 'regular'|'special']
     */
    public function getHolidayDates(int $tenantId, string $start, string $end): array
    {
        $holidays = ClinicHoliday::withoutGlobalScopes()
            ->where('tenant_id', $tenantId)
            ->whereBetween('date', [$start, $end])
            ->get();

        $dates = [];
        foreach ($holidays as $holiday) {
            $dates[Carbon::parse($holiday->date)->format('Y-m-d')] = $holiday->type ?? 'special';
        }

        return $dates;
    }
}
