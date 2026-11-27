<?php

namespace Tests\Feature;

use App\Models\Clinic;
use App\Models\HrDepartment;
use App\Models\HrEmployee;
use App\Models\HrLeaveRequest;
use App\Models\HrLeaveType;
use App\Models\HrPayrollRun;
use App\Models\HrPosition;
use App\Models\HrSalaryComponent;
use App\Models\HrTimeEntry;
use App\Models\Tenant;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Artisan;
use Tests\TestCase;

class HrModuleTest extends TestCase
{
    use RefreshDatabase;

    protected Tenant $tenant;
    protected Clinic $clinic;
    protected User $owner;
    protected User $branchManager;
    protected User $superAdmin;
    protected User $staffUser;

    protected function setUp(): void
    {
        parent::setUp();

        Artisan::call('db:seed', ['--class' => 'RolePermissionSeeder']);

        $this->tenant = Tenant::factory()->create();
        $this->clinic = Clinic::factory()->create(['tenant_id' => $this->tenant->id]);

        $this->superAdmin = User::factory()->superAdmin()->create();
        $this->superAdmin->assignRole('platform_admin');

        $this->owner = User::factory()->create([
            'tenant_id' => $this->tenant->id,
            'user_type' => 'owner',
        ]);
        $this->owner->assignRole('owner');

        $this->branchManager = User::factory()->create([
            'tenant_id' => $this->tenant->id,
            'user_type' => 'branch_manager',
        ]);
        $this->branchManager->assignRole('branch_manager');

        $this->staffUser = User::factory()->create([
            'tenant_id' => $this->tenant->id,
            'user_type' => 'staff',
        ]);
        $this->staffUser->assignRole('staff');
    }

    // ========== POSITION TESTS ==========

    public function test_owner_can_create_position(): void
    {
        $dept = HrDepartment::create([
            'tenant_id' => $this->tenant->id,
            'name' => 'Dept',
            'code' => 'DP',
            'is_active' => true,
        ]);

        $response = $this->actingAs($this->owner)->postJson('/api/hr/positions', [
            'title' => 'Manager',
            'code' => 'MGR',
            'department_id' => $dept->id,
            'is_active' => true,
        ]);

        $response->assertStatus(201);
        $this->assertDatabaseHas('hr_positions', ['title' => 'Manager', 'code' => 'MGR']);
    }

    // ========== EMPLOYEE TESTS ==========

    public function test_owner_can_create_employee(): void
    {
        $dept = HrDepartment::create([
            'tenant_id' => $this->tenant->id,
            'name' => 'IT',
            'code' => 'IT',
            'is_active' => true,
        ]);

        $pos = HrPosition::create([
            'tenant_id' => $this->tenant->id,
            'department_id' => $dept->id,
            'title' => 'Dev',
            'code' => 'DEV',
            'is_active' => true,
        ]);

        $newUser = User::factory()->create(['tenant_id' => $this->tenant->id]);

        $response = $this->actingAs($this->owner)->postJson('/api/hr/employees', [
            'user_id' => $newUser->id,
            'department_id' => $dept->id,
            'position_id' => $pos->id,
            'employment_type' => 'full_time',
            'employment_status' => 'active',
            'date_hired' => '2025-01-15',
            'basic_salary' => 25000,
            'pay_frequency' => 'semi_monthly',
        ]);

        $response->assertStatus(201);
        $this->assertDatabaseHas('hr_employees', [
            'user_id' => $newUser->id,
            'basic_salary' => 25000,
        ]);
    }

    public function test_owner_can_get_employee_summary(): void
    {
        $response = $this->actingAs($this->owner)->getJson('/api/hr/employees/summary');

        $response->assertStatus(200)
            ->assertJson(['success' => true]);
    }

    public function test_employee_number_auto_generated(): void
    {
        $dept = HrDepartment::create([
            'tenant_id' => $this->tenant->id,
            'name' => 'HR',
            'code' => 'HR',
            'is_active' => true,
        ]);

        $pos = HrPosition::create([
            'tenant_id' => $this->tenant->id,
            'department_id' => $dept->id,
            'title' => 'Staff',
            'code' => 'STF',
            'is_active' => true,
        ]);

        $newUser = User::factory()->create(['tenant_id' => $this->tenant->id]);

        $employee = HrEmployee::create([
            'tenant_id' => $this->tenant->id,
            'user_id' => $newUser->id,
            'department_id' => $dept->id,
            'position_id' => $pos->id,
            'employment_type' => 'full_time',
            'employment_status' => 'active',
            'date_hired' => '2025-01-01',
            'basic_salary' => 20000,
            'pay_frequency' => 'monthly',
        ]);

        $this->assertNotNull($employee->employee_number);
        $this->assertStringStartsWith('EMP-', $employee->employee_number);
    }

