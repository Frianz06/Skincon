<?php

namespace Tests\Feature;

use App\Models\HrEmployee;
use App\Models\HrPayrollConfig;
use App\Models\HrPayrollItem;
use App\Models\HrPayrollRun;
use App\Models\HrSalaryComponent;
use App\Models\HrTimeEntry;
use App\Models\HrWorkSchedule;
use App\Models\HrWorkScheduleDay;
use App\Models\Tenant;
use App\Models\User;
use App\Services\AttendanceComputationService;
use App\Services\PayrollComputationService;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Artisan;
use Illuminate\Support\Carbon;
use Tests\TestCase;

/**
 * End-to-end payroll engine computation tests.
 *
 * Tests the full pipeline: salary components → attendance summary →
 * PayrollComputationService → HrPayrollItem with exact PH amounts.
 *
 * Baseline employee: ₱30,000/month, semi-monthly, Mon-Fri 8AM-5PM.
 *
 * Key rates (used in every assertion):
 *   working_days_per_month = 5 × 4.33 = 21.65
 *   daily_rate             = 30,000 / 21.65 ≈ ₱1,385.68
 *   hourly_rate            = daily_rate / 8  ≈ ₱173.21
 *   per_minute_rate        = hourly_rate / 60 ≈ ₱2.887
 *   pro_rated (semi)       = 30,000 / 2 = ₱15,000
 *   philhealth (2.5%)      = 15,000 × 0.025 = ₱375.00
 *   pagibig (fixed)        = ₱200.00
 *   sss (fixed)            = ₱900.00
 */
class PayrollEngineComputationTest extends TestCase
{
    use RefreshDatabase;

    // ─── Shared fixtures ─────────────────────────────────────────────────────

    private Tenant $tenant;
    private User $owner;
    private HrEmployee $employee;
    private HrPayrollConfig $config;
    private PayrollComputationService $service;

    /** Period: Mon Jan 6 – Sun Jan 19 2025 (10 working days Mon-Fri) */
    private const PERIOD_START = '2025-01-06';
    private const PERIOD_END   = '2025-01-19';
    private const BASIC_SALARY = 30000.00;

    protected function setUp(): void
    {
        parent::setUp();

        Artisan::call('db:seed', ['--class' => 'RolePermissionSeeder']);

        // ── Tenant & app context ─────────────────────────────────
        $this->tenant = Tenant::factory()->create(['is_active' => true]);
        app()->instance('current_tenant', $this->tenant);

        // ── Work schedule: Mon-Fri 08:00-17:00 ──────────────────
        $schedule = HrWorkSchedule::create([
            'tenant_id'   => $this->tenant->id,
            'name'        => 'Standard',
            'code'        => 'STD',
            'is_default'  => true,
            'is_active'   => true,
        ]);

        for ($dow = 0; $dow <= 6; $dow++) {
            $isRest = in_array($dow, [0, 6]);
            HrWorkScheduleDay::create([
                'work_schedule_id' => $schedule->id,
                'day_of_week'      => $dow,
                'is_rest_day'      => $isRest,
                'start_time'       => $isRest ? null : '08:00',
                'end_time'         => $isRest ? null : '17:00',
                'break_start'      => $isRest ? null : '12:00',
                'break_end'        => $isRest ? null : '13:00',
                'total_hours'      => $isRest ? null : 8,
            ]);
        }

        // ── Payroll config (PH defaults) ─────────────────────────
        $this->config = HrPayrollConfig::getForTenant($this->tenant->id);

        // ── Owner user (for created_by on payroll runs) ───────────
        $this->owner = User::factory()->create(['tenant_id' => $this->tenant->id]);

        // ── Employee ──────────────────────────────────────────────
        $user = User::factory()->create(['tenant_id' => $this->tenant->id]);

        $this->employee = HrEmployee::create([
            'tenant_id'          => $this->tenant->id,
            'user_id'            => $user->id,
            'work_schedule_id'   => $schedule->id,
            'employment_type'    => 'full_time',
            'employment_status'  => 'active',
            'date_hired'         => '2024-01-01',
            'basic_salary'       => self::BASIC_SALARY,
            'pay_frequency'      => 'semi_monthly',
        ]);

        // ── Salary components (PH statutory + standard) ──────────
        $this->seedComponents();

        // ── Reload with schedule ──────────────────────────────────
        $this->employee->load('workSchedule.days');

        // ── Service ───────────────────────────────────────────────
        $this->service = app(PayrollComputationService::class);
    }

