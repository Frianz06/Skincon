<?php

namespace Tests\Feature;

use App\Models\Clinic;
use App\Models\ClinicHoliday;
use App\Models\HrDepartment;
use App\Models\HrEmployee;
use App\Models\HrPosition;
use App\Models\HrTimeEntry;
use App\Models\HrWorkSchedule;
use App\Models\HrWorkScheduleDay;
use App\Models\Tenant;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Artisan;
use Tests\TestCase;

class HrAttendanceApiTest extends TestCase
{
    use RefreshDatabase;

    protected Tenant $tenant;
    protected Clinic $clinic;
    protected User $owner;
    protected User $staffUser;
    protected HrEmployee $employee;
    protected HrWorkSchedule $schedule;

    protected function setUp(): void
    {
        parent::setUp();

        Artisan::call('db:seed', ['--class' => 'RolePermissionSeeder']);

        $this->tenant = Tenant::factory()->create();
        $this->clinic = Clinic::factory()->create(['tenant_id' => $this->tenant->id]);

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

        $this->schedule = $this->createStandardSchedule();
        $this->employee = $this->createEmployee($this->staffUser, $this->schedule);
    }

    // ========== CLOCK IN/OUT ==========

    public function test_clock_in_creates_time_entry(): void
    {
        $response = $this->actingAs($this->staffUser)->postJson('/api/hr/attendance/clock-in');

        $response->assertSuccessful()
            ->assertJson(['success' => true]);

        $this->assertDatabaseHas('hr_time_entries', [
            'employee_id' => $this->employee->id,
            'date' => now()->toDateString(),
            'status' => 'clocked_in',
        ]);
    }

    public function test_clock_out_calculates_hours(): void
    {
        // Create a clock-in entry
        $entry = HrTimeEntry::create([
            'tenant_id' => $this->tenant->id,
            'employee_id' => $this->employee->id,
            'date' => now()->toDateString(),
            'clock_in' => now()->subHours(8),
            'status' => 'clocked_in',
        ]);

        $response = $this->actingAs($this->staffUser)->postJson('/api/hr/attendance/clock-out');

        $response->assertSuccessful();

        $entry->refresh();
        $this->assertNotNull($entry->clock_out);
        $this->assertEquals('clocked_out', $entry->status);
        $this->assertGreaterThan(0, (float) $entry->total_hours);
    }

    public function test_cannot_clock_out_without_clock_in(): void
    {
        $response = $this->actingAs($this->staffUser)->postJson('/api/hr/attendance/clock-out');

        $this->assertTrue(in_array($response->status(), [400, 422]));
    }

    public function test_duplicate_clock_in_prevented(): void
    {
        HrTimeEntry::create([
            'tenant_id' => $this->tenant->id,
            'employee_id' => $this->employee->id,
            'date' => now()->toDateString(),
            'clock_in' => now(),
            'status' => 'clocked_in',
        ]);

        $response = $this->actingAs($this->staffUser)->postJson('/api/hr/attendance/clock-in');

        $this->assertTrue(in_array($response->status(), [400, 422]));
    }

    // ========== ATTENDANCE LIST & FILTERS ==========

    public function test_owner_can_list_attendance(): void
    {
        $response = $this->actingAs($this->owner)->getJson('/api/hr/attendance');

        $response->assertStatus(200)
            ->assertJson(['success' => true]);
    }

    public function test_owner_can_filter_attendance_by_date(): void
    {
        HrTimeEntry::create([
            'tenant_id' => $this->tenant->id,
            'employee_id' => $this->employee->id,
            'date' => '2025-06-15',
            'clock_in' => '2025-06-15 08:00:00',
            'clock_out' => '2025-06-15 17:00:00',
            'total_hours' => 8,
            'status' => 'clocked_out',
        ]);

        $response = $this->actingAs($this->owner)->getJson('/api/hr/attendance?date=2025-06-15');

        $response->assertStatus(200);
    }

    // ========== MY STATUS ==========

    public function test_my_status_shows_not_clocked_in(): void
    {
        $response = $this->actingAs($this->staffUser)->getJson('/api/hr/attendance/my-status');

        $response->assertStatus(200)
            ->assertJson(['success' => true]);
    }

    public function test_my_status_shows_clocked_in(): void
    {
        HrTimeEntry::create([
            'tenant_id' => $this->tenant->id,
            'employee_id' => $this->employee->id,
            'date' => now()->toDateString(),
            'clock_in' => now(),
            'status' => 'clocked_in',
        ]);

        $response = $this->actingAs($this->staffUser)->getJson('/api/hr/attendance/my-status');

        $response->assertStatus(200);
    }