    // ========== ATTENDANCE TESTS ==========

    public function test_employee_can_clock_in(): void
    {
        $this->createEmployeeForUser($this->staffUser);

        $response = $this->actingAs($this->staffUser)->postJson('/api/hr/attendance/clock-in');

        $response->assertSuccessful()
            ->assertJson(['success' => true]);

        $this->assertDatabaseHas('hr_time_entries', [
            'date' => now()->toDateString(),
        ]);
    }

    public function test_employee_cannot_clock_in_twice(): void
    {
        $employee = $this->createEmployeeForUser($this->staffUser);

        HrTimeEntry::create([
            'tenant_id' => $this->tenant->id,
            'employee_id' => $employee->id,
            'date' => now()->toDateString(),
            'clock_in' => now(),
            'status' => 'clocked_in',
        ]);

        $response = $this->actingAs($this->staffUser)->postJson('/api/hr/attendance/clock-in');

        $response->assertStatus(422);
    }

    public function test_employee_can_get_my_status(): void
    {
        $this->createEmployeeForUser($this->staffUser);

        $response = $this->actingAs($this->staffUser)->getJson('/api/hr/attendance/my-status');

        $response->assertStatus(200);
    }

    public function test_admin_can_adjust_attendance(): void
    {
        $employee = $this->createEmployeeForUser($this->staffUser);

        $entry = HrTimeEntry::create([
            'tenant_id' => $this->tenant->id,
            'employee_id' => $employee->id,
            'date' => now()->toDateString(),
            'clock_in' => now()->subHours(8),
            'clock_out' => now(),
            'status' => 'clocked_out',
            'total_hours' => 8,
        ]);

        $response = $this->actingAs($this->owner)->putJson("/api/hr/attendance/{$entry->id}/adjust", [
            'adjusted_clock_in' => now()->subHours(9)->format('Y-m-d H:i:s'),
            'adjusted_clock_out' => now()->format('Y-m-d H:i:s'),
            'status' => 'adjusted',
            'adjustment_reason' => 'Correcting clock-in time',
        ]);

        $response->assertStatus(200);
    }

    // ========== LEAVE TESTS ==========

    public function test_owner_can_create_leave_type(): void
    {
        $response = $this->actingAs($this->owner)->postJson('/api/hr/leave-types', [
            'name' => 'Special Leave',
            'code' => 'SPCL',
            'default_days_per_year' => 15,
            'is_paid' => true,
            'is_active' => true,
        ]);

        $response->assertStatus(201);
        $this->assertDatabaseHas('hr_leave_types', ['name' => 'Special Leave', 'code' => 'SPCL']);
    }

    public function test_employee_can_request_leave(): void
    {
        $employee = $this->createEmployeeForUser($this->staffUser);

        $leaveType = HrLeaveType::create([
            'tenant_id' => $this->tenant->id,
            'name' => 'Test Leave',
            'code' => 'TST_' . uniqid(),
            'default_days' => 10,
            'is_paid' => true,
            'is_active' => true,
        ]);

        // Initialize balance
        $employee->leaveBalances()->create([
            'tenant_id' => $this->tenant->id,
            'leave_type_id' => $leaveType->id,
            'year' => now()->year,
            'total_days' => 10,
            'used_days' => 0,
            'pending_days' => 0,
            'remaining_days' => 10,
        ]);

        $response = $this->actingAs($this->staffUser)->postJson('/api/hr/leaves', [
            'leave_type_id' => $leaveType->id,
            'start_date' => now()->addDays(5)->format('Y-m-d'),
            'end_date' => now()->addDays(6)->format('Y-m-d'),
            'reason' => 'Personal matter',
        ]);

        $response->assertStatus(201);
    }

    public function test_owner_can_approve_leave(): void
    {
        $employee = $this->createEmployeeForUser($this->staffUser);

        $leaveType = HrLeaveType::create([
            'tenant_id' => $this->tenant->id,
            'name' => 'VL Test',
            'code' => 'VLT_' . uniqid(),
            'default_days' => 15,
            'is_paid' => true,
            'is_active' => true,
        ]);

        $leaveRequest = HrLeaveRequest::create([
            'tenant_id' => $this->tenant->id,
            'employee_id' => $employee->id,
            'leave_type_id' => $leaveType->id,
            'start_date' => now()->addDays(5)->format('Y-m-d'),
            'end_date' => now()->addDays(6)->format('Y-m-d'),
            'total_days' => 2,
            'reason' => 'Test',
            'status' => 'pending',
        ]);

        $response = $this->actingAs($this->owner)->postJson("/api/hr/leaves/{$leaveRequest->id}/approve");

        $response->assertStatus(200);
        $this->assertDatabaseHas('hr_leave_requests', ['id' => $leaveRequest->id, 'status' => 'approved']);
    }