    /**
     * Configure salary components for test determinism.
     * TenantObserver already seeds defaults on tenant creation; we update specific values.
     *
     * Strategy:
     *  - Zero out all optional allowances/bonuses so they don't pollute the expected gross.
     *  - Set the 3 government components to known test values.
     *  - Fix 13th month frequency to 'monthly'.
     */
    private function seedComponents(): void
    {
        // Zero out all optional earning allowances (Rice Subsidy = ₱2,000 by default, etc.)
        HrSalaryComponent::where('tenant_id', $this->tenant->id)
            ->where('type', 'earning')
            ->whereIn('category', ['allowance', 'bonus', 'overtime'])
            ->update(['default_amount' => 0]);

        // Ensure 13th month is on 'monthly' frequency
        HrSalaryComponent::where('tenant_id', $this->tenant->id)
            ->where('code', '13TH_MONTH')
            ->update(['apply_frequency' => 'monthly', 'default_amount' => 0]);

        // SSS: realistic contribution for a ₱30k employee
        HrSalaryComponent::where('tenant_id', $this->tenant->id)
            ->where('code', 'SSS')
            ->update(['apply_frequency' => 'every_run', 'computation_type' => 'fixed', 'default_amount' => 900.00]);

        // PhilHealth: 2.5% of pro-rated salary
        HrSalaryComponent::where('tenant_id', $this->tenant->id)
            ->where('code', 'PHILHEALTH')
            ->update([
                'apply_frequency'  => 'every_run',
                'computation_type' => 'percentage',
                'percentage_base'  => 'basic_salary',
                'percentage_value' => 0.025,
            ]);

        // Pag-IBIG: fixed ₱200
        HrSalaryComponent::where('tenant_id', $this->tenant->id)
            ->where('code', 'PAGIBIG')
            ->update(['apply_frequency' => 'every_run', 'computation_type' => 'fixed', 'default_amount' => 200.00]);
    }

    /**
     * Create a payroll run for the standard period.
     */
    private function makePayrollRun(int $cutoffNumber = 1): HrPayrollRun
    {
        return HrPayrollRun::create([
            'tenant_id'     => $this->tenant->id,
            'period_start'  => self::PERIOD_START,
            'period_end'    => self::PERIOD_END,
            'pay_date'      => '2025-01-20',
            'pay_frequency' => 'semi_monthly',
            'cutoff_number' => $cutoffNumber,
            'status'        => 'draft',
            'created_by'    => $this->owner->id,
        ]);
    }

    /**
     * Seed clean attendance: all working days clocked in on time, no OT.
     */
    private function seedPerfectAttendance(): void
    {
        foreach ($this->getWorkingDays() as $day) {
            $this->seedTimeEntry($day, '08:00', '17:00');
        }
    }

    /**
     * Returns Carbon dates for all Mon-Fri days in the test period.
     *
     * @return Carbon[]
     */
    private function getWorkingDays(): array
    {
        $days = [];
        $cursor = Carbon::parse(self::PERIOD_START);
        $end    = Carbon::parse(self::PERIOD_END);

        while ($cursor->lte($end)) {
            if ($cursor->isWeekday()) {
                $days[] = $cursor->copy();
            }
            $cursor->addDay();
        }

        return $days;
    }

    /**
     * Create a single HrTimeEntry for $day with the given clock-in/out times.
     */
    private function seedTimeEntry(
        Carbon $day,
        string $clockIn,
        string $clockOut,
        int    $lateMinutes = 0,
        float  $overtimeHours = 0
    ): void {
        $dateStr = $day->format('Y-m-d');
        $in  = Carbon::parse("{$dateStr} {$clockIn}");
        $out = Carbon::parse("{$dateStr} {$clockOut}");

        $diffMinutes = $in->diffInMinutes($out);
        $totalHours  = round(($diffMinutes - 60) / 60, 2); // subtract 1-hour break

        HrTimeEntry::create([
            'tenant_id'        => $this->tenant->id,
            'employee_id'      => $this->employee->id,
            'date'             => $dateStr,
            'clock_in'         => $in,
            'clock_out'        => $out,
            'break_minutes'    => 60,
            'status'           => 'clocked_out',
            'total_hours'      => $totalHours,
            'overtime_hours'   => $overtimeHours,
            // Seeded OT is treated as HR-approved so it flows through the payroll filter.
            'overtime_status'  => $overtimeHours > 0 ? 'approved' : 'none',
            'overtime_type'    => $overtimeHours > 0 ? 'regular' : null,
            'scheduled_start'  => '08:00',
            'scheduled_end'    => '17:00',
            'is_late'          => $lateMinutes > 0,
            'late_minutes'     => $lateMinutes,
            'is_undertime'     => false,
            'undertime_minutes'=> 0,
            'is_rest_day_work' => false,
            'is_holiday_work'  => false,
        ]);
    }

