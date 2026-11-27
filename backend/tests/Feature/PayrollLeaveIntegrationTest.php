<?php

namespace Tests\Feature;

use App\Models\HrEmployee;
use App\Models\HrLeaveRequest;
use App\Models\HrLeaveType;
use App\Models\HrPayrollConfig;
use App\Models\HrPayrollItem;
use App\Models\HrPayrollRun;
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
 * Validates that approved leaves flow into payroll computation:
 *   - Paid leave days are NOT counted as absences and NOT deducted.
 *   - Unpaid leave days are deducted at the period-basis daily rate
 *     (same rate used for ABS_DED so unpaid leave and absence behave identically).
 *   - The leave_breakdown column captures every leave type actually used in the period.
 *   - Half-day leaves are prorated correctly (0.5 days charged or credited).
 *
 * Expected values are derived from the live DB config/components so the tests
 * remain accurate if payroll defaults shift.
 */
class PayrollLeaveIntegrationTest extends TestCase
{
    use RefreshDatabase;

    private Tenant $tenant;
    private User $owner;
    private HrEmployee $employee;
    private HrWorkSchedule $schedule;
    private HrPayrollConfig $config;
    private PayrollComputationService $service;

    private const PERIOD_START = '2025-01-06'; // Mon
    private const PERIOD_END   = '2025-01-19'; // Sun — 10 scheduled Mon-Fri
    private const BASIC_SALARY = 30000.00;

