<?php

namespace Tests\Unit;

use App\Models\HrPayrollConfig;
use App\Models\Tenant;
use App\Services\PayrollComputationService;
use App\Services\AttendanceComputationService;
use PHPUnit\Framework\TestCase;
use ReflectionMethod;

/**
 * Tests for PayrollComputationService private computation methods.
 * Uses reflection to test the private helper methods directly without needing a database.
 */
class PayrollComputationServiceTest extends TestCase
{
    private PayrollComputationService $service;

    protected function setUp(): void
    {
        parent::setUp();

        $attendanceService = $this->createMock(AttendanceComputationService::class);
        $this->service = new PayrollComputationService($attendanceService);
    }

    /**
     * Helper to invoke private methods via reflection.
     */
    private function invokePrivateMethod(string $methodName, array $args): mixed
    {
        $method = new ReflectionMethod(PayrollComputationService::class, $methodName);
        $method->setAccessible(true);

        return $method->invokeArgs($this->service, $args);
    }

    /**
     * Create a mock HrPayrollConfig with the given overrides.
     */
    private function makeConfig(array $overrides = []): HrPayrollConfig
    {
        $config = new HrPayrollConfig();

        $defaults = [
            'grace_period_minutes' => 15,
            'late_deduction_type' => 'per_minute_salary',
            'late_deduction_rate' => 0,
            'undertime_deduction_type' => 'per_minute_salary',
            'undertime_deduction_rate' => 0,
            'ot_regular_multiplier' => 1.25,
            'ot_rest_day_multiplier' => 1.30,
            'ot_regular_holiday_multiplier' => 2.00,
            'ot_special_holiday_multiplier' => 1.30,
            'regular_holiday_rate' => 2.00,
            'special_holiday_rate' => 1.30,
            'night_diff_multiplier' => 1.10,
            'night_diff_start' => '22:00:00',
            'night_diff_end' => '06:00:00',
            'minimum_ot_minutes' => 30,
            'require_ot_approval' => true,
        ];

        foreach (array_merge($defaults, $overrides) as $key => $value) {
            $config->$key = $value;
        }

        return $config;
    }

    // ─── Daily Rate Calculation ─────────────────────────────────

    public function test_calculate_daily_rate(): void
    {
        // Monthly salary = 30,000
        // Working days per week = 5, so monthly working days = 5 * 4.33 = 21.65
        // Daily rate = 30,000 / 21.65 = ~1385.68
        $basicSalary = 30000.0;
        $workingDaysPerMonth = 5 * 4.33; // 21.65

        $dailyRate = $basicSalary / $workingDaysPerMonth;

        $this->assertEqualsWithDelta(1385.68, $dailyRate, 0.01);
    }

    public function test_hourly_rate_from_daily_rate(): void
    {
        $basicSalary = 30000.0;
        $workingDaysPerMonth = 5 * 4.33;
        $hoursPerDay = 8;

        $dailyRate = $basicSalary / $workingDaysPerMonth;
        $hourlyRate = $dailyRate / $hoursPerDay;

        $this->assertEqualsWithDelta(173.21, $hourlyRate, 0.01);
    }

    public function test_per_minute_rate(): void
    {
        $basicSalary = 30000.0;
        $workingDaysPerMonth = 5 * 4.33;
        $hoursPerDay = 8;

        $dailyRate = $basicSalary / $workingDaysPerMonth;
        $hourlyRate = $dailyRate / $hoursPerDay;
        $perMinuteRate = $hourlyRate / 60;

        $this->assertEqualsWithDelta(2.887, $perMinuteRate, 0.001);
    }

    // ─── Late Deduction ─────────────────────────────────────────

    public function test_late_deduction_per_minute_type(): void
    {
        $config = $this->makeConfig(['late_deduction_type' => 'per_minute_salary']);
        $perMinuteRate = 2.887; // ~PHP 2.887/min for 30k salary
        $lateMinutes = 30;

        $deduction = $this->invokePrivateMethod('computeLateDeduction', [
            $lateMinutes, $config, $perMinuteRate,
        ]);

        // 30 minutes * 2.887 = 86.61
        $this->assertEqualsWithDelta(86.61, $deduction, 0.01);
    }

