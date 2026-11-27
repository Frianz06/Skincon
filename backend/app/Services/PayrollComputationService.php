<?php

namespace App\Services;

use App\Models\HrEmployee;
use App\Models\HrPayrollConfig;
use App\Models\HrPayrollItem;
use App\Models\HrPayrollRun;
use App\Models\HrSalaryComponent;
use App\Models\HrTimeEntry;

class PayrollComputationService
{
    public function __construct(
        private readonly AttendanceComputationService $attendanceService
    ) {}

    /**
     * Compute payroll for all eligible employees in a payroll run.
     */
    public function computePayroll(HrPayrollRun $payrollRun, ?array $employeeIds = null): array
    {
        $query = HrEmployee::with('workSchedule.days')->active();

        // Filter by clinic if payroll run is clinic-scoped
        if ($payrollRun->clinic_id) {
            $query->forClinic($payrollRun->clinic_id);
        }

        if (!empty($employeeIds)) {
            $query->whereIn('id', $employeeIds);
        } elseif ($payrollRun->department_id) {
            $query->forDepartment($payrollRun->department_id);
        }

        $employees = $query->get();
        $components = HrSalaryComponent::active()->ordered()->get();
        $config = HrPayrollConfig::getForTenant($payrollRun->tenant_id);

        // Clean up stale payroll items
        if (!empty($employeeIds)) {
            // Remove items for employees NOT in the new selection
            $payrollRun->payrollItems()
                ->whereNotIn('employee_id', $employeeIds)
                ->delete();
        } else {
            // Full recompute: remove items for employees no longer in the query
            $activeEmployeeIds = $employees->pluck('id')->toArray();
            if (empty($activeEmployeeIds)) {
                // No active employees — clear all stale items
                $payrollRun->payrollItems()->delete();
            } else {
                $payrollRun->payrollItems()
                    ->whereNotIn('employee_id', $activeEmployeeIds)
                    ->delete();
            }
        }

        $warnings = [];

        foreach ($employees as $employee) {
            if (!$employee->workSchedule) {
                $warnings[] = [
                    'employee_id' => $employee->id,
                    'name' => $employee->full_name,
                    'message' => 'No work schedule assigned. Using weekday default (Mon-Fri).',
                ];
            }
            $this->computeEmployeePayroll($payrollRun, $employee, $config, $components);
        }

        $payrollRun->recalculateTotals();

        return $warnings;
    }