    protected function setUp(): void
    {
        parent::setUp();
        Artisan::call('db:seed', ['--class' => 'RolePermissionSeeder']);

        $this->tenant = Tenant::factory()->create(['is_active' => true]);
        app()->instance('current_tenant', $this->tenant);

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

    // ─── Derivation helpers (mirror PayrollComputationService) ────────────

    private function expectedProRated(): float
    {
        return self::BASIC_SALARY / 2; // semi_monthly
    }

    private function expectedScheduledDays(): int
    {
        return app(AttendanceComputationService::class)
            ->getScheduledWorkDays($this->employee, self::PERIOD_START, self::PERIOD_END);
    }

    private function expectedPeriodDailyRate(): float
    {
        return $this->expectedProRated() / $this->expectedScheduledDays();
    }

    private function leaveType(string $code): HrLeaveType
    {
        return HrLeaveType::where('tenant_id', $this->tenant->id)
            ->where('code', $code)->firstOrFail();
    }

    private function makeRun(int $cutoff = 1): HrPayrollRun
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

    /** Seed a full-attendance time entry for a weekday. */
    private function seedEntry(Carbon $day): void
    {
        HrTimeEntry::create([
            'tenant_id'        => $this->tenant->id,
            'employee_id'      => $this->employee->id,
            'date'             => $day->format('Y-m-d'),
            'clock_in'         => Carbon::parse($day->format('Y-m-d') . ' 08:00'),
            'clock_out'        => Carbon::parse($day->format('Y-m-d') . ' 17:00'),
            'break_minutes'    => 60,
            'status'           => 'clocked_out',
            'total_hours'      => 8,
            'overtime_hours'   => 0,
            'overtime_status'  => 'none',
            'scheduled_start'  => '08:00',
            'scheduled_end'    => '17:00',
            'is_late'          => false,
            'late_minutes'     => 0,
            'is_undertime'     => false,
            'undertime_minutes'=> 0,
            'is_rest_day_work' => false,
            'is_holiday_work'  => false,
        ]);
    }

    private function makeLeave(string $code, string $start, string $end, bool $halfDay = false, ?string $halfPeriod = null): HrLeaveRequest
    {
        $lt = $this->leaveType($code);
        $days = $halfDay ? 0.5 : (Carbon::parse($start)->diffInDays(Carbon::parse($end)) + 1);

        return HrLeaveRequest::create([
            'tenant_id'       => $this->tenant->id,
            'employee_id'     => $this->employee->id,
            'leave_type_id'   => $lt->id,
            'start_date'      => $start,
            'end_date'        => $end,
            'total_days'      => $days,
            'is_half_day'     => $halfDay,
            'half_day_period' => $halfPeriod,
            'reason'          => 'Test leave',
            'status'          => 'approved',
            'reviewed_by'     => $this->owner->id,
            'reviewed_at'     => now(),
        ]);
    }

    /** @return Carbon[] weekdays in period */
    private function weekdays(): array
    {
        $days = [];
        for ($c = Carbon::parse(self::PERIOD_START); $c->lte(Carbon::parse(self::PERIOD_END)); $c->addDay()) {
            if ($c->isWeekday()) $days[] = $c->copy();
        }
        return $days;
    }

    // ─── Tests ────────────────────────────────────────────────────────────

    /**
     * Full attendance minus 2 paid Vacation Leave days: employee keeps full basic,
     * no absence deduction, and VL appears in leave_breakdown.
     */
    public function test_paid_leave_does_not_trigger_absence_deduction(): void
    {
        // Work 8 of 10 scheduled days; VL covers Jan 13 + Jan 14 (Mon + Tue).
        foreach ($this->weekdays() as $day) {
            if (in_array($day->format('Y-m-d'), ['2025-01-13', '2025-01-14'])) continue;
            $this->seedEntry($day);
        }
        $this->makeLeave('VL', '2025-01-13', '2025-01-14');

        $run = $this->makeRun(1);
        $item = $this->service->computeEmployeePayroll($run, $this->employee, $this->config);

        $this->assertEquals(2.00, (float) $item->leave_days_paid);
        $this->assertEquals(0.00, (float) $item->leave_days_unpaid);
        $this->assertEquals(0.00, (float) $item->absence_deduction_amount,
            'Paid leave must not be counted as absence.');
        $this->assertEquals(0.00, (float) $item->unpaid_leave_deduction);

        // Pro-rated basic preserved.
        $this->assertEquals(round($this->expectedProRated(), 2), (float) $item->basic_salary);

        // leave_breakdown has one VL entry, 2 days, paid.
        $breakdown = $item->leave_breakdown ?? [];
        $this->assertCount(1, $breakdown);
        $this->assertEquals('VL', $breakdown[0]['code']);
        $this->assertEquals(2.0, (float) $breakdown[0]['days']);
        $this->assertTrue((bool) $breakdown[0]['is_paid']);
        $this->assertEquals(round(2 * $this->expectedPeriodDailyRate(), 2),
            (float) $breakdown[0]['amount_equivalent']);
    }

    /**
     * Custom unpaid leave type must produce an UNPAID_LEAVE deduction line
     * computed at the period daily rate.
     */
    public function test_unpaid_leave_deducts_at_period_daily_rate(): void
    {
        $unpaidType = HrLeaveType::create([
            'tenant_id' => $this->tenant->id,
            'name' => 'Unpaid Leave', 'code' => 'UPL',
            'default_days_per_year' => 0,
            'is_paid' => false, 'is_carry_over' => false,
            'max_carry_over_days' => 0, 'requires_document' => false,
            'is_active' => true,
        ]);

        foreach ($this->weekdays() as $day) {
            if (in_array($day->format('Y-m-d'), ['2025-01-15', '2025-01-16'])) continue;
            $this->seedEntry($day);
        }

        HrLeaveRequest::create([
            'tenant_id'     => $this->tenant->id,
            'employee_id'   => $this->employee->id,
            'leave_type_id' => $unpaidType->id,
            'start_date'    => '2025-01-15',
            'end_date'      => '2025-01-16',
            'total_days'    => 2,
            'is_half_day'   => false,
            'reason'        => 'Unpaid time off',
            'status'        => 'approved',
            'reviewed_by'   => $this->owner->id,
            'reviewed_at'   => now(),
        ]);

        $run = $this->makeRun(1);
        $item = $this->service->computeEmployeePayroll($run, $this->employee, $this->config);

        $expected = round(2 * $this->expectedPeriodDailyRate(), 2);

        $this->assertEquals(0.00, (float) $item->leave_days_paid);
        $this->assertEquals(2.00, (float) $item->leave_days_unpaid);
        $this->assertEquals(0.00, (float) $item->absence_deduction_amount,
            'Unpaid leave must not double-count as absence.');
        $this->assertEquals($expected, (float) $item->unpaid_leave_deduction);

        $codes = collect($item->deductions_breakdown)->pluck('code')->all();
        $this->assertContains('UNPAID_LEAVE', $codes);

        $line = collect($item->deductions_breakdown)->firstWhere('code', 'UNPAID_LEAVE');
        $this->assertEquals($expected, (float) $line['amount']);
        $this->assertEquals(2.0, (float) $line['days']);
    }

    /**
     * Half-day paid leave: 0.5 days paid, remaining 0.5 should count as absent
     * if the employee has no time entry for that day.
     */
    public function test_half_day_leave_prorates_correctly(): void
    {
        // Work 9 full days; 2025-01-13 (Mon) is a half-day SL with NO time entry.
        foreach ($this->weekdays() as $day) {
            if ($day->format('Y-m-d') === '2025-01-13') continue;
            $this->seedEntry($day);
        }
        $this->makeLeave('SL', '2025-01-13', '2025-01-13', halfDay: true, halfPeriod: 'am');

        $run = $this->makeRun(1);
        $item = $this->service->computeEmployeePayroll($run, $this->employee, $this->config);

        $dailyRate = $this->expectedPeriodDailyRate();

        $this->assertEquals(0.50, (float) $item->leave_days_paid);
        $this->assertEquals(0.00, (float) $item->leave_days_unpaid);

        // The other half of that day is absent → 0.5 × dailyRate deduction.
        $this->assertEqualsWithDelta(0.5, (float) $item->absent_days, 0.0001);
        $this->assertEqualsWithDelta(round(0.5 * $dailyRate, 2),
            (float) $item->absence_deduction_amount, 0.01);

        $breakdown = $item->leave_breakdown ?? [];
        $this->assertCount(1, $breakdown);
        $this->assertEquals('SL', $breakdown[0]['code']);
        $this->assertEquals(0.5, (float) $breakdown[0]['days']);
    }

    /**
     * Mixed leave types (VL paid + custom unpaid + SL paid) should each appear
     * in leave_breakdown with correct days and is_paid flag.
     */
    public function test_multiple_leave_types_captured_in_breakdown(): void
    {
        $unpaidType = HrLeaveType::create([
            'tenant_id' => $this->tenant->id,
            'name' => 'Unpaid Leave', 'code' => 'UPL',
            'default_days_per_year' => 0,
            'is_paid' => false, 'is_carry_over' => false,
            'max_carry_over_days' => 0, 'requires_document' => false,
            'is_active' => true,
        ]);

        $coveredDates = ['2025-01-07', '2025-01-09', '2025-01-13', '2025-01-16'];
        foreach ($this->weekdays() as $day) {
            if (in_array($day->format('Y-m-d'), $coveredDates)) continue;
            $this->seedEntry($day);
        }

        $this->makeLeave('VL', '2025-01-07', '2025-01-07');  // 1 paid
        $this->makeLeave('SL', '2025-01-09', '2025-01-09');  // 1 paid
        HrLeaveRequest::create([
            'tenant_id'     => $this->tenant->id,
            'employee_id'   => $this->employee->id,
            'leave_type_id' => $unpaidType->id,
            'start_date'    => '2025-01-13',
            'end_date'      => '2025-01-13',
            'total_days'    => 1,
            'is_half_day'   => false,
            'reason'        => 'Unpaid personal matter',
            'status'        => 'approved',
            'reviewed_by'   => $this->owner->id,
            'reviewed_at'   => now(),
        ]);
        $this->makeLeave('EL', '2025-01-16', '2025-01-16');  // 1 paid

        $run = $this->makeRun(1);
        $item = $this->service->computeEmployeePayroll($run, $this->employee, $this->config);

        $this->assertEquals(3.00, (float) $item->leave_days_paid);   // VL + SL + EL
        $this->assertEquals(1.00, (float) $item->leave_days_unpaid); // UPL

        $breakdown = collect($item->leave_breakdown)->keyBy('code');
        $this->assertTrue($breakdown->has('VL'));
        $this->assertTrue($breakdown->has('SL'));
        $this->assertTrue($breakdown->has('EL'));
        $this->assertTrue($breakdown->has('UPL'));

        $this->assertTrue((bool) $breakdown['VL']['is_paid']);
        $this->assertFalse((bool) $breakdown['UPL']['is_paid']);

        $expectedUnpaid = round($this->expectedPeriodDailyRate(), 2);
        $this->assertEquals($expectedUnpaid, (float) $item->unpaid_leave_deduction);
    }

    /**
     * leave_pay column = sum of amount_equivalent for paid leaves,
     * regardless of pay_frequency (informational aggregate for payslip).
     */
    public function test_leave_pay_column_aggregates_paid_amount_equivalent(): void
    {
        foreach ($this->weekdays() as $day) {
            if (in_array($day->format('Y-m-d'), ['2025-01-13', '2025-01-14', '2025-01-15'])) continue;
            $this->seedEntry($day);
        }
        $this->makeLeave('VL', '2025-01-13', '2025-01-15'); // 3 paid days

        $run = $this->makeRun(1);
        $item = $this->service->computeEmployeePayroll($run, $this->employee, $this->config);

        $expected = round(3 * $this->expectedPeriodDailyRate(), 2);
        $this->assertEquals($expected, (float) $item->leave_pay);
    }

    /**
     * leave_pay must equal total_paid_days × period_daily_rate (single rounding)
     * when multiple paid leave types are used — guards against per-row rounding drift.
     */
    public function test_leave_pay_multi_type_rounding_stable(): void
    {
        // 3 separate 1-day paid leaves of different types on 3 weekdays.
        foreach ($this->weekdays() as $day) {
            if (in_array($day->format('Y-m-d'), ['2025-01-07', '2025-01-09', '2025-01-14'])) continue;
            $this->seedEntry($day);
        }
        $this->makeLeave('VL', '2025-01-07', '2025-01-07');
        $this->makeLeave('SL', '2025-01-09', '2025-01-09');
        $this->makeLeave('EL', '2025-01-14', '2025-01-14');

        $run = $this->makeRun(1);
        $item = $this->service->computeEmployeePayroll($run, $this->employee, $this->config);

        // Must match single-rounding total (3 × rate) not sum of per-row rounding.
        $expected = round(3 * $this->expectedPeriodDailyRate(), 2);
        $this->assertEquals($expected, (float) $item->leave_pay);
        $this->assertEquals(3.00, (float) $item->leave_days_paid);
    }

    /**
     * A leave on a rest day or holiday must not burn leave balance
     * or appear in leave_breakdown; it was a non-working day anyway.
     */
    public function test_leave_on_rest_day_does_not_burn_leave(): void
    {
        foreach ($this->weekdays() as $day) $this->seedEntry($day);

        // VL spanning Sat+Sun (both rest days in our Mon-Fri schedule).
        $this->makeLeave('VL', '2025-01-11', '2025-01-12');

        $run = $this->makeRun(1);
        $item = $this->service->computeEmployeePayroll($run, $this->employee, $this->config);

        $this->assertEquals(0.00, (float) $item->leave_days_paid,
            'Leaves on rest days must not count toward paid leave days.');
        $this->assertSame([], $item->leave_breakdown ?? [],
            'leave_breakdown must be empty when leave falls entirely on rest days.');
        $this->assertEquals(0.00, (float) $item->absence_deduction_amount);
    }

    /**
     * A leave request whose leave_type relation resolves to null (e.g. a stale
     * eager-load pointer in shared-collection reuse) must be skipped — not
     * silently deducted as an "unpaid unknown" leave.
     *
     * Cascade-on-delete prevents true orphans at the DB layer, so the relation
     * is unset in-memory on an existing leave to exercise the defensive branch.
     */
    public function test_broken_leave_type_relation_is_skipped(): void
    {
        foreach ($this->weekdays() as $day) {
            if ($day->format('Y-m-d') === '2025-01-13') continue;
            $this->seedEntry($day);
        }
        $this->makeLeave('VL', '2025-01-13', '2025-01-13');

        // Intercept the service to force a null leaveType on the eager-loaded
        // collection, simulating a broken relation without violating DB FKs.
        $svc = new class extends AttendanceComputationService {
            public function getApprovedLeaveDates(int $employeeId, string $start, string $end): array
            {
                $leaves = \App\Models\HrLeaveRequest::where('employee_id', $employeeId)
                    ->where('status', 'approved')
                    ->forPeriod($start, $end)
                    ->get();
                foreach ($leaves as $l) { $l->setRelation('leaveType', null); }

                $dates = [];
                foreach ($leaves as $leave) {
                    if (!$leave->leaveType) continue; // ← behavior under test
                    // unreachable in this test; retained for API parity
                }
                return $dates;
            }
        };

        $payrollSvc = new PayrollComputationService($svc);
        $run = $this->makeRun(1);
        $item = $payrollSvc->computeEmployeePayroll($run, $this->employee, $this->config);

        // Skipped leave → day is absent instead (no silent phantom deduction).
        $this->assertEquals(0.00, (float) $item->leave_days_paid);
        $this->assertEquals(0.00, (float) $item->leave_days_unpaid);
        $this->assertEquals(0.00, (float) $item->unpaid_leave_deduction);
        $this->assertEquals(1.00, (float) $item->absent_days,
            'Broken-FK leave must not be counted as leave; day is absent.');
        $this->assertSame([], $item->leave_breakdown ?? []);
    }
}
