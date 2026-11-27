<?php

namespace Tests\Feature;

use App\Models\Clinic;
use App\Models\HrDepartment;
use App\Models\HrEmployee;
use App\Models\HrLeaveBalance;
use App\Models\HrLeaveRequest;
use App\Models\HrLeaveType;
use App\Models\HrPosition;
use App\Models\Tenant;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Artisan;
use Tests\TestCase;

class HrLeaveManagementTest extends TestCase
{
    use RefreshDatabase;

    protected Tenant $tenant;
    protected Clinic $clinic;
    protected User $owner;
    protected User $staffUser;
    protected HrEmployee $employee;
    protected HrLeaveType $leaveType;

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

        $this->employee = $this->createEmployee($this->staffUser);

        $this->leaveType = HrLeaveType::create([
            'tenant_id' => $this->tenant->id,
            'name' => 'Test Vacation Leave',
            'code' => 'TVL_' . uniqid(),
            'default_days_per_year' => 15,
            'is_paid' => true,
            'is_active' => true,
        ]);
    }

    // ========== LEAVE REQUEST LIFECYCLE ==========

    public function test_employee_can_submit_leave_request(): void
    {
        $this->initBalance(10);

        $response = $this->actingAs($this->staffUser)->postJson('/api/hr/leaves', [
            'leave_type_id' => $this->leaveType->id,
            'start_date' => now()->addDays(5)->format('Y-m-d'),
            'end_date' => now()->addDays(6)->format('Y-m-d'),
            'reason' => 'Family event',
        ]);

        $response->assertStatus(201)
            ->assertJson(['success' => true]);
    }

    public function test_leave_request_updates_pending_balance(): void
    {
        $balance = $this->initBalance(10);

        $this->actingAs($this->staffUser)->postJson('/api/hr/leaves', [
            'leave_type_id' => $this->leaveType->id,
            'start_date' => now()->addDays(1)->format('Y-m-d'),
            'end_date' => now()->addDays(1)->format('Y-m-d'),
            'reason' => 'Appointment',
        ]);

        $balance->refresh();
        $this->assertEquals(1, $balance->pending_days);
    }

    public function test_cannot_request_leave_with_insufficient_balance(): void
    {
        $this->initBalance(1);

        $response = $this->actingAs($this->staffUser)->postJson('/api/hr/leaves', [
            'leave_type_id' => $this->leaveType->id,
            'start_date' => now()->addDays(1)->format('Y-m-d'),
            'end_date' => now()->addDays(5)->format('Y-m-d'),
            'reason' => 'Long trip',
        ]);

        $response->assertStatus(422);
    }

    public function test_cannot_submit_overlapping_leave_requests(): void
    {
        $this->initBalance(10);

        // First request
        $this->actingAs($this->staffUser)->postJson('/api/hr/leaves', [
            'leave_type_id' => $this->leaveType->id,
            'start_date' => now()->addDays(5)->format('Y-m-d'),
            'end_date' => now()->addDays(7)->format('Y-m-d'),
            'reason' => 'First leave',
        ]);

        // Overlapping request
        $response = $this->actingAs($this->staffUser)->postJson('/api/hr/leaves', [
            'leave_type_id' => $this->leaveType->id,
            'start_date' => now()->addDays(6)->format('Y-m-d'),
            'end_date' => now()->addDays(8)->format('Y-m-d'),
            'reason' => 'Overlapping leave',
        ]);

        $response->assertStatus(422);
    }

    public function test_owner_can_approve_leave_and_balance_updated(): void
    {
        $balance = $this->initBalance(10);

        $leaveRequest = HrLeaveRequest::create([
            'tenant_id' => $this->tenant->id,
            'employee_id' => $this->employee->id,
            'leave_type_id' => $this->leaveType->id,
            'start_date' => now()->addDays(5)->format('Y-m-d'),
            'end_date' => now()->addDays(6)->format('Y-m-d'),
            'total_days' => 2,
            'reason' => 'Test',
            'status' => 'pending',
        ]);

        // Simulate pending_days being set
        $balance->update(['pending_days' => 2, 'remaining_days' => 8]);

        $response = $this->actingAs($this->owner)->postJson("/api/hr/leaves/{$leaveRequest->id}/approve");

        $response->assertStatus(200);

        $balance->refresh();
        $this->assertEquals(2, $balance->used_days);
        $this->assertEquals(0, $balance->pending_days);
    }

    public function test_owner_can_reject_leave_and_balance_restored(): void
    {
        $balance = $this->initBalance(10);

        $leaveRequest = HrLeaveRequest::create([
            'tenant_id' => $this->tenant->id,
            'employee_id' => $this->employee->id,
            'leave_type_id' => $this->leaveType->id,
            'start_date' => now()->addDays(5)->format('Y-m-d'),
            'end_date' => now()->addDays(6)->format('Y-m-d'),
            'total_days' => 2,
            'reason' => 'Test',
            'status' => 'pending',
        ]);

        $balance->update(['pending_days' => 2, 'remaining_days' => 8]);

        $response = $this->actingAs($this->owner)->postJson("/api/hr/leaves/{$leaveRequest->id}/reject", [
            'reviewer_notes' => 'Not enough staff coverage',
        ]);

        $response->assertStatus(200);

        $balance->refresh();
        $this->assertEquals(0, $balance->pending_days);
        $this->assertEquals(0, $balance->used_days);
    }

    public function test_employee_can_cancel_pending_leave(): void
    {
        $balance = $this->initBalance(10);

        $leaveRequest = HrLeaveRequest::create([
            'tenant_id' => $this->tenant->id,
            'employee_id' => $this->employee->id,
            'leave_type_id' => $this->leaveType->id,
            'start_date' => now()->addDays(5)->format('Y-m-d'),
            'end_date' => now()->addDays(6)->format('Y-m-d'),
            'total_days' => 2,
            'reason' => 'Test',
            'status' => 'pending',
        ]);

        $balance->update(['pending_days' => 2, 'remaining_days' => 8]);

        $response = $this->actingAs($this->staffUser)->postJson("/api/hr/leaves/{$leaveRequest->id}/cancel");

        $response->assertStatus(200);

        $balance->refresh();
        $this->assertEquals(0, $balance->pending_days);
    }

    public function test_staff_cannot_approve_leave(): void
    {
        $leaveRequest = HrLeaveRequest::create([
            'tenant_id' => $this->tenant->id,
            'employee_id' => $this->employee->id,
            'leave_type_id' => $this->leaveType->id,
            'start_date' => now()->addDays(5)->format('Y-m-d'),
            'end_date' => now()->addDays(6)->format('Y-m-d'),
            'total_days' => 2,
            'reason' => 'Test',
            'status' => 'pending',
        ]);

        $response = $this->actingAs($this->staffUser)->postJson("/api/hr/leaves/{$leaveRequest->id}/approve");

        $response->assertStatus(403);
    }

    public function test_employee_can_view_my_leaves(): void
    {
        $response = $this->actingAs($this->staffUser)->getJson('/api/hr/leaves/my-leaves');

        $response->assertStatus(200)
            ->assertJson(['success' => true]);
    }

    public function test_employee_can_view_leave_balances(): void
    {
        $this->initBalance(15);

        $response = $this->actingAs($this->owner)->getJson("/api/hr/leaves/employee/{$this->employee->id}/balances");

        $response->assertStatus(200)
            ->assertJson(['success' => true]);
    }

    public function test_cannot_approve_already_approved_leave(): void
    {
        $leaveRequest = HrLeaveRequest::create([
            'tenant_id' => $this->tenant->id,
            'employee_id' => $this->employee->id,
            'leave_type_id' => $this->leaveType->id,
            'start_date' => now()->addDays(5)->format('Y-m-d'),
            'end_date' => now()->addDays(6)->format('Y-m-d'),
            'total_days' => 2,
            'reason' => 'Test',
            'status' => 'approved',
            'reviewed_by' => $this->owner->id,
            'reviewed_at' => now(),
        ]);

        $response = $this->actingAs($this->owner)->postJson("/api/hr/leaves/{$leaveRequest->id}/approve");

        $response->assertStatus(422);
    }

    // ========== HELPERS ==========

    private function createEmployee(User $user): HrEmployee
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
            'employment_type' => 'full_time',
            'employment_status' => 'active',
            'date_hired' => '2025-01-01',
            'basic_salary' => 30000,
            'pay_frequency' => 'semi_monthly',
        ]);
    }

    private function initBalance(float $totalDays): HrLeaveBalance
    {
        return HrLeaveBalance::create([
            'tenant_id' => $this->tenant->id,
            'employee_id' => $this->employee->id,
            'leave_type_id' => $this->leaveType->id,
            'year' => now()->year,
            'total_days' => $totalDays,
            'used_days' => 0,
            'pending_days' => 0,
            'remaining_days' => $totalDays,
            'carried_over_days' => 0,
        ]);
    }
}
