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
 * Payroll engine verification against a tenant that mirrors the production defaults:
 *   - HrPayrollConfig: all default values (grace=15, OT=1.25/1.30/2.00/1.30, min_ot=30, …)
 *   - HrSalaryComponent: the 19 components auto-seeded by TenantObserver, including:
 *       BASIC (every_run, ₱0)  OT_PAY (every_run, ₱0)  HOL_PAY (every_run, ₱0)
 *       NIGHT_DIFF (every_run, ₱0)  TRANSPO/MEAL/RICE/CLOTHING (every_run, ₱0)
 *       13TH_MONTH (yearly, ₱0)
 *       SSS (second_cutoff, ₱0)  PHILHEALTH (every_run, 2.5% of basic)
 *       PAGIBIG (second_cutoff, ₱200)  TAX (second_cutoff, ₱0)
 *       Loans / attendance tracker components (₱0)
 *
 * Every assertion reads the config / components / time entries back from the DB and
 * re-derives the expected value, so if the defaults shift the test picks it up without
 * any constant edits.
 */
class PayrollEngineRealisticTenantTest extends TestCase
{
    use RefreshDatabase;

    private Tenant $tenant;
    private User $owner;
    private HrEmployee $employee;
    private HrWorkSchedule $schedule;
    private HrPayrollConfig $config;
    private PayrollComputationService $service;

    private const PERIOD_START = '2025-01-06'; // Mon
    private const PERIOD_END   = '2025-01-19'; // Sun — 10 working Mon-Fri days
    private const BASIC_SALARY = 30000.00;

    protected function setUp(): void
    {
        parent::setUp();

        Artisan::call('db:seed', ['--class' => 'RolePermissionSeeder']);

        // Tenant — TenantObserver auto-seeds components + config with production defaults
        $this->tenant = Tenant::factory()->create(['is_active' => true]);
        app()->instance('current_tenant', $this->tenant);

        // Mon-Fri 08:00-17:00 with 1-hr break
        $this->schedule = HrWorkSchedule::create([
            'tenant_id' => $this->tenant->id,
            'name' => 'Standard', 'code' => 'STD',
            'is_default' => true, 'is_active' => true,
        ]);
        for ($dow = 0; $dow <= 6; $dow++) {
            $isRest = in_array($dow, [0, 6]);
            HrWorkScheduleDay::create([
                'work_schedule_id' => $this->schedule->id,
                'day_of_week'      => $dow,
                'is_rest_day'      => $isRest,
                'start_time'       => $isRest ? null : '08:00',
                'end_time'         => $isRest ? null : '17:00',
                'break_start'      => $isRest ? null : '12:00',
                'break_end'        => $isRest ? null : '13:00',
                'total_hours'      => $isRest ? null : 8,
            ]);
        }

        $this->config = HrPayrollConfig::getForTenant($this->tenant->id);
        $this->owner  = User::factory()->create(['tenant_id' => $this->tenant->id]);

        $user = User::factory()->create(['tenant_id' => $this->tenant->id]);
        $this->employee = HrEmployee::create([
            'tenant_id'          => $this->tenant->id,
            'user_id'            => $user->id,
            'work_schedule_id'   => $this->schedule->id,
            'employment_type'    => 'full_time',
            'employment_status'  => 'active',
            'date_hired'         => '2024-01-01',
            'basic_salary'       => self::BASIC_SALARY,
            'pay_frequency'      => 'semi_monthly',
        ]);
        $this->employee->load('workSchedule.days');

        $this->service = app(PayrollComputationService::class);
    }

    // ─── Helpers: derive expected values from actual DB state ────────────

    private function activeComponents()
    {
        return HrSalaryComponent::where('tenant_id', $this->tenant->id)
            ->active()->ordered()->get();
    }

    private function expectedProRated(): float
    {
        return match ($this->employee->pay_frequency) {
            'monthly'      => (float) $this->employee->basic_salary,
            'semi_monthly' => (float) $this->employee->basic_salary / 2,
            'weekly'       => ((float) $this->employee->basic_salary * 12) / 52,
            default        => (float) $this->employee->basic_salary,
        };
    }

    private function expectedScheduledDays(): int
    {
        return app(AttendanceComputationService::class)
            ->getScheduledWorkDays($this->employee, self::PERIOD_START, self::PERIOD_END);
    }

    private function expectedHoursPerDay(): float
    {
        $avg = $this->employee->workSchedule->days->where('is_rest_day', false)->avg('total_hours');
        return $avg > 0 ? (float) $avg : 8.0;
    }

