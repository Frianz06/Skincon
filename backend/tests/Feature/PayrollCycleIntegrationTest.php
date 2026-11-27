<?php

namespace Tests\Feature;

use App\Models\Clinic;
use App\Models\HrEmployee;
use App\Models\HrPayrollConfig;
use App\Models\HrPayrollItem;
use App\Models\HrPayrollRun;
use App\Models\HrTimeEntry;
use App\Models\HrWorkSchedule;
use App\Models\HrWorkScheduleDay;
use App\Models\Tenant;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Carbon;
use Illuminate\Support\Facades\Artisan;
use Tests\TestCase;

class PayrollCycleIntegrationTest extends TestCase
{
    use RefreshDatabase;

    /**
     * Test the full payroll cycle from schedule creation through payroll computation.
     *
     * Steps:
     * 1. Create tenant, clinic, owner user with 'owner' role
     * 2. Create a work schedule (Mon-Fri 08:00-17:00, Sat-Sun rest days)
     * 3. Create payroll config for the tenant
     * 4. Create an employee linked to a user, assign the schedule
     * 5. Create time entries for a 2-week period (some on time, some late, some with OT)
     * 6. Create a payroll run for the period
     * 7. Call POST /api/hr/payroll/{id}/compute as the owner
     * 8. Assert payroll items are created
     * 9. Assert the computation includes late deductions, OT pay
     * 10. Assert the payroll run totals are correct
     */
    public function test_full_payroll_cycle(): void
    {
        // ─── Step 0: Seed roles and permissions ──────────────────
        Artisan::call('db:seed', ['--class' => 'RolePermissionSeeder']);

        // ─── Step 1: Create tenant, clinic, owner ────────────────
        $tenant = Tenant::factory()->create();
        $clinic = Clinic::factory()->create(['tenant_id' => $tenant->id]);

        $owner = User::factory()->create([
            'tenant_id' => $tenant->id,
            'user_type' => 'owner',
        ]);
        $owner->assignRole('owner');

        // Bind tenant context so BelongsToTenant global scopes work
        app()->instance('current_tenant', $tenant);

        // ─── Step 2: Create work schedule (Mon-Fri 08:00-17:00) ──
        $schedule = HrWorkSchedule::create([
            'tenant_id' => $tenant->id,
            'name' => 'Standard Full Day',
            'code' => 'STD',
            'description' => 'Mon-Fri 8AM-5PM',
            'is_default' => true,
            'is_active' => true,
        ]);

        for ($dow = 0; $dow <= 6; $dow++) {
            $isRestDay = in_array($dow, [0, 6]); // Sun=0, Sat=6
            HrWorkScheduleDay::create([
                'work_schedule_id' => $schedule->id,
                'day_of_week' => $dow,
                'is_rest_day' => $isRestDay,
                'start_time' => $isRestDay ? null : '08:00',
                'end_time' => $isRestDay ? null : '17:00',
                'break_start' => $isRestDay ? null : '12:00',
                'break_end' => $isRestDay ? null : '13:00',
                'total_hours' => $isRestDay ? null : 8,
            ]);
        }

        // Reload schedule with days
        $schedule->load('days');

        // ─── Step 3: Create payroll config ───────────────────────
        $config = HrPayrollConfig::getForTenant($tenant->id);
        $config->update([
            'grace_period_minutes' => 15,
            'late_deduction_type' => 'per_minute_salary',
            'undertime_deduction_type' => 'per_minute_salary',
            'ot_regular_multiplier' => 1.25,
            'minimum_ot_minutes' => 30,
        ]);

        // ─── Step 4: Create employee user and HR employee record ─
        $employeeUser = User::factory()->create([
            'tenant_id' => $tenant->id,
            'user_type' => 'staff',
            'name' => 'Jane Staff',
        ]);
        $employeeUser->assignRole('staff');

        $employee = HrEmployee::create([
            'tenant_id' => $tenant->id,
            'user_id' => $employeeUser->id,
            'work_schedule_id' => $schedule->id,
            'employment_type' => 'full_time',
            'employment_status' => 'active',
            'date_hired' => '2025-01-01',
            'basic_salary' => 30000.00, // Monthly salary
            'pay_frequency' => 'semi_monthly',
        ]);

        // ─── Step 5: Create time entries for 2-week period ───────
        // Period: Monday Jan 6 to Friday Jan 17, 2025 (10 working days)
        $periodStart = '2025-01-06';
        $periodEnd = '2025-01-19'; // Includes weekends but only weekdays have entries

        // Calculate rates for assertion
        // Working days per month: 5 days/week * 4.33 = 21.65
        // Pro-rated salary (semi-monthly): 30000 / 2 = 15000
        // Daily rate: 30000 / 21.65 = ~1385.68
        // Hourly rate: 1385.68 / 8 = ~173.21
        // Per minute rate: 173.21 / 60 = ~2.887

        $workDays = [];
        $cursor = Carbon::parse($periodStart);
        $end = Carbon::parse($periodEnd);

        while ($cursor->lte($end)) {
            $dow = $cursor->dayOfWeek;
            if ($dow >= 1 && $dow <= 5) { // Mon-Fri
                $workDays[] = $cursor->copy();
            }
            $cursor->addDay();
        }

        $totalLateMinutes = 0;
        $totalOvertimeHours = 0;

        foreach ($workDays as $index => $day) {
            $dateStr = $day->format('Y-m-d');

            // Vary the clock-in times:
            // Day 0, 1: on time (08:00)
            // Day 2: late by 30 min (08:30, past 15 min grace)
            // Day 3: late by 45 min (08:45)
            // Day 4-9: on time
            $clockIn = Carbon::parse($dateStr . ' 08:00:00');
            $clockOut = Carbon::parse($dateStr . ' 17:00:00');
            $isLate = false;
            $lateMinutes = 0;
            $overtimeHours = 0;

            if ($index === 2) {
                // 30 minutes late (past 15 min grace)
                $clockIn = Carbon::parse($dateStr . ' 08:30:00');
                $isLate = true;
                $lateMinutes = 30;
                $totalLateMinutes += 30;
            } elseif ($index === 3) {
                // 45 minutes late
                $clockIn = Carbon::parse($dateStr . ' 08:45:00');
                $isLate = true;
                $lateMinutes = 45;
                $totalLateMinutes += 45;
            }

            // Day 5 and 7: overtime (clock out at 19:00 = 2 hours OT)
            if ($index === 5 || $index === 7) {
                $clockOut = Carbon::parse($dateStr . ' 19:00:00');
                $overtimeHours = 2.0;
                $totalOvertimeHours += 2.0;
            }

            // Calculate total hours (clock_out - clock_in - 60min break)
            $diffMinutes = $clockIn->diffInMinutes($clockOut);
            $totalHours = round(($diffMinutes - 60) / 60, 2);

            HrTimeEntry::create([
                'tenant_id' => $tenant->id,
                'employee_id' => $employee->id,
                'date' => $dateStr,
                'clock_in' => $clockIn,
                'clock_out' => $clockOut,
                'break_minutes' => 60,
                'status' => 'clocked_out',
                'total_hours' => $totalHours,
                'overtime_hours' => $overtimeHours,
                'scheduled_start' => '08:00',
                'scheduled_end' => '17:00',
                'is_late' => $isLate,
                'late_minutes' => $lateMinutes,
                'is_undertime' => false,
                'undertime_minutes' => 0,
                'is_rest_day_work' => false,
                'is_holiday_work' => false,
            ]);
        }

        // ─── Step 6: Create a payroll run ────────────────────────
        $payrollRunResponse = $this->actingAs($owner)->postJson('/api/hr/payroll', [
            'period_start' => $periodStart,
            'period_end' => $periodEnd,
            'pay_date' => '2025-01-20',
            'pay_frequency' => 'semi_monthly',
            'notes' => 'Integration test payroll run',
        ]);

        $payrollRunResponse->assertStatus(201)
            ->assertJsonPath('success', true);

        $payrollRunId = $payrollRunResponse->json('data.id');

        // ─── Step 7: Compute payroll ─────────────────────────────
        $computeResponse = $this->actingAs($owner)->postJson("/api/hr/payroll/{$payrollRunId}/compute", [
            'employee_ids' => [$employee->id],
        ]);

        $computeResponse->assertStatus(200)
            ->assertJsonPath('success', true);

        // ─── Step 8: Assert payroll items are created ────────────
        $payrollItems = HrPayrollItem::where('payroll_run_id', $payrollRunId)->get();
        $this->assertCount(1, $payrollItems, 'Expected exactly 1 payroll item for the employee');

        $item = $payrollItems->first();

        // Verify employee link
        $this->assertEquals($employee->id, $item->employee_id);

        // ─── Step 9: Assert late deductions and OT pay ───────────
        // Late minutes: 30 + 45 = 75 total late minutes
        $this->assertEquals(75, $item->late_deduction_minutes, 'Total late minutes should be 75');

        // Late deduction should be > 0 (75 minutes * per-minute rate)
        $this->assertGreaterThan(0, (float) $item->late_deduction_amount, 'Late deduction amount should be > 0');

        // Overtime: 2 + 2 = 4 hours total
        $this->assertEquals(4.0, (float) $item->overtime_hours, 'Total overtime hours should be 4');
        $this->assertGreaterThan(0, (float) $item->overtime_pay, 'Overtime pay should be > 0');

        // Gross pay should be >= basic salary (since it includes OT pay)
        $proRatedSalary = 30000 / 2; // semi-monthly
        $this->assertGreaterThanOrEqual($proRatedSalary, (float) $item->gross_pay, 'Gross pay should be >= pro-rated salary');

        // Net pay should be less than gross due to deductions
        $this->assertLessThan((float) $item->gross_pay, (float) $item->net_pay + 0.01, 'Net pay should account for deductions');

        // Total deductions should be > 0 (at minimum the late deduction)
        $this->assertGreaterThan(0, (float) $item->total_deductions, 'Total deductions should be > 0');

        // Days worked should be 10 (2 weeks of weekdays)
        $this->assertEquals(10, (int) $item->days_worked, 'Days worked should be 10');

        // ─── Step 10: Assert payroll run totals ──────────────────
        $payrollRun = HrPayrollRun::find($payrollRunId);
        $this->assertEquals(1, $payrollRun->employee_count, 'Employee count should be 1');
        $this->assertEquals(round((float) $item->gross_pay, 2), round((float) $payrollRun->total_gross, 2), 'Payroll run total_gross should match item gross_pay');
        $this->assertEquals(round((float) $item->total_deductions, 2), round((float) $payrollRun->total_deductions, 2), 'Payroll run total_deductions should match item total_deductions');
        $this->assertEquals(round((float) $item->net_pay, 2), round((float) $payrollRun->total_net, 2), 'Payroll run total_net should match item net_pay');

        // Verify the breakdown arrays are populated
        $this->assertIsArray($item->earnings_breakdown);
        $this->assertIsArray($item->deductions_breakdown);

        // Verify OT pay is in earnings breakdown
        $otEarning = collect($item->earnings_breakdown)->firstWhere('code', 'OT_PAY');
        $this->assertNotNull($otEarning, 'Earnings breakdown should include OT_PAY');
        $this->assertGreaterThan(0, $otEarning['amount'], 'OT_PAY amount should be > 0');

        // Verify late deduction is in deductions breakdown
        $lateDed = collect($item->deductions_breakdown)->firstWhere('code', 'LATE_DED');
        $this->assertNotNull($lateDed, 'Deductions breakdown should include LATE_DED');
        $this->assertGreaterThan(0, $lateDed['amount'], 'LATE_DED amount should be > 0');
    }
}