    /**
     * Compute payroll for a single employee.
     */
    public function computeEmployeePayroll(
        HrPayrollRun $payrollRun,
        HrEmployee $employee,
        ?HrPayrollConfig $config = null,
        $components = null
    ): HrPayrollItem {
        $config = $config ?? HrPayrollConfig::getForTenant($payrollRun->tenant_id);
        $components = $components ?? HrSalaryComponent::active()->ordered()->get();

        $periodStart = $payrollRun->period_start->toDateString();
        $periodEnd = $payrollRun->period_end->toDateString();

        // Get schedule-based attendance summary
        $summary = $this->attendanceService->getSummary($employee, $periodStart, $periodEnd);

        // Apply grace period: exclude late minutes that fall within the grace window
        $gracePeriod = (int) ($config->grace_period_minutes ?? 0);
        if ($gracePeriod > 0) {
            $summary = $this->applyGracePeriod($summary, $employee, $periodStart, $periodEnd, $gracePeriod);
        }

        // Apply minimum OT threshold: zero out OT shorter than minimum
        $minOtMinutes = (int) ($config->minimum_ot_minutes ?? 0);
        if ($minOtMinutes > 0) {
            $summary = $this->applyMinimumOt($summary, $employee, $periodStart, $periodEnd, $minOtMinutes);
        }

        $basicSalary = (float) $employee->basic_salary;
        $proRatedSalary = $this->proRateSalary($basicSalary, $employee->pay_frequency, $payrollRun);

        // Calculate rates from schedule
        $scheduledDays = $summary['scheduled_days'] ?? 22; // fallback (use ?? to not treat 0 as falsy)
        $schedule = $employee->workSchedule;
        $hoursPerDay = 8; // default
        if ($schedule) {
            $workDays = $schedule->days->where('is_rest_day', false);
            $avgHours = $workDays->avg('total_hours');
            if ($avgHours > 0) {
                $hoursPerDay = $avgHours;
            }
        }

        // Monthly-basis rates — used for OT pay and holiday premiums (DOLE convention).
        $workingDaysPerWeek = $schedule ? $schedule->getWorkingDaysPerWeek() : 5;
        $workingDaysPerMonth = $workingDaysPerWeek > 0 ? $workingDaysPerWeek * 4.33 : 22;
        $dailyRate = $basicSalary / $workingDaysPerMonth;
        $hourlyRate = $dailyRate / $hoursPerDay;

        // Period-basis rates — used for attendance-driven deductions so that docking
        // all scheduled days exactly consumes the pro-rated basic (no over/under-deduction).
        $periodDailyRate = $scheduledDays > 0 ? $proRatedSalary / $scheduledDays : $dailyRate;
        $periodHourlyRate = $periodDailyRate / $hoursPerDay;
        $perMinuteRate = $periodHourlyRate / 60;

        // ─── Earnings ──────────────────────────────────────────
        $earnings = [];
        $totalEarnings = $proRatedSalary;

        // Salary component earnings (filtered by apply_frequency)
        foreach ($components as $component) {
            if (!$component->shouldApplyForRun($payrollRun->cutoff_number, $payrollRun->pay_frequency ?? $employee->pay_frequency, $payrollRun->period_end?->toDateString())) continue;
            $amount = $component->computeAmount($proRatedSalary);
            if ($amount <= 0) continue;

            if ($component->isEarning()) {
                $earnings[] = ['code' => $component->code, 'name' => $component->name, 'amount' => round($amount, 2)];
                $totalEarnings += $amount;
            }
        }

        // Overtime pay (by type)
        $overtimePay = $this->computeOvertimePay($summary['overtime_breakdown'], $hourlyRate, $config);
        if ($overtimePay > 0) {
            $earnings[] = ['code' => 'OT_PAY', 'name' => 'Overtime Pay', 'amount' => round($overtimePay, 2)];
            $totalEarnings += $overtimePay;
        }

        // Holiday pay premium
        $holidayPay = $this->computeHolidayPay($summary['holiday_work_breakdown'], $dailyRate, $config);
        if ($holidayPay > 0) {
            $earnings[] = ['code' => 'HOLIDAY_PAY', 'name' => 'Holiday Pay Premium', 'amount' => round($holidayPay, 2)];
            $totalEarnings += $holidayPay;
        }

        // Leave pay — paid leaves are already implicitly included in proRatedSalary
        // (they are not counted as absent, so no deduction is applied). Display
        // details live in the dedicated leave_breakdown column; keeping them out
        // of earnings_breakdown avoids noisy "₱0.00" lines on existing payslip UI.
        // leave_pay is derived from total paid days × periodDailyRate (single rounding)
        // to avoid accumulating per-row rounding error when multiple leave types exist.
        $leaveBreakdown = $this->buildLeaveBreakdown($summary['leave_breakdown'] ?? [], $periodDailyRate);
        $paidLeaveDays = (float) ($summary['leave_days_paid'] ?? 0);
        $leavePay = $paidLeaveDays * $periodDailyRate;

        // ─── Deductions ────────────────────────────────────────
        $deductions = [];
        $totalDeductions = 0;

        // Salary component deductions (filtered by apply_frequency)
        foreach ($components as $component) {
            if (!$component->shouldApplyForRun($payrollRun->cutoff_number, $payrollRun->pay_frequency ?? $employee->pay_frequency, $payrollRun->period_end?->toDateString())) continue;
            $amount = $component->computeAmount($proRatedSalary);
            if ($amount <= 0) continue;

            if ($component->isDeduction()) {
                $deductions[] = ['code' => $component->code, 'name' => $component->name, 'amount' => round($amount, 2)];
                $totalDeductions += $amount;
            }
        }

        // Late deduction
        $lateDeduction = $this->computeLateDeduction(
            $summary['total_late_minutes'], $config, $perMinuteRate
        );
        if ($lateDeduction > 0) {
            $deductions[] = ['code' => 'LATE_DED', 'name' => 'Late Deduction', 'amount' => round($lateDeduction, 2)];
            $totalDeductions += $lateDeduction;
        }

        // Undertime deduction
        $undertimeDeduction = $this->computeUndertimeDeduction(
            $summary['total_undertime_minutes'], $config, $perMinuteRate
        );
        if ($undertimeDeduction > 0) {
            $deductions[] = ['code' => 'UT_DED', 'name' => 'Undertime Deduction', 'amount' => round($undertimeDeduction, 2)];
            $totalDeductions += $undertimeDeduction;
        }

        // Absence deduction — use period-basis rate so absence scales with pro-rated basic.
        $absenceDeduction = $summary['absent_days'] * $periodDailyRate;
        if ($absenceDeduction > 0) {
            $deductions[] = ['code' => 'ABS_DED', 'name' => 'Absence Deduction', 'amount' => round($absenceDeduction, 2)];
            $totalDeductions += $absenceDeduction;
        }

        // Unpaid leave deduction — same period-basis rate as absence so that
        // unpaid days dock the pro-rated basic consistently.
        $unpaidLeaveDays = (float) ($summary['leave_days_unpaid'] ?? 0);
        $unpaidLeaveDeduction = $unpaidLeaveDays * $periodDailyRate;
        if ($unpaidLeaveDeduction > 0) {
            $deductions[] = [
                'code' => 'UNPAID_LEAVE',
                'name' => 'Unpaid Leave Deduction',
                'amount' => round($unpaidLeaveDeduction, 2),
                'days' => round($unpaidLeaveDays, 2),
            ];
            $totalDeductions += $unpaidLeaveDeduction;
        }

        $grossPay = $totalEarnings;
        $netPay = max(0, $grossPay - $totalDeductions);

        return HrPayrollItem::updateOrCreate(
            [
                'payroll_run_id' => $payrollRun->id,
                'employee_id' => $employee->id,
            ],
            [
                'tenant_id' => $payrollRun->tenant_id,
                'basic_salary' => $proRatedSalary,
                'days_worked' => $summary['days_worked'],
                'scheduled_days' => $summary['scheduled_days'],
                'hours_worked' => $summary['total_hours'],
                'overtime_hours' => $summary['total_overtime_hours'],
                'late_deduction_minutes' => $summary['total_late_minutes'],
                'undertime_deduction_minutes' => $summary['total_undertime_minutes'],
                'absences' => $summary['absent_days'],
                'absent_days' => $summary['absent_days'],
                'leave_days_paid' => $summary['leave_days_paid'],
                'leave_days_unpaid' => $summary['leave_days_unpaid'],
                'holiday_days_worked' => $summary['holiday_days_worked'],
                'rest_day_days_worked' => $summary['rest_day_work_days'],
                'late_deduction_amount' => round($lateDeduction, 2),
                'undertime_deduction_amount' => round($undertimeDeduction, 2),
                'absence_deduction_amount' => round($absenceDeduction, 2),
                'unpaid_leave_deduction' => round($unpaidLeaveDeduction, 2),
                'overtime_pay' => round($overtimePay, 2),
                'holiday_pay' => round($holidayPay, 2),
                'leave_pay' => round($leavePay, 2),
                'night_diff_pay' => 0, // Future: implement night diff calculation
                'gross_pay' => round($grossPay, 2),
                'total_earnings' => round($totalEarnings, 2),
                'total_deductions' => round($totalDeductions, 2),
                'net_pay' => round($netPay, 2),
                'earnings_breakdown' => $earnings,
                'deductions_breakdown' => $deductions,
                'leave_breakdown' => $leaveBreakdown,
            ]
        );
    }