    // ========== SALARY COMPONENT TESTS ==========

    public function test_owner_can_create_salary_component(): void
    {
        // Use a code that isn't seeded by TenantObserver's default components.
        $response = $this->actingAs($this->owner)->postJson('/api/hr/salary-components', [
            'name' => 'Custom Allowance',
            'code' => 'CUSTOM_ALLOW',
            'type' => 'earning',
            'category' => 'allowance',
            'computation_type' => 'fixed',
            'default_amount' => 1500,
            'is_mandatory' => false,
            'is_active' => true,
        ]);

        $response->assertStatus(201);
        $this->assertDatabaseHas('hr_salary_components', ['name' => 'Custom Allowance', 'code' => 'CUSTOM_ALLOW']);
    }

    // ========== PAYROLL TESTS ==========

    public function test_owner_can_create_payroll_run(): void
    {
        $response = $this->actingAs($this->owner)->postJson('/api/hr/payroll', [
            'period_start' => '2026-01-01',
            'period_end' => '2026-01-15',
            'pay_date' => '2026-01-20',
            'pay_frequency' => 'semi_monthly',
            'cutoff_number' => 1,
        ]);

        $response->assertStatus(201);
        $this->assertDatabaseHas('hr_payroll_runs', [
            'status' => 'draft',
        ]);
    }

    public function test_payroll_number_auto_generated(): void
    {
        $payroll = HrPayrollRun::create([
            'tenant_id' => $this->tenant->id,
            'period_start' => '2026-01-01',
            'period_end' => '2026-01-15',
            'pay_date' => '2026-01-20',
            'status' => 'draft',
            'created_by' => $this->owner->id,
        ]);

        $this->assertNotNull($payroll->payroll_number);
        $this->assertStringStartsWith('PR-', $payroll->payroll_number);
    }

    public function test_only_draft_payroll_can_be_deleted(): void
    {
        $payroll = HrPayrollRun::create([
            'tenant_id' => $this->tenant->id,
            'period_start' => '2026-01-01',
            'period_end' => '2026-01-15',
            'pay_date' => '2026-01-20',
            'status' => 'approved',
            'created_by' => $this->owner->id,
        ]);

        $response = $this->actingAs($this->owner)->deleteJson("/api/hr/payroll/{$payroll->id}");

        // Should return 400 or 422 (not allowed to delete non-draft)
        $this->assertTrue(in_array($response->status(), [400, 422]));
    }

    public function test_staff_cannot_access_payroll(): void
    {
        $response = $this->actingAs($this->staffUser)->getJson('/api/hr/payroll');

        $response->assertStatus(403);
    }

    // ========== CROSS-TENANT ISOLATION ==========

    public function test_cannot_access_other_tenant_employees(): void
    {
        $otherTenant = Tenant::factory()->create();
        $otherUser = User::factory()->create(['tenant_id' => $otherTenant->id]);
        $otherDept = HrDepartment::create([
            'tenant_id' => $otherTenant->id,
            'name' => 'Other Dept',
            'code' => 'OD',
            'is_active' => true,
        ]);
        $otherPos = HrPosition::create([
            'tenant_id' => $otherTenant->id,
            'department_id' => $otherDept->id,
            'title' => 'Other Pos',
            'code' => 'OP',
            'is_active' => true,
        ]);
        $otherEmployee = HrEmployee::create([
            'tenant_id' => $otherTenant->id,
            'user_id' => $otherUser->id,
            'department_id' => $otherDept->id,
            'position_id' => $otherPos->id,
            'employment_type' => 'full_time',
            'employment_status' => 'active',
            'date_hired' => '2025-01-01',
            'basic_salary' => 20000,
            'pay_frequency' => 'monthly',
        ]);

        $response = $this->actingAs($this->owner)->getJson("/api/hr/employees/{$otherEmployee->id}");

        // Should return 404 or 403 since it's not in the owner's tenant
        $this->assertTrue(in_array($response->status(), [403, 404]));
    }

    // ========== HELPERS ==========

    private function createEmployeeForUser(User $user): HrEmployee
    {
        $dept = HrDepartment::create([
            'tenant_id' => $this->tenant->id,
            'name' => 'General ' . uniqid(),
            'code' => 'G' . strtoupper(substr(uniqid(), -3)),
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
            'basic_salary' => 20000,
            'pay_frequency' => 'semi_monthly',
        ]);
    }
}