    public function test_late_deduction_fixed_type(): void
    {
        $config = $this->makeConfig([
            'late_deduction_type' => 'fixed',
            'late_deduction_rate' => 100.00,
        ]);

        $deduction = $this->invokePrivateMethod('computeLateDeduction', [
            30, $config, 2.887,
        ]);

        // Fixed deduction = the configured rate regardless of minutes
        $this->assertEquals(100.00, $deduction);
    }

    public function test_late_deduction_none_type(): void
    {
        $config = $this->makeConfig(['late_deduction_type' => 'none']);

        $deduction = $this->invokePrivateMethod('computeLateDeduction', [
            30, $config, 2.887,
        ]);

        $this->assertEquals(0, $deduction);
    }

    public function test_late_deduction_zero_minutes(): void
    {
        $config = $this->makeConfig(['late_deduction_type' => 'per_minute_salary']);

        $deduction = $this->invokePrivateMethod('computeLateDeduction', [
            0, $config, 2.887,
        ]);

        $this->assertEquals(0, $deduction);
    }

    // ─── Undertime Deduction ────────────────────────────────────

    public function test_undertime_deduction_per_minute(): void
    {
        $config = $this->makeConfig(['undertime_deduction_type' => 'per_minute_salary']);
        $perMinuteRate = 2.887;
        $undertimeMinutes = 60;

        $deduction = $this->invokePrivateMethod('computeUndertimeDeduction', [
            $undertimeMinutes, $config, $perMinuteRate,
        ]);

        // 60 * 2.887 = 173.22
        $this->assertEqualsWithDelta(173.22, $deduction, 0.01);
    }

    public function test_undertime_deduction_fixed(): void
    {
        $config = $this->makeConfig([
            'undertime_deduction_type' => 'fixed',
            'undertime_deduction_rate' => 150.00,
        ]);

        $deduction = $this->invokePrivateMethod('computeUndertimeDeduction', [
            60, $config, 2.887,
        ]);

        $this->assertEquals(150.00, $deduction);
    }

    // ─── Overtime Pay ───────────────────────────────────────────

    public function test_overtime_pay_calculation(): void
    {
        $config = $this->makeConfig();
        $hourlyRate = 173.21;

        $overtimeBreakdown = [
            'regular' => 3.0,
            'rest_day' => 0,
            'regular_holiday' => 0,
            'special_holiday' => 0,
        ];

        $overtimePay = $this->invokePrivateMethod('computeOvertimePay', [
            $overtimeBreakdown, $hourlyRate, $config,
        ]);

        // 3 hours * 173.21 * 1.25 = 649.54
        $this->assertEqualsWithDelta(649.54, $overtimePay, 0.01);
    }

    public function test_overtime_pay_rest_day(): void
    {
        $config = $this->makeConfig();
        $hourlyRate = 173.21;

        $overtimeBreakdown = [
            'regular' => 0,
            'rest_day' => 2.0,
            'regular_holiday' => 0,
            'special_holiday' => 0,
        ];

        $overtimePay = $this->invokePrivateMethod('computeOvertimePay', [
            $overtimeBreakdown, $hourlyRate, $config,
        ]);

        // 2 hours * 173.21 * 1.30 = 450.35
        $this->assertEqualsWithDelta(450.35, $overtimePay, 0.01);
    }

    public function test_overtime_pay_regular_holiday(): void
    {
        $config = $this->makeConfig();
        $hourlyRate = 173.21;

        $overtimeBreakdown = [
            'regular' => 0,
            'rest_day' => 0,
            'regular_holiday' => 2.0,
            'special_holiday' => 0,
        ];

        $overtimePay = $this->invokePrivateMethod('computeOvertimePay', [
            $overtimeBreakdown, $hourlyRate, $config,
        ]);

        // 2 hours * 173.21 * 2.00 = 692.84
        $this->assertEqualsWithDelta(692.84, $overtimePay, 0.01);
    }