    /**
     * Annotate the attendance service's leave_breakdown with a period-basis
     * amount_equivalent per leave type (used for payslip display).
     */
    private function buildLeaveBreakdown(array $raw, float $periodDailyRate): array
    {
        $out = [];
        foreach ($raw as $row) {
            $days = (float) ($row['days'] ?? 0);
            $out[] = [
                'code' => $row['code'] ?? 'UNKNOWN',
                'name' => $row['name'] ?? 'Leave',
                'is_paid' => (bool) ($row['is_paid'] ?? false),
                'days' => round($days, 2),
                'amount_equivalent' => round($days * $periodDailyRate, 2),
            ];
        }
        return $out;
    }

    /**
     * Apply grace period: re-sum late minutes excluding entries within grace.
     * Grace period means if late ≤ grace minutes, that entry is not charged at all.
     */
    private function applyGracePeriod(array $summary, HrEmployee $employee, string $start, string $end, int $gracePeriod): array
    {
        $entries = HrTimeEntry::where('employee_id', $employee->id)
            ->forPeriod($start, $end)
            ->where('is_late', true)
            ->get();

        $adjustedLateMinutes = 0;
        foreach ($entries as $entry) {
            if ($entry->late_minutes > $gracePeriod) {
                $adjustedLateMinutes += $entry->late_minutes;
            }
            // Entries within grace period are forgiven entirely
        }

        $summary['total_late_minutes'] = $adjustedLateMinutes;
        return $summary;
    }