    // ─── Scenario 1: Perfect attendance, cutoff 1 ────────────────────────────

    /**
     * Employee shows up every day on time; no OT; no absences.
     *
     * Expected:
     *   gross              = ₱15,000  (pro-rated semi-monthly)
     *   sss                = ₱900
     *   philhealth         = ₱375     (2.5% × ₱15,000)
     *   pagibig            = ₱200
     *   total_deductions   = ₱1,475
     *   net_pay            = ₱13,525
     */
    public function test_perfect_attendance_semi_monthly_cutoff1(): void
    {
        $this->seedPerfectAttendance();
        $run  = $this->makePayrollRun(cutoffNumber: 1);
        $comp = HrSalaryComponent::active()->ordered()->get();
        $item = $this->service->computeEmployeePayroll($run, $this->employee, $this->config, $comp);

        // Gross = pro-rated basic (no other non-zero earnings)
        $this->assertEqualsWithDelta(15000.00, (float) $item->gross_pay, 0.01, 'Gross pay should equal semi-monthly pro-rated salary');

        // Government deductions
        $deductions = collect($item->deductions_breakdown);

        $sss = $deductions->firstWhere('code', 'SSS');
        $this->assertNotNull($sss, 'SSS must appear in deductions');
        $this->assertEqualsWithDelta(900.00, $sss['amount'], 0.01, 'SSS = ₱900');

        $philhealth = $deductions->firstWhere('code', 'PHILHEALTH');
        $this->assertNotNull($philhealth, 'PhilHealth must appear in deductions');
        $this->assertEqualsWithDelta(375.00, $philhealth['amount'], 0.01, 'PhilHealth = 2.5% × ₱15,000 = ₱375');

        $pagibig = $deductions->firstWhere('code', 'PAGIBIG');
        $this->assertNotNull($pagibig, 'Pag-IBIG must appear in deductions');
        $this->assertEqualsWithDelta(200.00, $pagibig['amount'], 0.01, 'Pag-IBIG = ₱200');

        // Totals
        $this->assertEqualsWithDelta(1475.00, (float) $item->total_deductions, 0.01, 'Total deductions = 900+375+200 = ₱1,475');
        $this->assertEqualsWithDelta(13525.00, (float) $item->net_pay, 0.01, 'Net pay = 15,000 − 1,475 = ₱13,525');

        // Days worked
        $this->assertEquals(10, (int) $item->days_worked, '10 working days in period');
        $this->assertEquals(0, (int) $item->absences);
        $this->assertEquals(0, (int) $item->late_deduction_minutes);
    }

    // ─── Scenario 2: 13th Month Pay frequency — cutoff 1 vs cutoff 2 ─────────

    /**
     * 13th Month apply_frequency = 'monthly':
     *   - Cutoff 1 → NOT in earnings breakdown
     *   - Cutoff 2 → IS in earnings breakdown (even though amount = 0, we verify the gate)
     *
     * Since default_amount = 0 the service skips amount-zero lines; so we confirm the
     * component is gated correctly by checking shouldApplyForRun behavior in context.
     */
    public function test_13th_month_excluded_on_cutoff1(): void
    {
        // Give 13th month a non-zero amount so we'd see it if the gate fails
        HrSalaryComponent::where('code', '13TH_MONTH')
            ->where('tenant_id', $this->tenant->id)
            ->update(['default_amount' => 2500.00]);

        $this->seedPerfectAttendance();
        $run  = $this->makePayrollRun(cutoffNumber: 1);
        $comp = HrSalaryComponent::active()->ordered()->get();
        $item = $this->service->computeEmployeePayroll($run, $this->employee, $this->config, $comp);

        $earnings = collect($item->earnings_breakdown);
        $thirteenth = $earnings->firstWhere('code', '13TH_MONTH');

        $this->assertNull($thirteenth, '13th Month Pay must NOT appear in cutoff 1 earnings');
        // Gross should still be just 15,000 (no extra earning added)
        $this->assertEqualsWithDelta(15000.00, (float) $item->gross_pay, 0.01);
    }

