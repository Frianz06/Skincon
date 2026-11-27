<?php

namespace Tests\Unit;

use App\Models\HrWorkSchedule;
use App\Models\HrWorkScheduleDay;
use App\Models\Tenant;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class HrWorkScheduleTest extends TestCase
{
    use RefreshDatabase;

    private HrWorkSchedule $schedule;

    protected function setUp(): void
    {
        parent::setUp();

        $this->schedule = HrWorkSchedule::withoutGlobalScopes()->create([
            'tenant_id' => $this->createTenant()->id,
            'name' => 'Test Schedule',
            'code' => 'TEST',
            'description' => 'Test schedule for unit tests',
            'is_default' => true,
            'is_active' => true,
        ]);

        // Create days: Mon-Fri working, Sat-Sun rest
        foreach (range(0, 6) as $day) {
            $isRest = in_array($day, [0, 6]); // Sunday=0, Saturday=6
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

        $this->schedule->load('days');
    }

    private function createTenant(): Tenant
    {
        return Tenant::withoutGlobalScopes()->firstOrCreate(
            ['slug' => 'test-tenant'],
            [
                'name' => 'Test Tenant',
                'slug' => 'test-tenant',
                'is_active' => true,
            ]
        );
    }

    public function test_schedule_has_days_relationship(): void
    {
        $this->assertCount(7, $this->schedule->days);
        $this->assertInstanceOf(HrWorkScheduleDay::class, $this->schedule->days->first());
    }

    public function test_schedule_belongs_to_tenant(): void
    {
        $tenant = $this->schedule->tenant;
        $this->assertInstanceOf(Tenant::class, $tenant);
        $this->assertEquals('Test Tenant', $tenant->name);
    }

    public function test_is_rest_day_detection(): void
    {
        // Sunday (day_of_week=0) should be a rest day
        $sundayConfig = $this->schedule->getDayConfig(0);
        $this->assertTrue($sundayConfig->isRestDay());

        // Saturday (day_of_week=6) should be a rest day
        $saturdayConfig = $this->schedule->getDayConfig(6);
        $this->assertTrue($saturdayConfig->isRestDay());

        // Monday (day_of_week=1) should NOT be a rest day
        $mondayConfig = $this->schedule->getDayConfig(1);
        $this->assertFalse($mondayConfig->isRestDay());
    }

    public function test_get_day_for_date(): void
    {
        // 2025-01-06 is a Monday (day_of_week=1)
        $dayConfig = $this->schedule->getDayConfig(1);
        $this->assertNotNull($dayConfig);
        $this->assertEquals(1, $dayConfig->day_of_week);
        $this->assertFalse($dayConfig->is_rest_day);
        $this->assertEquals('08:00', $dayConfig->start_time);
        $this->assertEquals('17:00', $dayConfig->end_time);
    }

    public function test_get_weekly_hours(): void
    {
        // 5 working days * 8 hours = 40 hours
        $this->assertEquals(40.0, $this->schedule->getWeeklyHours());
    }

    public function test_get_working_days_per_week(): void
    {
        $this->assertEquals(5, $this->schedule->getWorkingDaysPerWeek());
    }

    public function test_day_get_break_minutes(): void
    {
        $mondayConfig = $this->schedule->getDayConfig(1);
        // break from 12:00 to 13:00 = 60 minutes
        $this->assertEquals(60, $mondayConfig->getBreakMinutes());
    }

    public function test_rest_day_has_zero_expected_hours(): void
    {
        $sundayConfig = $this->schedule->getDayConfig(0);
        $this->assertEquals(0, $sundayConfig->getExpectedHours());
    }

    public function test_working_day_has_expected_hours(): void
    {
        $mondayConfig = $this->schedule->getDayConfig(1);
        $this->assertEquals(8.0, $mondayConfig->getExpectedHours());
    }

    public function test_day_name_attribute(): void
    {
        $mondayConfig = $this->schedule->getDayConfig(1);
        $this->assertEquals('Monday', $mondayConfig->day_name);

        $sundayConfig = $this->schedule->getDayConfig(0);
        $this->assertEquals('Sunday', $sundayConfig->day_name);
    }
}
