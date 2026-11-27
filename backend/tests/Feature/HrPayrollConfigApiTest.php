<?php

namespace Tests\Feature;

use App\Models\HrPayrollConfig;
use App\Models\Tenant;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Artisan;
use Tests\TestCase;

class HrPayrollConfigApiTest extends TestCase
{
    use RefreshDatabase;

    protected Tenant $tenant;
    protected User $owner;
    protected User $staffUser;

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

    public function test_owner_can_view_payroll_config(): void
    {
        // Ensure a config exists for the tenant
        HrPayrollConfig::getForTenant($this->tenant->id);

        $response = $this->actingAs($this->owner)->getJson('/api/hr/payroll-config');

        $response->assertStatus(200)
            ->assertJsonStructure([
                'success',
                'data' => [
                    'grace_period_minutes',
                    'late_deduction_type',
                    'ot_regular_multiplier',
                ],
            ])
            ->assertJsonPath('success', true);
    }

    public function test_owner_can_update_payroll_config(): void
    {
        HrPayrollConfig::getForTenant($this->tenant->id);

        $response = $this->actingAs($this->owner)->putJson('/api/hr/payroll-config', [
            'grace_period_minutes' => 30,
            'late_deduction_type' => 'fixed',
            'late_deduction_rate' => 50.00,
            'ot_regular_multiplier' => 1.50,
            'minimum_ot_minutes' => 60,
        ]);

        $response->assertStatus(200)
            ->assertJsonStructure(['success', 'data', 'message'])
            ->assertJsonPath('success', true)
            ->assertJsonPath('data.grace_period_minutes', 30)
            ->assertJsonPath('data.late_deduction_type', 'fixed');

        $this->assertDatabaseHas('hr_payroll_configs', [
            'tenant_id' => $this->tenant->id,
            'grace_period_minutes' => 30,
            'late_deduction_type' => 'fixed',
        ]);
    }

    public function test_staff_cannot_update_payroll_config(): void
    {
        HrPayrollConfig::getForTenant($this->tenant->id);

        $response = $this->actingAs($this->staffUser)->putJson('/api/hr/payroll-config', [
            'grace_period_minutes' => 60,
        ]);

        $response->assertStatus(403)
            ->assertJsonPath('success', false);
    }
}