    /** Period-basis rates: used by the engine for late/undertime/absence. */
    private function expectedPeriodDailyRate(): float
    {
        return $this->expectedProRated() / $this->expectedScheduledDays();
    }

    private function expectedPerMinuteRate(): float
    {
        return ($this->expectedPeriodDailyRate() / $this->expectedHoursPerDay()) / 60;
    }

    /** Monthly-basis hourly rate: used by the engine for OT / holiday premium (DOLE). */
    private function expectedMonthlyHourlyRate(): float
    {
        $workingDaysPerWeek  = $this->schedule->getWorkingDaysPerWeek();
        $workingDaysPerMonth = $workingDaysPerWeek > 0 ? $workingDaysPerWeek * 4.33 : 22;
        $monthlyDailyRate    = self::BASIC_SALARY / $workingDaysPerMonth;
        return $monthlyDailyRate / $this->expectedHoursPerDay();
    }

    /** Sum amounts that `shouldApplyForRun` + `computeAmount` produce for the given run context. */
    private function expectedComponentTotals(int $cutoffNumber, string $payFrequency, string $periodEnd): array
    {
        $earnings = 0;
        $deductions = 0;
        foreach ($this->activeComponents() as $c) {
            if (!$c->shouldApplyForRun($cutoffNumber, $payFrequency, $periodEnd)) continue;
            $amount = $c->computeAmount($this->expectedProRated());
            if ($amount <= 0) continue;
            if ($c->isEarning())   $earnings   += $amount;
            if ($c->isDeduction()) $deductions += $amount;
        }
        return ['earnings' => round($earnings, 2), 'deductions' => round($deductions, 2)];
    }

    private function makeRun(int $cutoff): HrPayrollRun
    {
        return HrPayrollRun::create([
            'tenant_id'     => $this->tenant->id,
            'period_start'  => self::PERIOD_START,
            'period_end'    => self::PERIOD_END,
            'pay_date'      => '2025-01-20',
            'pay_frequency' => 'semi_monthly',
            'cutoff_number' => $cutoff,
            'status'        => 'draft',
            'created_by'    => $this->owner->id,
        ]);
    }

    /** @return Carbon[] */
    private function workingDays(): array
    {
        $days = [];
        for ($c = Carbon::parse(self::PERIOD_START); $c->lte(Carbon::parse(self::PERIOD_END)); $c->addDay()) {
            if ($c->isWeekday()) $days[] = $c->copy();
        }
        return $days;
    }

    private function seedEntry(Carbon $day, string $in, string $out, int $late = 0, float $ot = 0): void
    {
        $inTs  = Carbon::parse($day->format('Y-m-d') . " $in");
        $outTs = Carbon::parse($day->format('Y-m-d') . " $out");
        HrTimeEntry::create([
            'tenant_id'        => $this->tenant->id,
            'employee_id'      => $this->employee->id,
            'date'             => $day->format('Y-m-d'),
            'clock_in'         => $inTs,
            'clock_out'        => $outTs,
            'break_minutes'    => 60,
            'status'           => 'clocked_out',
            'total_hours'      => round(($inTs->diffInMinutes($outTs) - 60) / 60, 2),
            'overtime_hours'   => $ot,
            'overtime_status'  => $ot > 0 ? 'approved' : 'none',
            'overtime_type'    => $ot > 0 ? 'regular' : null,
            'scheduled_start'  => '08:00',
            'scheduled_end'    => '17:00',
            'is_late'          => $late > 0,
            'late_minutes'     => $late,
            'is_undertime'     => false,
            'undertime_minutes'=> 0,
            'is_rest_day_work' => false,
            'is_holiday_work'  => false,
        ]);
    }

    // ─── Tests ───────────────────────────────────────────────────────────