    // ========== ADMIN ADJUSTMENT ==========

    public function test_owner_can_adjust_attendance_entry(): void
    {
        $entry = HrTimeEntry::create([
            'tenant_id' => $this->tenant->id,
            'employee_id' => $this->employee->id,
            'date' => now()->subDay()->toDateString(),
            'clock_in' => now()->subDay()->setHour(8),
            'clock_out' => now()->subDay()->setHour(17),
            'total_hours' => 8,
            'status' => 'clocked_out',
        ]);

        $response = $this->actingAs($this->owner)->putJson("/api/hr/attendance/{$entry->id}/adjust", [
            'adjusted_clock_in' => now()->subDay()->setHour(7)->format('Y-m-d H:i:s'),
            'adjusted_clock_out' => now()->subDay()->setHour(17)->format('Y-m-d H:i:s'),
            'status' => 'adjusted',
            'adjustment_reason' => 'Employee forgot to clock in early',
        ]);

        $response->assertStatus(200);
    }

    public function test_staff_cannot_adjust_attendance(): void
    {
        $entry = HrTimeEntry::create([
            'tenant_id' => $this->tenant->id,
            'employee_id' => $this->employee->id,
            'date' => now()->subDay()->toDateString(),
            'clock_in' => now()->subDay()->setHour(8),
            'clock_out' => now()->subDay()->setHour(17),
            'total_hours' => 8,
            'status' => 'clocked_out',
        ]);

        $response = $this->actingAs($this->staffUser)->putJson("/api/hr/attendance/{$entry->id}/adjust", [
            'adjustment_reason' => 'Trying to adjust own entry',
            'status' => 'adjusted',
        ]);

        $response->assertStatus(403);
    }

    // ========== EMPLOYEE SUMMARY ==========

    public function test_attendance_summary_returns_metrics(): void
    {
        // Create some time entries
        HrTimeEntry::create([
            'tenant_id' => $this->tenant->id,
            'employee_id' => $this->employee->id,
            'date' => '2025-06-02',
            'clock_in' => '2025-06-02 08:00:00',
            'clock_out' => '2025-06-02 17:00:00',
            'total_hours' => 8,
            'overtime_hours' => 0,
            'is_late' => false,
            'late_minutes' => 0,
            'status' => 'clocked_out',
        ]);

        $response = $this->actingAs($this->owner)->getJson(
            "/api/hr/attendance/employee/{$this->employee->id}/summary?start_date=2025-06-01&end_date=2025-06-30"
        );

        $response->assertStatus(200);
    }

    // ========== HELPERS ==========

    private function createStandardSchedule(): HrWorkSchedule
    {
        $schedule = HrWorkSchedule::create([
            'tenant_id' => $this->tenant->id,
            'name' => 'Standard',
            'code' => 'STD',
            'is_default' => true,
            'is_active' => true,
        ]);

        for ($dow = 0; $dow <= 6; $dow++) {
            $isRest = in_array($dow, [0, 6]);
            HrWorkScheduleDay::create([
                'work_schedule_id' => $schedule->id,
                'day_of_week' => $dow,
                'is_rest_day' => $isRest,
                'start_time' => $isRest ? null : '08:00',
                'end_time' => $isRest ? null : '17:00',
                'break_start' => $isRest ? null : '12:00',
                'break_end' => $isRest ? null : '13:00',
                'total_hours' => $isRest ? null : 8,
            ]);
        }

        return $schedule;
    }

    private function createEmployee(User $user, HrWorkSchedule $schedule): HrEmployee
    {
        $dept = HrDepartment::create([
            'tenant_id' => $this->tenant->id,
            'name' => 'Dept ' . uniqid(),
            'code' => 'D' . strtoupper(substr(uniqid(), -3)),
            'is_active' => true,
        ]);

        $pos = HrPosition::create([
            'tenant_id' => $this->tenant->id,
            'department_id' => $dept->id,
            'title' => 'Staff ' . uniqid(),
            'code' => 'S' . strtoupper(substr(uniqid(), -3)),
            'is_active' => true,
        ]);

        return HrEmployee::create([
            'tenant_id' => $this->tenant->id,
            'user_id' => $user->id,
            'department_id' => $dept->id,
            'position_id' => $pos->id,
            'work_schedule_id' => $schedule->id,
            'employment_type' => 'full_time',
            'employment_status' => 'active',
            'date_hired' => '2025-01-01',
            'basic_salary' => 30000,
            'pay_frequency' => 'semi_monthly',
        ]);
    }
}