    public function test_13th_month_included_on_cutoff2(): void
    {
        HrSalaryComponent::where('code', '13TH_MONTH')
            ->where('tenant_id', $this->tenant->id)
            ->update(['default_amount' => 2500.00]);

        $this->seedPerfectAttendance();
        $run  = $this->makePayrollRun(cutoffNumber: 2);
        $comp = HrSalaryComponent::active()->ordered()->get();
        $item = $this->service->computeEmployeePayroll($run, $this->employee, $this->config, $comp);

        $earnings = collect($item->earnings_breakdown);
        $thirteenth = $earnings->firstWhere('code', '13TH_MONTH');

        $this->assertNotNull($thirteenth, '13th Month Pay MUST appear in cutoff 2 earnings');
        $this->assertEqualsWithDelta(2500.00, $thirteenth['amount'], 0.01, '13th month amount = ₱2,500');

        // Gross = 15,000 basic + 2,500 13th month = 17,500
        $this->assertEqualsWithDelta(17500.00, (float) $item->gross_pay, 0.01, 'Gross includes 13th month');
    }

    // ─── Scenario 3: Late deduction ──────────────────────────────────────────

    /**
     * Employee is late on 2 days:
     *   Day 1: 30 min late (clock-in 08:30) → 30 > 15 min grace → charged 30 min
     *   Day 2: 45 min late (clock-in 08:45) → 45 > 15 min grace → charged 45 min
     *   Total: 75 late minutes
     *
     * Late deduction uses the PERIOD-basis per-minute rate so docking all scheduled
     * minutes exactly consumes the pro-rated basic (no over/under-deduction).
     *   period_daily_rate  = 15,000 / 10 scheduled days = ₱1,500
     *   period_hourly_rate = 1,500 / 8 = ₱187.50
     *   period_per_minute  = 187.50 / 60 = ₱3.125
     *   deduction = 75 × 3.125 = ₱234.38
     *
     * Net = 13,525 (base) − 234.38 = ₱13,290.62
     */
    public function test_late_deduction_is_computed_correctly(): void
    {
        $workDays = $this->getWorkingDays();

        foreach ($workDays as $index => $day) {
            if ($index === 0) {
                $this->seedTimeEntry($day, '08:30', '17:00', lateMinutes: 30);
            } elseif ($index === 1) {
                $this->seedTimeEntry($day, '08:45', '17:00', lateMinutes: 45);
            } else {
                $this->seedTimeEntry($day, '08:00', '17:00');
            }
        }

        $run  = $this->makePayrollRun(cutoffNumber: 1);
        $comp = HrSalaryComponent::active()->ordered()->get();
        $item = $this->service->computeEmployeePayroll($run, $this->employee, $this->config, $comp);

        // Late minutes total
        $this->assertEquals(75, (int) $item->late_deduction_minutes, 'Total late minutes = 75');

        // Expected per-minute rate (period basis: proRated / scheduledDays / hoursPerDay / 60)
        $proRated          = self::BASIC_SALARY / 2;          // semi-monthly = 15,000
        $scheduledDays     = 10;                              // Mon-Fri × 2 weeks
        $periodDailyRate   = $proRated / $scheduledDays;      // 1,500.00
        $periodHourlyRate  = $periodDailyRate / 8;            // 187.50
        $perMinuteRate     = $periodHourlyRate / 60;          // 3.125
        $expectedDeduction = round(75 * $perMinuteRate, 2);

        $this->assertEqualsWithDelta(
            $expectedDeduction,
            (float) $item->late_deduction_amount,
            0.01,
            "Late deduction should be ₱{$expectedDeduction}"
        );

        // Late deduction appears in breakdown
        $lateLine = collect($item->deductions_breakdown)->firstWhere('code', 'LATE_DED');
        $this->assertNotNull($lateLine, 'LATE_DED must be in deductions breakdown');
        $this->assertEqualsWithDelta($expectedDeduction, $lateLine['amount'], 0.01);

        // Net = 15,000 − 1,475 (govt) − late_deduction
        $expectedNet = round(15000.00 - 1475.00 - $expectedDeduction, 2);
        $this->assertEqualsWithDelta($expectedNet, (float) $item->net_pay, 0.01, "Net pay = ₱{$expectedNet}");
    }