    /**
     * Cutoff 1, perfect attendance:
     *   - BASIC, OT_PAY, HOL_PAY, NIGHT_DIFF, TRANSPO/MEAL/RICE/CLOTHING all ₱0 → skipped
     *   - 13TH_MONTH yearly, periodEnd in January → not applied
     *   - SSS + PAGIBIG are second_cutoff → not applied on cutoff 1
     *   - PHILHEALTH 2.5% × proRated = the ONLY deduction
     *   - Gross = proRated, Net = proRated − PhilHealth
     */
    public function test_default_tenant_cutoff1_only_philhealth_applies(): void
    {
        foreach ($this->workingDays() as $d) {
            $this->seedEntry($d, '08:00', '17:00');
        }

        $run  = $this->makeRun(1);
        $item = $this->service->computeEmployeePayroll($run, $this->employee, $this->config, $this->activeComponents());

        $expected = $this->expectedComponentTotals(1, 'semi_monthly', self::PERIOD_END);
        $proRated = $this->expectedProRated();

        // Exactly PhilHealth should apply (0.025 × 15,000 = 375)
        $philhealth = HrSalaryComponent::where('tenant_id', $this->tenant->id)->where('code', 'PHILHEALTH')->first();
        $expectedPhilhealth = round($philhealth->computeAmount($proRated), 2);

        $this->assertEqualsWithDelta($expectedPhilhealth, $expected['deductions'], 0.01,
            'Only PhilHealth should contribute to component deductions on cutoff 1');

        $this->assertEqualsWithDelta($proRated, (float) $item->gross_pay, 0.01, 'Gross = pro-rated basic');
        $this->assertEqualsWithDelta($proRated - $expected['deductions'], (float) $item->net_pay, 0.01, 'Net = gross − deductions');

        // SSS/PAGIBIG must NOT appear in breakdown (they're second_cutoff)
        $codes = collect($item->deductions_breakdown)->pluck('code')->all();
        $this->assertNotContains('SSS', $codes);
        $this->assertNotContains('PAGIBIG', $codes);
        $this->assertContains('PHILHEALTH', $codes);
    }

    /**
     * Cutoff 2, perfect attendance:
     *   - PHILHEALTH applies (every_run)
     *   - SSS applies (second_cutoff) — default ₱0, so won't show in breakdown
     *   - PAGIBIG applies (second_cutoff) — default ₱200, WILL show
     *   - 13TH_MONTH yearly + January → not applied
     */
    public function test_default_tenant_cutoff2_adds_pagibig_and_sss(): void
    {
        foreach ($this->workingDays() as $d) {
            $this->seedEntry($d, '08:00', '17:00');
        }

        $run  = $this->makeRun(2);
        $item = $this->service->computeEmployeePayroll($run, $this->employee, $this->config, $this->activeComponents());

        $expected = $this->expectedComponentTotals(2, 'semi_monthly', self::PERIOD_END);
        $this->assertEqualsWithDelta($expected['deductions'], (float) $item->total_deductions, 0.01,
            'Total deductions equal the sum of components applicable on cutoff 2');

        $codes = collect($item->deductions_breakdown)->pluck('code')->all();
        $this->assertContains('PHILHEALTH', $codes, 'PhilHealth applies every_run');
        $this->assertContains('PAGIBIG', $codes, 'Pag-IBIG ₱200 applies on 2nd cutoff');
        // SSS default is ₱0 so it's filtered out even though shouldApplyForRun=true
        $this->assertNotContains('SSS', $codes, 'SSS at ₱0 is skipped (amount <= 0)');
    }

    /**
     * Late deduction uses config.late_deduction_type = "per_minute_salary"
     * on the PERIOD-basis per-minute rate. Every input is read from DB / derived.
     */
    public function test_late_deduction_matches_period_per_minute_rate(): void
    {
        $days = $this->workingDays();
        $this->seedEntry($days[0], '08:30', '17:00', late: 30); // 30 min
        $this->seedEntry($days[1], '08:45', '17:00', late: 45); // 45 min
        for ($i = 2; $i < count($days); $i++) {
            $this->seedEntry($days[$i], '08:00', '17:00');
        }

        $run  = $this->makeRun(1);
        $item = $this->service->computeEmployeePayroll($run, $this->employee, $this->config, $this->activeComponents());

        // Grace period is 15 → 30 and 45 both exceed it, both charged in full.
        $grace = (int) $this->config->grace_period_minutes;
        $chargeable = array_sum(array_map(
            fn ($m) => $m > $grace ? $m : 0,
            [30, 45]
        ));
        $this->assertEquals($chargeable, (int) $item->late_deduction_minutes);

        $expected = round($chargeable * $this->expectedPerMinuteRate(), 2);
        $this->assertEqualsWithDelta($expected, (float) $item->late_deduction_amount, 0.01,
            "Late deduction = {$chargeable}min × periodPerMinuteRate");
    }

    /**
     * Absent days × period daily rate (proRated / scheduledDays).
     */
    public function test_absence_deduction_matches_period_daily_rate(): void
    {
        $days = $this->workingDays();
        foreach ($days as $i => $d) {
            if ($i === 3 || $i === 7) continue;  // absent
            $this->seedEntry($d, '08:00', '17:00');
        }

        $run  = $this->makeRun(1);
        $item = $this->service->computeEmployeePayroll($run, $this->employee, $this->config, $this->activeComponents());

        $this->assertEquals(2, (int) $item->absent_days);
        $expected = round(2 * $this->expectedPeriodDailyRate(), 2);
        $this->assertEqualsWithDelta($expected, (float) $item->absence_deduction_amount, 0.01);
    }

