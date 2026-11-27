<?php

namespace Tests\Unit;

use App\Models\HrEmployee;
use App\Models\HrTimeEntry;
use App\Models\HrWorkSchedule;
use App\Models\HrWorkScheduleDay;
use App\Models\Tenant;
use App\Models\User;
use App\Services\AttendanceComputationService;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class AttendanceComputationServiceTest extends TestCase
{
    use RefreshDatabase;

    private AttendanceComputationService $service;
    private HrEmployee $employee;
    private HrWorkSchedule $schedule;
    private Tenant $tenant;

    protected function setUp(): void
    {
        parent::setUp();

        $this->service = new AttendanceComputationService();

        $this->tenant = Tenant::withoutGlobalScopes()->firstOrCreate(
            ['slug' => 'test-attendance-tenant'],
            [
                'name' => 'Test Attendance Tenant',
                'slug' => 'test-attendance-tenant',
                'is_active' => true,
            ]
        );

        $this->schedule = HrWorkSchedule::withoutGlobalScopes()->create([
            'tenant_id' => $this->tenant->id,
            'name' => 'Standard Schedule',
            'code' => 'STD',
            'is_default' => true,
            'is_active' => true,
        ]);

        // Mon-Fri working (8AM-5PM), Sat-Sun rest
        foreach (range(0, 6) as $day) {
            $isRest = in_array($day, [0, 6]);
            HrWorkScheduleDay::create([
                'work_schedule_id' => $this->schedule->id,
                'day_of_week' => $day,
                'is_rest_day' => $isRest,
                'start_time' => $isRest ? null : '08:00',
                'end_time' => $isRest ? null : '17:00',
                'break_start' => $isRest ? null : '12:00',
                'break_end' => $isRest ? null : '13:00',
                'total_hours' => $isRest ? null : 8,
            ]);
        }

        $user = User::factory()->create();

        $this->employee = HrEmployee::withoutGlobalScopes()->create([
            'tenant_id' => $this->tenant->id,
            'user_id' => $user->id,
            'work_schedule_id' => $this->schedule->id,
            'employment_type' => 'full_time',
            'employment_status' => 'active',
            'date_hired' => '2024-01-01',
            'basic_salary' => 30000,
            'pay_frequency' => 'monthly',
        ]);

        $this->employee->load('workSchedule.days');
    }

    public function test_compute_scheduled_working_days(): void
    {
        // 2025-01-06 (Mon) to 2025-01-10 (Fri) = 5 working days
        $count = $this->service->getScheduledWorkDays($this->employee, '2025-01-06', '2025-01-10');
        $this->assertEquals(5, $count);
    }

    public function test_compute_scheduled_working_days_includes_partial_week(): void
    {
        // 2025-01-06 (Mon) to 2025-01-12 (Sun) = 5 working days (Mon-Fri)
        $count = $this->service->getScheduledWorkDays($this->employee, '2025-01-06', '2025-01-12');
        $this->assertEquals(5, $count);
    }

    public function test_compute_scheduled_working_days_two_weeks(): void
    {
        // 2025-01-06 (Mon) to 2025-01-17 (Fri) = 10 working days
        $count = $this->service->getScheduledWorkDays($this->employee, '2025-01-06', '2025-01-17');
        $this->assertEquals(10, $count);
    }

    public function test_detect_rest_day_sunday(): void
    {
        // 2025-01-05 is a Sunday
        $isRest = $this->service->isRestDay($this->employee, '2025-01-05');
        $this->assertTrue($isRest);
    }

    public function test_detect_rest_day_saturday(): void
    {
        // 2025-01-04 is a Saturday
        $isRest = $this->service->isRestDay($this->employee, '2025-01-04');
        $this->assertTrue($isRest);
    }

    public function test_detect_non_rest_day(): void
    {
        // 2025-01-06 is a Monday
        $isRest = $this->service->isRestDay($this->employee, '2025-01-06');
        $this->assertFalse($isRest);
    }

    public function test_compute_late_minutes_from_time_entry(): void
    {
        // Create a time entry with late_minutes set (computed at clock-in time)
        HrTimeEntry::withoutGlobalScopes()->create([
            'tenant_id' => $this->tenant->id,
            'employee_id' => $this->employee->id,
            'date' => '2025-01-06', // Monday
            'clock_in' => '2025-01-06 08:30:00',
            'clock_out' => '2025-01-06 17:00:00',
            'total_hours' => 7.5,
            'overtime_hours' => 0,
            'is_late' => true,
            'late_minutes' => 15, // 15 minutes late (after grace period)
            'is_undertime' => false,
            'undertime_minutes' => 0,
            'status' => 'clocked_out',
        ]);

        $summary = $this->service->getSummary($this->employee, '2025-01-06', '2025-01-06');
        $this->assertEquals(15, $summary['total_late_minutes']);
    }

    public function test_compute_undertime_minutes_from_time_entry(): void
    {
        HrTimeEntry::withoutGlobalScopes()->create([
            'tenant_id' => $this->tenant->id,
            'employee_id' => $this->employee->id,
            'date' => '2025-01-06',
            'clock_in' => '2025-01-06 08:00:00',
            'clock_out' => '2025-01-06 16:00:00', // Left 1 hour early
            'total_hours' => 7,
            'overtime_hours' => 0,
            'is_late' => false,
            'late_minutes' => 0,
            'is_undertime' => true,
            'undertime_minutes' => 60,
            'status' => 'clocked_out',
        ]);

        $summary = $this->service->getSummary($this->employee, '2025-01-06', '2025-01-06');
        $this->assertEquals(60, $summary['total_undertime_minutes']);
    }

    public function test_compute_overtime_hours(): void
    {
        // Only HR-approved, non-legacy OT counts toward payable OT in the summary.
        HrTimeEntry::withoutGlobalScopes()->create([
            'tenant_id' => $this->tenant->id,
            'employee_id' => $this->employee->id,
            'date' => '2025-01-06',
            'clock_in' => '2025-01-06 08:00:00',
            'clock_out' => '2025-01-06 20:00:00',
            'total_hours' => 11,
            'overtime_hours' => 3,
            'overtime_status' => 'approved',
            'overtime_type' => 'regular',
            'is_late' => false,
            'late_minutes' => 0,
            'is_undertime' => false,
            'undertime_minutes' => 0,
            'status' => 'clocked_out',
        ]);

        $summary = $this->service->getSummary($this->employee, '2025-01-06', '2025-01-06');
        $this->assertEquals(3.0, $summary['total_overtime_hours']);
        $this->assertEquals(3.0, $summary['overtime_breakdown']['regular']);
    }

    public function test_detect_absence(): void
    {
        // 2025-01-06 (Mon) to 2025-01-10 (Fri) - 5 scheduled days, no entries, no leaves
        $summary = $this->service->getSummary($this->employee, '2025-01-06', '2025-01-10');

        $this->assertEquals(5, $summary['scheduled_days']);
        $this->assertEquals(0, $summary['days_worked']);
        $this->assertEquals(5, $summary['absent_days']);
    }

    public function test_summary_counts_days_worked(): void
    {
        // Create entries for 3 out of 5 work days
        foreach (['2025-01-06', '2025-01-07', '2025-01-08'] as $date) {
            HrTimeEntry::withoutGlobalScopes()->create([
                'tenant_id' => $this->tenant->id,
                'employee_id' => $this->employee->id,
                'date' => $date,
                'clock_in' => $date . ' 08:00:00',
                'clock_out' => $date . ' 17:00:00',
                'total_hours' => 8,
                'overtime_hours' => 0,
                'is_late' => false,
                'late_minutes' => 0,
                'is_undertime' => false,
                'undertime_minutes' => 0,
                'status' => 'clocked_out',
            ]);
        }

        $summary = $this->service->getSummary($this->employee, '2025-01-06', '2025-01-10');

        $this->assertEquals(5, $summary['scheduled_days']);
        $this->assertEquals(3, $summary['days_worked']);
        $this->assertEquals(2, $summary['absent_days']);
        $this->assertEquals(24.0, $summary['total_hours']);
    }

    public function test_rest_day_not_counted_as_absence(): void
    {
        // Weekend only: 2025-01-04 (Sat) to 2025-01-05 (Sun)
        $summary = $this->service->getSummary($this->employee, '2025-01-04', '2025-01-05');

        $this->assertEquals(0, $summary['scheduled_days']);
        $this->assertEquals(0, $summary['absent_days']);
    }
}