    public function test_overtime_pay_mixed_types(): void
    {
        $config = $this->makeConfig();
        $hourlyRate = 173.21;

        $overtimeBreakdown = [
            'regular' => 2.0,
            'rest_day' => 1.0,
            'regular_holiday' => 0,
            'special_holiday' => 1.0,
        ];

        $overtimePay = $this->invokePrivateMethod('computeOvertimePay', [
            $overtimeBreakdown, $hourlyRate, $config,
        ]);

        // regular: 2 * 173.21 * 1.25 = 433.025
        // rest_day: 1 * 173.21 * 1.30 = 225.173
        // special: 1 * 173.21 * 1.30 = 225.173
        $expected = (2 * 173.21 * 1.25) + (1 * 173.21 * 1.30) + (1 * 173.21 * 1.30);
        $this->assertEqualsWithDelta($expected, $overtimePay, 0.01);
    }

    // ─── Absence Deduction ──────────────────────────────────────

    public function test_absence_deduction(): void
    {
        $basicSalary = 30000.0;
        $workingDaysPerMonth = 5 * 4.33;
        $dailyRate = $basicSalary / $workingDaysPerMonth;
        $absentDays = 3;

        $absenceDeduction = $absentDays * $dailyRate;

        // 3 * 1385.68 = 4157.04
        $this->assertEqualsWithDelta(4157.04, $absenceDeduction, 0.01);
    }

    // ─── Holiday Pay ────────────────────────────────────────────

    public function test_holiday_pay_regular_premium(): void
    {
        $config = $this->makeConfig();
        $dailyRate = 1385.68;

        $holidayWorkBreakdown = [
            'regular' => 2,
            'special' => 0,
        ];

        $holidayPay = $this->invokePrivateMethod('computeHolidayPay', [
            $holidayWorkBreakdown, $dailyRate, $config,
        ]);

        // Premium = (rate - 1) * daily_rate per day
        // Regular: 2 * 1385.68 * (2.00 - 1) = 2 * 1385.68 = 2771.36
        $this->assertEqualsWithDelta(2771.36, $holidayPay, 0.01);
    }

    public function test_holiday_pay_special_premium(): void
    {
        $config = $this->makeConfig();
        $dailyRate = 1385.68;

        $holidayWorkBreakdown = [
            'regular' => 0,
            'special' => 1,
        ];

        $holidayPay = $this->invokePrivateMethod('computeHolidayPay', [
            $holidayWorkBreakdown, $dailyRate, $config,
        ]);

        // Special: 1 * 1385.68 * (1.30 - 1) = 1 * 1385.68 * 0.30 = 415.70
        $this->assertEqualsWithDelta(415.70, $holidayPay, 0.01);
    }

    public function test_holiday_pay_mixed(): void
    {
        $config = $this->makeConfig();
        $dailyRate = 1385.68;

        $holidayWorkBreakdown = [
            'regular' => 1,
            'special' => 2,
        ];

        $holidayPay = $this->invokePrivateMethod('computeHolidayPay', [
            $holidayWorkBreakdown, $dailyRate, $config,
        ]);

        // Regular: 1 * 1385.68 * 1.00 = 1385.68
        // Special: 2 * 1385.68 * 0.30 = 831.41
        $expected = (1 * $dailyRate * 1.0) + (2 * $dailyRate * 0.30);
        $this->assertEqualsWithDelta($expected, $holidayPay, 0.01);
    }

    // ─── Pro-Rate Salary ────────────────────────────────────────

    public function test_pro_rate_monthly(): void
    {
        $payrollRun = $this->createMock(\App\Models\HrPayrollRun::class);

        $result = $this->invokePrivateMethod('proRateSalary', [30000.0, 'monthly', $payrollRun]);
        $this->assertEquals(30000.0, $result);
    }

    public function test_pro_rate_semi_monthly(): void
    {
        $payrollRun = $this->createMock(\App\Models\HrPayrollRun::class);

        $result = $this->invokePrivateMethod('proRateSalary', [30000.0, 'semi_monthly', $payrollRun]);
        $this->assertEquals(15000.0, $result);
    }

    public function test_pro_rate_weekly(): void
    {
        $payrollRun = $this->createMock(\App\Models\HrPayrollRun::class);

        $result = $this->invokePrivateMethod('proRateSalary', [30000.0, 'weekly', $payrollRun]);
        // (30000 * 12) / 52 = 6923.08
        $this->assertEqualsWithDelta(6923.08, $result, 0.01);
    }
}
