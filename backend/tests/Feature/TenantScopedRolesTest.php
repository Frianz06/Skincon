<?php

namespace Tests\Feature;

use App\Models\Role;
use App\Models\Tenant;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Spatie\Permission\Models\Permission;
use Tests\TestCase;

class TenantScopedRolesTest extends TestCase
{
    use RefreshDatabase;

    protected function setUp(): void
    {
        parent::setUp();
        
        // Seed permissions
        $this->artisan('db:seed', ['--class' => 'RolePermissionSeeder']);
    }

    public function test_tenant_owner_can_create_custom_role(): void
    {
        $tenant = Tenant::factory()->create();
        $owner = User::factory()->create(['tenant_id' => $tenant->id]);
        $owner->assignRole('owner');

        $response = $this->actingAs($owner)->postJson('/api/roles', [
            'name' => 'Receptionist',
            'description' => 'Front desk staff',
            'permissions' => ['appointment.manage.tenant', 'clinic.view.tenant']
        ]);

        $response->assertStatus(201)
            ->assertJsonStructure([
                'success',
                'data' => ['id', 'name', 'description', 'permissions'],
                'message'
            ]);

        $this->assertDatabaseHas('roles', [
            'name' => 'Receptionist',
            'tenant_id' => $tenant->id,
            'is_system_role' => false,
            'description' => 'Front desk staff'
        ]);
    }

    public function test_custom_role_is_scoped_to_tenant(): void
    {
        $tenantA = Tenant::factory()->create(['name' => 'Clinic A']);
        $tenantB = Tenant::factory()->create(['name' => 'Clinic B']);
        
        $ownerA = User::factory()->create(['tenant_id' => $tenantA->id]);
        $ownerB = User::factory()->create(['tenant_id' => $tenantB->id]);
        
        $ownerA->assignRole('owner');
        $ownerB->assignRole('owner');

        // Owner A creates a role
        $this->actingAs($ownerA)->postJson('/api/roles', [
            'name' => 'Custom Role A',
            'permissions' => ['clinic.view.tenant']
        ]);

        // Owner B should not see Owner A's custom role
        $response = $this->actingAs($ownerB)->getJson('/api/roles');
        $roles = collect($response->json('data'));
        
        $customRoles = $roles->where('is_system_role', false);
        $this->assertFalse($customRoles->contains('name', 'Custom Role A'));
        
        // Owner A should see their own custom role
        $response = $this->actingAs($ownerA)->getJson('/api/roles');
        $roles = collect($response->json('data'));
        $this->assertTrue($roles->contains('name', 'Custom Role A'));
    }

    public function test_owner_cannot_assign_restricted_permissions(): void
    {
        $tenant = Tenant::factory()->create();
        $owner = User::factory()->create(['tenant_id' => $tenant->id]);
        $owner->assignRole('owner');

        $response = $this->actingAs($owner)->postJson('/api/roles', [
            'name' => 'Hacker Role',
            'permissions' => ['system.settings.manage', 'user.view.platform', 'clinic.view.tenant']
        ]);

        $response->assertStatus(403)
            ->assertJson([
                'success' => false,
                'message' => 'You cannot assign some of these permissions'
            ]);
    }

    public function test_super_admin_can_create_system_roles(): void
    {
        $superAdmin = User::factory()->create(['access_level' => 0]);
        $superAdmin->assignRole('super_admin');

        $response = $this->actingAs($superAdmin)->postJson('/api/roles', [
            'name' => 'New System Role',
            'description' => 'A new system-wide role',
            'permissions' => ['clinic.view.tenant', 'system.settings.manage']
        ]);

        $response->assertStatus(201);
        
        $this->assertDatabaseHas('roles', [
            'name' => 'New System Role',
            'is_system_role' => true,
            'tenant_id' => null
        ]);
    }

    public function test_owner_can_update_own_custom_role(): void
    {
        $tenant = Tenant::factory()->create();
        $owner = User::factory()->create(['tenant_id' => $tenant->id]);
        $owner->assignRole('owner');

        // Create role
        $role = Role::create([
            'name' => 'Custom Role',
            'tenant_id' => $tenant->id,
            'is_system_role' => false,
            'guard_name' => 'web'
        ]);

        // Update role
        $response = $this->actingAs($owner)->putJson("/api/roles/{$role->id}", [
            'name' => 'Updated Custom Role',
            'description' => 'Updated description',
            'permissions' => ['clinic.view.tenant', 'appointment.manage.tenant']
        ]);

        $response->assertStatus(200)
            ->assertJson([
                'success' => true,
                'data' => [
                    'name' => 'Updated Custom Role',
                    'description' => 'Updated description'
                ]
            ]);
    }