    // ─── Scenario 4: Overtime ─────────────────────────────────────────────────

    /**
     * Employee works 2 hours OT on 2 days (total 4 hours OT).
     * OT rate: 1.25× (regular weekday OT per DOLE)
     *
     * OT pay = 4 × hourly_rate × 1.25
     *        = 4 × 173.21 × 1.25 ≈ ₱866.05
     *
     * Gross = 15,000 + 866.05 = ₱15,866.05
     */
    public function test_overtime_pay_at_125x_rate(): void
    {
        $workDays = $this->getWorkingDays();

        foreach ($workDays as $index => $day) {
            if ($index === 2 || $index === 5) {
                // Clock out 19:00 → 2 hours OT
                $this->seedTimeEntry($day, '08:00', '19:00', overtimeHours: 2.0);
            } else {
                $this->seedTimeEntry($day, '08:00', '17:00');
            }
        }

        $run  = $this->makePayrollRun(cutoffNumber: 1);
        $comp = HrSalaryComponent::active()->ordered()->get();
        $item = $this->service->computeEmployeePayroll($run, $this->employee, $this->config, $comp);

        // Overtime hours
        $this->assertEqualsWithDelta(4.0, (float) $item->overtime_hours, 0.01, 'Total OT = 4 hours');

        // Expected OT pay
        $workingDaysPerMonth = 5 * 4.33;
        $dailyRate           = self::BASIC_SALARY / $workingDaysPerMonth;
        $hourlyRate          = $dailyRate / 8;
        $expectedOtPay       = round(4.0 * $hourlyRate * 1.25, 2);

        $this->assertEqualsWithDelta(
            $expectedOtPay,
            (float) $item->overtime_pay,
            0.01,
            "OT pay = 4h × ₱{$hourlyRate} × 1.25 = ₱{$expectedOtPay}"
        );

        // OT appears in earnings breakdown
        $otLine = collect($item->earnings_breakdown)->firstWhere('code', 'OT_PAY');
        $this->assertNotNull($otLine, 'OT_PAY must be in earnings breakdown');
        $this->assertEqualsWithDelta($expectedOtPay, $otLine['amount'], 0.01);

        // Gross = basic + OT
        $expectedGross = round(15000.00 + $expectedOtPay, 2);
        $this->assertEqualsWithDelta($expectedGross, (float) $item->gross_pay, 0.01);
    }

    // ─── Scenario 5: Absent days ──────────────────────────────────────────────

    /**
     * Employee has 2 absent days (no time entries for those days).
     *
     * Absence uses the PERIOD-basis daily rate so that docking all 10 scheduled days
     * would zero out the pro-rated basic (no over-deduction).
     *   period_daily_rate = 15,000 / 10 = ₱1,500
     *   deduction         = 2 × 1,500 = ₱3,000
     *
     * Net = 15,000 − 1,475 (govt) − 3,000 = ₱10,525
     */
    public function test_absent_days_deducted_at_daily_rate(): void
    {
        $workDays = $this->getWorkingDays(); // 10 days

        // Seed only 8 days — skip index 3 and 7 (absent)
        foreach ($workDays as $index => $day) {
            if ($index === 3 || $index === 7) {
                continue; // no time entry → treated as absent
            }
            $this->seedTimeEntry($day, '08:00', '17:00');
        }

        $run  = $this->makePayrollRun(cutoffNumber: 1);
        $comp = HrSalaryComponent::active()->ordered()->get();
        $item = $this->service->computeEmployeePayroll($run, $this->employee, $this->config, $comp);

        $this->assertEquals(2, (int) $item->absent_days, 'Should record 2 absent days');

        $proRated           = self::BASIC_SALARY / 2;   // 15,000
        $scheduledDays      = 10;
        $periodDailyRate    = $proRated / $scheduledDays; // 1,500
        $expectedAbsenceDed = round(2 * $periodDailyRate, 2);

        $this->assertEqualsWithDelta(
            $expectedAbsenceDed,
            (float) $item->absence_deduction_amount,
            0.01,
            "Absence deduction = 2 × ₱{$periodDailyRate} = ₱{$expectedAbsenceDed}"
        );

        $absLine = collect($item->deductions_breakdown)->firstWhere('code', 'ABS_DED');
        $this->assertNotNull($absLine, 'ABS_DED must appear in deductions breakdown');
        $this->assertEqualsWithDelta($expectedAbsenceDed, $absLine['amount'], 0.01);

        $expectedNet = round(15000.00 - 1475.00 - $expectedAbsenceDed, 2);
        $this->assertEqualsWithDelta($expectedNet, (float) $item->net_pay, 0.01);
    }