    /**
     * Apply minimum OT threshold: re-sum OT excluding entries below minimum.
     * If an entry's OT is less than minimum_ot_minutes, it doesn't count.
     */
    private function applyMinimumOt(array $summary, HrEmployee $employee, string $start, string $end, int $minOtMinutes): array
    {
        // Only HR-approved, non-legacy overtime counts toward payroll.
        $entries = HrTimeEntry::where('employee_id', $employee->id)
            ->forPeriod($start, $end)
            ->where('is_overtime_legacy', false)
            ->where('overtime_status', 'approved')
            ->where('overtime_hours', '>', 0)
            ->get();

        $adjustedOt = 0;
        $adjustedBreakdown = ['regular' => 0, 'rest_day' => 0, 'regular_holiday' => 0, 'special_holiday' => 0];

        foreach ($entries as $entry) {
            $otMinutes = $entry->overtime_hours * 60;
            if ($otMinutes < $minOtMinutes) {
                continue; // Skip OT below threshold
            }

            $adjustedOt += $entry->overtime_hours;

            // Prefer HR-tagged overtime_type; fall back to deriving from day context.
            $bucket = $entry->overtime_type;
            if (!$bucket) {
                if ($entry->is_rest_day_work) $bucket = 'rest_day';
                elseif ($entry->is_holiday_work && $entry->holiday_type === 'regular') $bucket = 'regular_holiday';
                elseif ($entry->is_holiday_work && $entry->holiday_type === 'special') $bucket = 'special_holiday';
                else $bucket = 'regular';
            }

            if (!isset($adjustedBreakdown[$bucket])) $bucket = 'regular';
            $adjustedBreakdown[$bucket] += $entry->overtime_hours;
        }

        $summary['total_overtime_hours'] = round($adjustedOt, 2);
        $summary['overtime_breakdown'] = $adjustedBreakdown;
        return $summary;
    }

    /**
     * Pro-rate salary based on pay frequency.
     */
    private function proRateSalary(float $monthlySalary, string $payFrequency, HrPayrollRun $payrollRun): float
    {
        return match ($payFrequency) {
            'monthly' => $monthlySalary,
            'semi_monthly' => $monthlySalary / 2,
            'weekly' => ($monthlySalary * 12) / 52,
            default => $monthlySalary,
        };
    }

    /**
     * Compute late deduction using payroll config.
     */
    private function computeLateDeduction(int $lateMinutes, HrPayrollConfig $config, float $perMinuteRate): float
    {
        if ($lateMinutes <= 0) return 0;

        return match ($config->late_deduction_type) {
            'per_minute_salary' => $lateMinutes * $perMinuteRate,
            'fixed' => $config->late_deduction_rate,
            'none' => 0,
            default => $lateMinutes * $perMinuteRate,
        };
    }

    /**
     * Compute undertime deduction using payroll config.
     */
    private function computeUndertimeDeduction(int $undertimeMinutes, HrPayrollConfig $config, float $perMinuteRate): float
    {
        if ($undertimeMinutes <= 0) return 0;

        return match ($config->undertime_deduction_type) {
            'per_minute_salary' => $undertimeMinutes * $perMinuteRate,
            'fixed' => $config->undertime_deduction_rate,
            'none' => 0,
            default => $undertimeMinutes * $perMinuteRate,
        };
    }

    /**
     * Compute overtime pay with different multipliers per day type.
     */
    private function computeOvertimePay(array $overtimeBreakdown, float $hourlyRate, HrPayrollConfig $config): float
    {
        $total = 0;
        $total += ($overtimeBreakdown['regular'] ?? 0) * $hourlyRate * (float) $config->ot_regular_multiplier;
        $total += ($overtimeBreakdown['rest_day'] ?? 0) * $hourlyRate * (float) $config->ot_rest_day_multiplier;
        $total += ($overtimeBreakdown['regular_holiday'] ?? 0) * $hourlyRate * (float) $config->ot_regular_holiday_multiplier;
        $total += ($overtimeBreakdown['special_holiday'] ?? 0) * $hourlyRate * (float) $config->ot_special_holiday_multiplier;

        return $total;
    }

    /**
     * Compute holiday pay premiums.
     */
    private function computeHolidayPay(array $holidayWorkBreakdown, float $dailyRate, HrPayrollConfig $config): float
    {
        $total = 0;
        // Premium = (rate - 1) * daily_rate (base pay already counted)
        $total += ($holidayWorkBreakdown['regular'] ?? 0) * $dailyRate * ((float) $config->regular_holiday_rate - 1);
        $total += ($holidayWorkBreakdown['special'] ?? 0) * $dailyRate * ((float) $config->special_holiday_rate - 1);

        return $total;
    }
}