    /**
     * OT pay uses MONTHLY hourly rate × config.ot_regular_multiplier (= 1.25).
     * Below config.minimum_ot_minutes (30) the OT is dropped.
     */
    public function test_overtime_pay_uses_config_multiplier_and_min_threshold(): void
    {
        $days = $this->workingDays();
        $this->seedEntry($days[0], '08:00', '19:00', ot: 2.0);   // 120 min ≥ 30 → counted
        $this->seedEntry($days[1], '08:00', '17:20', ot: 20/60); // 20 min < 30 → dropped
        for ($i = 2; $i < count($days); $i++) {
            $this->seedEntry($days[$i], '08:00', '17:00');
        }

        $run  = $this->makeRun(1);
        $item = $this->service->computeEmployeePayroll($run, $this->employee, $this->config, $this->activeComponents());

        // Only the 2-hour OT survives the minimum_ot_minutes filter.
        $this->assertEqualsWithDelta(2.0, (float) $item->overtime_hours, 0.01);

        $expected = round(2.0 * $this->expectedMonthlyHourlyRate() * (float) $this->config->ot_regular_multiplier, 2);
        $this->assertEqualsWithDelta($expected, (float) $item->overtime_pay, 0.01,
            'OT pay = 2h × monthlyHourlyRate × config.ot_regular_multiplier');
    }

    /**
     * Combined scenario — every number is derived from actual config / components / attendance.
     */
    public function test_combined_scenario_uses_actual_config_and_components(): void
    {
        $days = $this->workingDays();
        $this->seedEntry($days[0], '08:30', '17:00', late: 30);      // late
        $this->seedEntry($days[3], '08:00', '19:00', ot: 2.0);        // OT
        // $days[6] — absent, skipped
        foreach ($days as $i => $d) {
            if (in_array($i, [0, 3, 6], true)) continue;
            $this->seedEntry($d, '08:00', '17:00');
        }

        $run  = $this->makeRun(1);
        $item = $this->service->computeEmployeePayroll($run, $this->employee, $this->config, $this->activeComponents());

        // Derived expectations
        $components       = $this->expectedComponentTotals(1, 'semi_monthly', self::PERIOD_END);
        $grace            = (int) $this->config->grace_period_minutes;
        $lateMinutes      = 30 > $grace ? 30 : 0;
        $lateDed          = round($lateMinutes * $this->expectedPerMinuteRate(), 2);
        $absenceDed       = round(1 * $this->expectedPeriodDailyRate(), 2);
        $otPay            = round(2.0 * $this->expectedMonthlyHourlyRate() * (float) $this->config->ot_regular_multiplier, 2);
        $expectedGross    = round($this->expectedProRated() + $components['earnings'] + $otPay, 2);
        $expectedNet      = round($expectedGross - $components['deductions'] - $lateDed - $absenceDed, 2);

        $this->assertEqualsWithDelta($otPay,      (float) $item->overtime_pay,             0.01, 'OT pay');
        $this->assertEqualsWithDelta($lateDed,    (float) $item->late_deduction_amount,    0.01, 'Late deduction');
        $this->assertEqualsWithDelta($absenceDed, (float) $item->absence_deduction_amount, 0.01, 'Absence deduction');
        $this->assertEqualsWithDelta($expectedGross, (float) $item->gross_pay, 0.01, 'Gross pay');
        $this->assertEqualsWithDelta($expectedNet,   (float) $item->net_pay,   0.01, 'Net pay');

        $this->assertEquals($lateMinutes, (int) $item->late_deduction_minutes);
        $this->assertEquals(1, (int) $item->absent_days);
        $this->assertEquals(9, (int) $item->days_worked);
    }

    /**
     * 13th Month is seeded as yearly — in a January run it must never appear.
     */
    public function test_13th_month_excluded_outside_december(): void
    {
        HrSalaryComponent::where('tenant_id', $this->tenant->id)
            ->where('code', '13TH_MONTH')
            ->update(['default_amount' => 2500]);

        foreach ($this->workingDays() as $d) $this->seedEntry($d, '08:00', '17:00');

        foreach ([1, 2] as $cutoff) {
            $run  = $this->makeRun($cutoff);
            $item = $this->service->computeEmployeePayroll($run, $this->employee, $this->config, $this->activeComponents());
            $codes = collect($item->earnings_breakdown)->pluck('code')->all();
            $this->assertNotContains('13TH_MONTH', $codes,
                "13th Month (yearly) must not appear on cutoff {$cutoff} in January");
        }
    }
}
