<?php

namespace Tests\Feature;

use App\Models\Clinic;
use App\Models\Tenant;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Artisan;
use Tests\TestCase;

/**
 * Tenant Controller API Tests
 *
 * Tests for the /api/admin/tenants endpoints used by the frontend
 * TenantSelector and TenantsListView components.
 */
class TenantControllerTest extends TestCase
{
    use RefreshDatabase;

    protected User $superAdmin;
    protected User $owner;
    protected Tenant $tenant;
    protected Clinic $clinic;

    protected function setUp(): void
    {
        parent::setUp();

        // Seed roles and permissions
        Artisan::call('db:seed', ['--class' => 'RolePermissionSeeder']);

        // Create super admin (no tenant)
        $this->superAdmin = User::factory()->create([
            'tenant_id' => null,
            'access_level' => 0,
            'user_type' => 'super_admin',
            'email' => 'admin@dermaapp.com',
            'email_verified_at' => now(),
            'is_approved' => true,
            'approval_status' => 'approved',
            'status' => 'active',
        ]);
        $this->superAdmin->assignRole('super_admin');

        // Create a tenant with clinic
        $this->tenant = Tenant::factory()->create([
            'name' => 'Test Tenant',
            'slug' => 'test-tenant',
            'subscription_plan' => 'premium',
            'is_active' => true,
        ]);

        $this->clinic = Clinic::factory()->create([
            'tenant_id' => $this->tenant->id,
            'name' => 'Test Clinic',
            'setup_status' => 'approved',
            'verified_at' => now(),
        ]);

        // Create owner for the tenant
        $this->owner = User::factory()->create([
            'tenant_id' => $this->tenant->id,
            'user_type' => 'owner',
            'access_level' => 1,
            'email_verified_at' => now(),
            'is_approved' => true,
            'approval_status' => 'approved',
            'status' => 'active',
        ]);
        $this->owner->assignRole('owner');
        $this->clinic->update(['owner_id' => $this->owner->id]);
    }

    // ==================== INDEX (Paginated) ====================

    public function test_super_admin_can_list_tenants_paginated(): void
    {
        Tenant::factory()->count(5)->create();

        $response = $this->actingAs($this->superAdmin)
            ->getJson('/api/admin/tenants');

        $response->assertStatus(200)
            ->assertJsonStructure([
                'success',
                'data',
                'meta' => [
                    'current_page',
                    'last_page',
                    'per_page',
                    'total',
                ],
            ])
            ->assertJson(['success' => true]);

        // Should have 6 tenants total (5 new + 1 from setUp)
        $this->assertGreaterThanOrEqual(6, $response->json('meta.total'));
    }

    public function test_owner_cannot_list_tenants(): void
    {
        $response = $this->actingAs($this->owner)
            ->getJson('/api/admin/tenants');

        $response->assertStatus(403);
    }

    public function test_unauthenticated_user_cannot_list_tenants(): void
    {
        $response = $this->getJson('/api/admin/tenants');

        $response->assertStatus(401);
    }

    public function test_can_filter_tenants_by_subscription_plan(): void
    {
        Tenant::factory()->create(['subscription_plan' => 'basic']);
        Tenant::factory()->create(['subscription_plan' => 'premium']);
        Tenant::factory()->create(['subscription_plan' => 'free']);

        $response = $this->actingAs($this->superAdmin)
            ->getJson('/api/admin/tenants?subscription_plan=premium');

        $response->assertStatus(200);

        // All returned tenants should be premium
        foreach ($response->json('data') as $tenant) {
            $this->assertEquals('premium', $tenant['subscription_plan']);
        }
    }

    public function test_can_filter_tenants_by_status(): void
    {
        Tenant::factory()->create(['is_active' => true, 'name' => 'Active Tenant Test']);
        Tenant::factory()->create(['is_active' => false, 'name' => 'Inactive Tenant Test']);

        $response = $this->actingAs($this->superAdmin)
            ->getJson('/api/admin/tenants?is_active=true');

        $response->assertStatus(200);

        // All returned tenants should be active
        foreach ($response->json('data') as $tenant) {
            $this->assertTrue($tenant['is_active']);
        }
    }