    // ─── Scenario 6: Combined — late + OT in same payslip ────────────────────

    /**
     * Real-world mixed scenario:
     *   - Day 0: 30 min late
     *   - Day 3: 2 hours OT
     *   - Day 6: 1 absent
     *   - Remaining 7 days: perfect attendance
     *
     * Expected:
     *   gross  = 15,000 + OT_pay
     *   net    = gross − (SSS+PhilHealth+Pag-IBIG) − late_ded − absence_ded
     */
    public function test_combined_late_overtime_absent(): void
    {
        $workDays = $this->getWorkingDays();

        foreach ($workDays as $index => $day) {
            if ($index === 0) {
                $this->seedTimeEntry($day, '08:30', '17:00', lateMinutes: 30);
            } elseif ($index === 3) {
                $this->seedTimeEntry($day, '08:00', '19:00', overtimeHours: 2.0);
            } elseif ($index === 6) {
                // absent — no entry
            } else {
                $this->seedTimeEntry($day, '08:00', '17:00');
            }
        }

        $run  = $this->makePayrollRun(cutoffNumber: 1);
        $comp = HrSalaryComponent::active()->ordered()->get();
        $item = $this->service->computeEmployeePayroll($run, $this->employee, $this->config, $comp);

        // OT pay uses MONTHLY-basis rate (DOLE convention for premium pay)
        $workingDaysPerMonth = 5 * 4.33;
        $monthlyDailyRate    = self::BASIC_SALARY / $workingDaysPerMonth;
        $monthlyHourlyRate   = $monthlyDailyRate / 8;

        // Late / absence use PERIOD-basis rates (so pro-rated basic is not over-consumed)
        $proRated            = self::BASIC_SALARY / 2;      // 15,000
        $scheduledDays       = 10;
        $periodDailyRate     = $proRated / $scheduledDays;  // 1,500
        $perMinuteRate       = ($periodDailyRate / 8) / 60; // 3.125

        $lateDeduction   = round(30 * $perMinuteRate, 2);
        $otPay           = round(2.0 * $monthlyHourlyRate * 1.25, 2);
        $absenceDeduction= round(1 * $periodDailyRate, 2);
        $govtDeductions  = 900.00 + 375.00 + 200.00; // SSS + PhilHealth + Pag-IBIG

        $expectedGross = round(15000.00 + $otPay, 2);
        $expectedNet   = round($expectedGross - $govtDeductions - $lateDeduction - $absenceDeduction, 2);

        // Core amounts
        $this->assertEqualsWithDelta($otPay,            (float) $item->overtime_pay,           0.01, 'OT pay');
        $this->assertEqualsWithDelta($lateDeduction,    (float) $item->late_deduction_amount,   0.01, 'Late deduction');
        $this->assertEqualsWithDelta($absenceDeduction, (float) $item->absence_deduction_amount,0.01, 'Absence deduction');
        $this->assertEqualsWithDelta($expectedGross,    (float) $item->gross_pay,               0.01, 'Gross pay');
        $this->assertEqualsWithDelta($expectedNet,      (float) $item->net_pay,                 0.01, 'Net pay');

        // Attendance counts
        $this->assertEquals(30, (int) $item->late_deduction_minutes);
        $this->assertEqualsWithDelta(2.0, (float) $item->overtime_hours, 0.01);
        $this->assertEquals(1, (int) $item->absent_days);
        $this->assertEquals(9, (int) $item->days_worked); // 10 − 1 absent
    }
}
