<?php

namespace Tests\Feature;

use App\Models\HrEmployee;
use App\Models\HrWorkSchedule;
use App\Models\HrWorkScheduleDay;
use App\Models\Tenant;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Artisan;
use Tests\TestCase;

class HrWorkScheduleApiTest extends TestCase
{
    use RefreshDatabase;

    protected Tenant $tenant;
    protected User $owner;
    protected User $staffUser;

    /**
     * Helper to build a valid 7-day schedule payload (Mon-Fri work, Sat-Sun rest).
     */
    private function makeScheduleDays(): array
    {
        $days = [];
        for ($i = 0; $i <= 6; $i++) {
            $isRestDay = in_array($i, [0, 6]); // Sunday=0, Saturday=6
            $days[] = [
                'day_of_week' => $i,
                'is_rest_day' => $isRestDay,
                'start_time' => $isRestDay ? null : '08:00',
                'end_time' => $isRestDay ? null : '17:00',
                'break_start' => $isRestDay ? null : '12:00',
                'break_end' => $isRestDay ? null : '13:00',
                'total_hours' => $isRestDay ? null : 8,
            ];
        }
        return $days;
    }

    protected function setUp(): void
    {
        parent::setUp();

        Artisan::call('db:seed', ['--class' => 'RolePermissionSeeder']);

        $this->tenant = Tenant::factory()->create();

        $this->owner = User::factory()->create([
            'tenant_id' => $this->tenant->id,
            'user_type' => 'owner',
        ]);
        $this->owner->assignRole('owner');

        $this->staffUser = User::factory()->create([
            'tenant_id' => $this->tenant->id,
            'user_type' => 'staff',
        ]);
        $this->staffUser->assignRole('staff');
    }

    public function test_owner_can_create_work_schedule(): void
    {
        $response = $this->actingAs($this->owner)->postJson('/api/hr/work-schedules', [
            'name' => 'Standard Schedule',
            'code' => 'STD',
            'description' => 'Mon-Fri 8-5',
            'is_default' => true,
            'days' => $this->makeScheduleDays(),
        ]);

        $response->assertStatus(201)
            ->assertJsonStructure(['success', 'data', 'message'])
            ->assertJsonPath('success', true)
            ->assertJsonPath('data.name', 'Standard Schedule');

        $this->assertDatabaseHas('hr_work_schedules', [
            'name' => 'Standard Schedule',
            'tenant_id' => $this->tenant->id,
        ]);

        // Verify 7 days were created
        $scheduleId = $response->json('data.id');
        $this->assertCount(7, HrWorkScheduleDay::where('work_schedule_id', $scheduleId)->get());
    }

    public function test_owner_can_list_work_schedules(): void
    {
        // Create a schedule in the tenant context
        $schedule = HrWorkSchedule::create([
            'tenant_id' => $this->tenant->id,
            'name' => 'Test Schedule',
            'code' => 'TST',
            'is_default' => false,
            'is_active' => true,
        ]);

        // Add 7 days
        for ($i = 0; $i <= 6; $i++) {
            HrWorkScheduleDay::create([
                'work_schedule_id' => $schedule->id,
                'day_of_week' => $i,
                'is_rest_day' => in_array($i, [0, 6]),
                'start_time' => in_array($i, [0, 6]) ? null : '08:00',
                'end_time' => in_array($i, [0, 6]) ? null : '17:00',
                'total_hours' => in_array($i, [0, 6]) ? null : 8,
            ]);
        }

        // Bind tenant context for the global scope
        app()->instance('current_tenant', $this->tenant);

        $response = $this->actingAs($this->owner)->getJson('/api/hr/work-schedules');

        $response->assertStatus(200)
            ->assertJsonStructure(['success', 'data'])
            ->assertJsonPath('success', true);

        $this->assertGreaterThanOrEqual(1, count($response->json('data')));
    }

    public function test_owner_can_update_work_schedule(): void
    {
        $schedule = HrWorkSchedule::create([
            'tenant_id' => $this->tenant->id,
            'name' => 'Old Name',
            'code' => 'OLD',
            'is_default' => false,
            'is_active' => true,
        ]);

        for ($i = 0; $i <= 6; $i++) {
            HrWorkScheduleDay::create([
                'work_schedule_id' => $schedule->id,
                'day_of_week' => $i,
                'is_rest_day' => in_array($i, [0, 6]),
                'total_hours' => in_array($i, [0, 6]) ? null : 8,
            ]);
        }

        $response = $this->actingAs($this->owner)->putJson("/api/hr/work-schedules/{$schedule->id}", [
            'name' => 'Updated Name',
            'days' => $this->makeScheduleDays(),
        ]);

        $response->assertStatus(200)
            ->assertJsonStructure(['success', 'data', 'message'])
            ->assertJsonPath('success', true)
            ->assertJsonPath('data.name', 'Updated Name');
    }

    public function test_owner_can_delete_work_schedule(): void
    {
        $schedule = HrWorkSchedule::create([
            'tenant_id' => $this->tenant->id,
            'name' => 'To Delete',
            'code' => 'DEL',
            'is_default' => false,
            'is_active' => true,
        ]);

        for ($i = 0; $i <= 6; $i++) {
            HrWorkScheduleDay::create([
                'work_schedule_id' => $schedule->id,
                'day_of_week' => $i,
                'is_rest_day' => true,
            ]);
        }

        $response = $this->actingAs($this->owner)->deleteJson("/api/hr/work-schedules/{$schedule->id}");

        $response->assertStatus(200)
            ->assertJsonPath('success', true);

        // Soft deleted
        $this->assertSoftDeleted('hr_work_schedules', ['id' => $schedule->id]);
    }

    public function test_staff_cannot_create_work_schedule(): void
    {
        $response = $this->actingAs($this->staffUser)->postJson('/api/hr/work-schedules', [
            'name' => 'Denied Schedule',
            'code' => 'DEN',
            'days' => $this->makeScheduleDays(),
        ]);

        $response->assertStatus(403)
            ->assertJsonPath('success', false);
    }

    public function test_schedule_requires_7_days_validation(): void
    {
        // Send only 3 days instead of the required 7
        $incompleteDays = [];
        for ($i = 0; $i < 3; $i++) {
            $incompleteDays[] = [
                'day_of_week' => $i,
                'is_rest_day' => false,
                'start_time' => '08:00',
                'end_time' => '17:00',
                'total_hours' => 8,
            ];
        }

        $response = $this->actingAs($this->owner)->postJson('/api/hr/work-schedules', [
            'name' => 'Incomplete Schedule',
            'code' => 'INC',
            'days' => $incompleteDays,
        ]);

        $response->assertStatus(422);
    }
}