    public function test_can_search_tenants_by_name(): void
    {
        Tenant::factory()->create(['name' => 'Unique Derma Clinic']);
        Tenant::factory()->create(['name' => 'Another Clinic']);

        $response = $this->actingAs($this->superAdmin)
            ->getJson('/api/admin/tenants?search=Unique');

        $response->assertStatus(200);

        // Should find the tenant with "Unique" in name
        $this->assertGreaterThanOrEqual(1, count($response->json('data')));
        $found = false;
        foreach ($response->json('data') as $tenant) {
            if (str_contains($tenant['name'], 'Unique')) {
                $found = true;
                break;
            }
        }
        $this->assertTrue($found, 'Should find tenant with "Unique" in name');
    }

    // ==================== LIST (Unpaginated for Dropdown) ====================

    public function test_super_admin_can_get_tenant_list_for_dropdown(): void
    {
        Tenant::factory()->count(3)->create(['is_active' => true]);

        $response = $this->actingAs($this->superAdmin)
            ->getJson('/api/admin/tenants/list');

        $response->assertStatus(200)
            ->assertJsonStructure([
                'success',
                'data' => [
                    '*' => ['id', 'name', 'slug', 'subscription_plan'],
                ],
            ])
            ->assertJson(['success' => true]);

        // Verify we have active tenants in the response
        $this->assertNotEmpty($response->json('data'));
    }

    // ==================== SHOW ====================

    public function test_super_admin_can_view_single_tenant(): void
    {
        $response = $this->actingAs($this->superAdmin)
            ->getJson("/api/admin/tenants/{$this->tenant->id}");

        $response->assertStatus(200)
            ->assertJsonStructure([
                'success',
                'data' => [
                    'id',
                    'name',
                    'slug',
                    'subscription_plan',
                    'is_active',
                    'clinics_count',
                    'users_count',
                ],
            ])
            ->assertJson([
                'success' => true,
                'data' => [
                    'id' => $this->tenant->id,
                    'name' => 'Test Tenant',
                ],
            ]);
    }

    public function test_viewing_nonexistent_tenant_returns_404(): void
    {
        $response = $this->actingAs($this->superAdmin)
            ->getJson('/api/admin/tenants/99999');

        $response->assertStatus(404);
    }

    // ==================== STORE ====================

    public function test_super_admin_can_create_tenant(): void
    {
        $data = [
            'name' => 'New Tenant',
            'slug' => 'new-tenant',
            'subscription_plan' => 'basic',
        ];

        $response = $this->actingAs($this->superAdmin)
            ->postJson('/api/admin/tenants', $data);

        $response->assertStatus(201)
            ->assertJson([
                'success' => true,
                'message' => 'Tenant created successfully.',
                'data' => [
                    'name' => 'New Tenant',
                    'slug' => 'new-tenant',
                    'subscription_plan' => 'basic',
                    'is_active' => true,
                ],
            ]);

        $this->assertDatabaseHas('tenants', ['name' => 'New Tenant', 'slug' => 'new-tenant']);
    }

    public function test_cannot_create_tenant_with_duplicate_slug(): void
    {
        $data = [
            'name' => 'Another Tenant',
            'slug' => 'test-tenant', // Already exists from setUp
            'subscription_plan' => 'basic',
        ];

        $response = $this->actingAs($this->superAdmin)
            ->postJson('/api/admin/tenants', $data);

        $response->assertStatus(422)
            ->assertJsonValidationErrors(['slug']);
    }

    public function test_cannot_create_tenant_without_required_fields(): void
    {
        $response = $this->actingAs($this->superAdmin)
            ->postJson('/api/admin/tenants', []);

        $response->assertStatus(422)
            ->assertJsonValidationErrors(['name', 'slug', 'subscription_plan']);
    }

    // ==================== UPDATE ====================

    public function test_super_admin_can_update_tenant(): void
    {
        $data = [
            'name' => 'Updated Tenant Name',
            'subscription_plan' => 'enterprise',
        ];

        $response = $this->actingAs($this->superAdmin)
            ->putJson("/api/admin/tenants/{$this->tenant->id}", $data);

        $response->assertStatus(200)
            ->assertJson([
                'success' => true,
                'message' => 'Tenant updated successfully.',
                'data' => [
                    'name' => 'Updated Tenant Name',
                    'subscription_plan' => 'enterprise',
                ],
            ]);

        $this->assertDatabaseHas('tenants', [
            'id' => $this->tenant->id,
            'name' => 'Updated Tenant Name',
        ]);
    }