    public function test_owner_cannot_update_another_tenants_role(): void
    {
        $tenantA = Tenant::factory()->create();
        $tenantB = Tenant::factory()->create();
        
        $ownerA = User::factory()->create(['tenant_id' => $tenantA->id]);
        $ownerA->assignRole('owner');

        // Create role for tenant B
        $roleB = Role::create([
            'name' => 'Tenant B Role',
            'tenant_id' => $tenantB->id,
            'is_system_role' => false,
            'guard_name' => 'web'
        ]);

        // Owner A tries to update Tenant B's role
        $response = $this->actingAs($ownerA)->putJson("/api/roles/{$roleB->id}", [
            'name' => 'Hacked Name',
            'permissions' => ['clinic.view.tenant']
        ]);

        $response->assertStatus(403)
            ->assertJson([
                'success' => false,
                'message' => 'Unauthorized to modify this role'
            ]);
    }

    public function test_cannot_delete_system_role(): void
    {
        $superAdmin = User::factory()->create(['access_level' => 0]);
        $superAdmin->assignRole('super_admin');

        // Get a system role (super_admin is guaranteed to exist from seeder)
        $systemRole = Role::where('name', 'super_admin')->first();
        
        $this->assertNotNull($systemRole, 'super_admin role should exist');
        $this->assertTrue($systemRole->is_system_role, 'super_admin should be marked as system role');

        // Even super admin cannot delete system roles
        $response = $this->actingAs($superAdmin)->deleteJson("/api/roles/{$systemRole->id}");

        $response->assertStatus(403)
            ->assertJson([
                'success' => false,
                'message' => 'System roles cannot be deleted'
            ]);
    }

    public function test_cannot_delete_role_with_assigned_users(): void
    {
        $tenant = Tenant::factory()->create();
        $owner = User::factory()->create(['tenant_id' => $tenant->id]);
        $owner->assignRole('owner');

        // Create role owned by this tenant
        $role = Role::create([
            'name' => 'Role With Users',
            'tenant_id' => $tenant->id,
            'is_system_role' => false,
            'guard_name' => 'web'
        ]);

        // Assign role to a user
        $user = User::factory()->create(['tenant_id' => $tenant->id]);
        $user->assignRole($role);

        $response = $this->actingAs($owner)->deleteJson("/api/roles/{$role->id}");

        $response->assertStatus(422)
            ->assertJsonFragment([
                'success' => false
            ]);
    }

    public function test_permissions_endpoint_filters_restricted_for_non_super_admin(): void
    {
        $tenant = Tenant::factory()->create();
        $owner = User::factory()->create(['tenant_id' => $tenant->id]);
        $owner->assignRole('owner');

        $response = $this->actingAs($owner)->getJson('/api/roles/permissions');

        $response->assertStatus(200);
        
        $allPermissions = collect($response->json('data.all'));
        
        // Verify restricted (platform) permissions are not included for tenant users
        $this->assertFalse($allPermissions->contains('name', 'system.settings.manage'));
        $this->assertFalse($allPermissions->contains('name', 'user.view.platform'));
    }

    public function test_super_admin_sees_all_permissions(): void
    {
        $superAdmin = User::factory()->create(['access_level' => 0]);
        $superAdmin->assignRole('super_admin');

        $response = $this->actingAs($superAdmin)->getJson('/api/roles/permissions');

        $response->assertStatus(200);
        
        $allPermissions = collect($response->json('data.all'));
        
        // Super admin should see restricted permissions
        $totalPermissions = Permission::count();
        $this->assertEquals($totalPermissions, $allPermissions->count());
    }

    public function test_roles_list_includes_correct_metadata(): void
    {
        $tenant = Tenant::factory()->create();
        $owner = User::factory()->create(['tenant_id' => $tenant->id]);
        $owner->assignRole('owner');

        // Create a custom role
        $role = Role::create([
            'name' => 'Test Role',
            'description' => 'Test Description',
            'tenant_id' => $tenant->id,
            'is_system_role' => false,
            'guard_name' => 'web'
        ]);
        $role->givePermissionTo(['clinic.view.tenant']);

        $response = $this->actingAs($owner)->getJson('/api/roles');

        $response->assertStatus(200);
        
        $testRole = collect($response->json('data'))->firstWhere('name', 'Test Role');
        
        $this->assertNotNull($testRole);
        $this->assertEquals('Test Description', $testRole['description']);
        $this->assertFalse($testRole['is_system_role']);
        $this->assertEquals($tenant->id, $testRole['tenant_id']);
        $this->assertTrue($testRole['is_editable']);
        $this->assertTrue($testRole['is_deletable']);
        $this->assertIsInt($testRole['permissions_count']);
        $this->assertIsInt($testRole['users_count']);
    }
}