    public function test_cannot_update_tenant_with_existing_slug(): void
    {
        $anotherTenant = Tenant::factory()->create(['slug' => 'another-slug']);

        $data = [
            'slug' => 'another-slug', // Belongs to another tenant
        ];

        $response = $this->actingAs($this->superAdmin)
            ->putJson("/api/admin/tenants/{$this->tenant->id}", $data);

        $response->assertStatus(422)
            ->assertJsonValidationErrors(['slug']);
    }

    // ==================== DELETE ====================

    public function test_super_admin_can_delete_tenant(): void
    {
        $tenantToDelete = Tenant::factory()->create();

        $response = $this->actingAs($this->superAdmin)
            ->deleteJson("/api/admin/tenants/{$tenantToDelete->id}");

        $response->assertStatus(200)
            ->assertJson([
                'success' => true,
                'message' => 'Tenant deleted successfully.',
            ]);

        $this->assertSoftDeleted('tenants', ['id' => $tenantToDelete->id]);
    }

    // ==================== ACTIVATE/DEACTIVATE ====================

    public function test_super_admin_can_deactivate_tenant(): void
    {
        $response = $this->actingAs($this->superAdmin)
            ->postJson("/api/admin/tenants/{$this->tenant->id}/deactivate");

        $response->assertStatus(200)
            ->assertJson([
                'success' => true,
                'message' => 'Tenant deactivated successfully.',
                'data' => [
                    'is_active' => false,
                ],
            ]);

        $this->assertDatabaseHas('tenants', [
            'id' => $this->tenant->id,
            'is_active' => false,
        ]);
    }

    public function test_super_admin_can_activate_tenant(): void
    {
        // First deactivate
        $this->tenant->update(['is_active' => false]);

        $response = $this->actingAs($this->superAdmin)
            ->postJson("/api/admin/tenants/{$this->tenant->id}/activate");

        $response->assertStatus(200)
            ->assertJson([
                'success' => true,
                'message' => 'Tenant activated successfully.',
                'data' => [
                    'is_active' => true,
                ],
            ]);

        $this->assertDatabaseHas('tenants', [
            'id' => $this->tenant->id,
            'is_active' => true,
        ]);
    }

    // ==================== STATISTICS ====================

    public function test_super_admin_can_get_tenant_statistics(): void
    {
        // Create various tenants with valid subscription plans
        Tenant::factory()->count(3)->create(['is_active' => true, 'subscription_plan' => 'free']);
        Tenant::factory()->count(2)->create(['is_active' => false]);

        $response = $this->actingAs($this->superAdmin)
            ->getJson('/api/admin/tenants/statistics');

        $response->assertStatus(200)
            ->assertJsonStructure([
                'success',
                'data' => [
                    'total',
                    'active',
                    'inactive',
                    'by_plan',
                ],
            ])
            ->assertJson(['success' => true]);

        // Verify counts
        $data = $response->json('data');
        $this->assertGreaterThanOrEqual(1, $data['total']);
        $this->assertIsInt($data['active']);
        $this->assertIsInt($data['inactive']);
        $this->assertIsArray($data['by_plan']);
    }

    // ==================== AUTH/ME TENANT INFO ====================

    public function test_auth_me_returns_tenant_info_for_owner(): void
    {
        $response = $this->actingAs($this->owner)
            ->getJson('/api/auth/me');

        $response->assertStatus(200)
            ->assertJsonStructure([
                'success',
                'data' => [
                    'user' => [
                        'id',
                        'tenant_id',
                        'tenant' => [
                            'id',
                            'name',
                            'slug',
                            'subscription_plan',
                            'is_active',
                        ],
                    ],
                ],
            ]);

        // Verify tenant data is correct
        $this->assertEquals($this->tenant->id, $response->json('data.user.tenant_id'));
        $this->assertEquals($this->tenant->id, $response->json('data.user.tenant.id'));
        $this->assertEquals('Test Tenant', $response->json('data.user.tenant.name'));
    }

    public function test_auth_me_returns_null_tenant_for_super_admin(): void
    {
        $response = $this->actingAs($this->superAdmin)
            ->getJson('/api/auth/me');

        $response->assertStatus(200);

        // Super admin has no tenant
        $this->assertNull($response->json('data.user.tenant_id'));
        $this->assertNull($response->json('data.user.tenant'));
    }
}
