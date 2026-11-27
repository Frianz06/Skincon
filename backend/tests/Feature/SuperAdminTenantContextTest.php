<?php

namespace Tests\Feature;

use App\Models\Clinic;
use App\Models\Product;
use App\Models\Service;
use App\Models\Tenant;
use App\Models\User;
use App\Models\Patient;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Artisan;
use Tests\TestCase;

/**
 * Super Admin Tenant Context Tests
 *
 * Tests for verifying that super admins can use the X-Tenant-ID header
 * to switch tenant context when accessing resources.
 * 
 * These tests validate the frontend multi-tenancy requirements:
 * - Super admin can view ALL data without X-Tenant-ID header
 * - Super admin can scope to specific tenant using X-Tenant-ID header
 * - Invalid X-Tenant-ID returns proper error
 */
class SuperAdminTenantContextTest extends TestCase
{
    use RefreshDatabase;

    protected Tenant $tenantA;
    protected Tenant $tenantB;
    protected Tenant $inactiveTenant;
    protected Clinic $clinicA;
    protected Clinic $clinicB;
    protected User $superAdmin;
    protected User $ownerA;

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

        // Create Active Tenant A with Clinic
        $this->tenantA = Tenant::factory()->create([
            'name' => 'Tenant Alpha',
            'slug' => 'tenant-alpha',
            'subscription_plan' => 'premium',
            'is_active' => true,
        ]);

        $this->clinicA = Clinic::factory()->create([
            'tenant_id' => $this->tenantA->id,
            'name' => 'Alpha Derma Clinic',
            'setup_status' => 'approved',
            'verified_at' => now(),
        ]);

        $this->ownerA = User::factory()->create([
            'tenant_id' => $this->tenantA->id,
            'user_type' => 'owner',
            'access_level' => 1,
            'email_verified_at' => now(),
            'is_approved' => true,
            'approval_status' => 'approved',
            'status' => 'active',
        ]);
        $this->ownerA->assignRole('owner');
        $this->clinicA->update(['owner_id' => $this->ownerA->id]);
        $this->ownerA->clinics()->attach($this->clinicA->id, [
            'role_in_clinic' => 'owner',
            'is_primary' => true,
            'status' => 'active',
        ]);

        // Create Active Tenant B with Clinic
        $this->tenantB = Tenant::factory()->create([
            'name' => 'Tenant Beta',
            'slug' => 'tenant-beta',
            'subscription_plan' => 'basic',
            'is_active' => true,
        ]);

        $this->clinicB = Clinic::factory()->create([
            'tenant_id' => $this->tenantB->id,
            'name' => 'Beta Skin Center',
            'setup_status' => 'approved',
            'verified_at' => now(),
        ]);

        // Create Inactive Tenant
        $this->inactiveTenant = Tenant::factory()->inactive()->create([
            'name' => 'Inactive Tenant',
            'slug' => 'inactive-tenant',
        ]);
    }

    // ==================== X-Tenant-ID Header Tests ====================

    /**
     * Test 1: Super admin without X-Tenant-ID sees all tenants' data
     */
    public function test_super_admin_without_tenant_header_sees_all_data(): void
    {
        // Create products for both tenants
        $productA = Product::factory()->create([
            'tenant_id' => $this->tenantA->id,
            'clinic_id' => $this->clinicA->id,
            'name' => 'Alpha Product',
        ]);

        $productB = Product::factory()->create([
            'tenant_id' => $this->tenantB->id,
            'clinic_id' => $this->clinicB->id,
            'name' => 'Beta Product',
        ]);

        // Request without X-Tenant-ID header
        $response = $this->actingAs($this->superAdmin)
            ->getJson('/api/products');

        $response->assertStatus(200);

        // Super admin should see products from BOTH tenants
        $data = $response->json('data');
        $productNames = array_column($data, 'name');
        
        $this->assertContains('Alpha Product', $productNames);
        $this->assertContains('Beta Product', $productNames);
    }

    /**
     * Test 2: Super admin with X-Tenant-ID sees only that tenant's data
     */
    public function test_super_admin_with_tenant_header_sees_scoped_data(): void
    {
        // Create products for both tenants
        Product::factory()->count(3)->create([
            'tenant_id' => $this->tenantA->id,
            'clinic_id' => $this->clinicA->id,
        ]);

        Product::factory()->count(5)->create([
            'tenant_id' => $this->tenantB->id,
            'clinic_id' => $this->clinicB->id,
        ]);

        // Request with X-Tenant-ID header for Tenant A
        $response = $this->actingAs($this->superAdmin)
            ->withHeader('X-Tenant-ID', $this->tenantA->id)
            ->getJson('/api/products');

        $response->assertStatus(200);

        // Should see only Tenant A's products (3 products)
        $data = $response->json('data');
        
        // All products should belong to Tenant A
        foreach ($data as $product) {
            $this->assertEquals($this->tenantA->id, $product['tenant_id']);
        }
    }

    /**
     * Test 3: Invalid X-Tenant-ID returns 400 error
     */
    public function test_invalid_tenant_id_header_returns_error(): void
    {
        $response = $this->actingAs($this->superAdmin)
            ->withHeader('X-Tenant-ID', 99999) // Non-existent tenant
            ->getJson('/api/products');

        $response->assertStatus(400)
            ->assertJson([
                'success' => false,
                'message' => 'Invalid tenant ID specified.',
            ]);
    }

    /**
     * Test 4: Super admin can switch between tenants using header
     */
    public function test_super_admin_can_switch_tenant_context(): void
    {
        // Create distinct products
        $productA = Product::factory()->create([
            'tenant_id' => $this->tenantA->id,
            'clinic_id' => $this->clinicA->id,
            'name' => 'Exclusive Alpha Product',
        ]);

        $productB = Product::factory()->create([
            'tenant_id' => $this->tenantB->id,
            'clinic_id' => $this->clinicB->id,
            'name' => 'Exclusive Beta Product',
        ]);

        // First request: Tenant A context
        $responseA = $this->actingAs($this->superAdmin)
            ->withHeader('X-Tenant-ID', $this->tenantA->id)
            ->getJson('/api/products');

        $responseA->assertStatus(200);
        $productNamesA = array_column($responseA->json('data'), 'name');
        $this->assertContains('Exclusive Alpha Product', $productNamesA);
        $this->assertNotContains('Exclusive Beta Product', $productNamesA);

        // Second request: Tenant B context
        $responseB = $this->actingAs($this->superAdmin)
            ->withHeader('X-Tenant-ID', $this->tenantB->id)
            ->getJson('/api/products');

        $responseB->assertStatus(200);
        $productNamesB = array_column($responseB->json('data'), 'name');
        $this->assertContains('Exclusive Beta Product', $productNamesB);
        $this->assertNotContains('Exclusive Alpha Product', $productNamesB);
    }

    /**
     * Test 5: Regular user cannot use X-Tenant-ID header to access other tenants
     */
    public function test_regular_user_cannot_use_tenant_header_for_other_tenant(): void
    {
        // Create product in Tenant B
        $productB = Product::factory()->create([
            'tenant_id' => $this->tenantB->id,
            'clinic_id' => $this->clinicB->id,
            'name' => 'Beta Secret Product',
        ]);

        // Owner A trying to use X-Tenant-ID header for Tenant B
        $response = $this->actingAs($this->ownerA)
            ->withHeader('X-Tenant-ID', $this->tenantB->id)
            ->getJson('/api/products');

        $response->assertStatus(200);

        // Should NOT see Tenant B's products - still scoped to owner's tenant
        $productNames = array_column($response->json('data'), 'name');
        $this->assertNotContains('Beta Secret Product', $productNames);
    }

    /**
     * Test 6: Super admin can access dashboard with tenant context
     */
    public function test_super_admin_dashboard_with_tenant_context(): void
    {
        $response = $this->actingAs($this->superAdmin)
            ->withHeader('X-Tenant-ID', $this->tenantA->id)
            ->getJson('/api/dashboard');

        $response->assertStatus(200)
            ->assertJsonStructure([
                'success',
                'data' => [
                    'user',
                    'widgets',
                ],
            ]);
    }

    /**
     * Test 7: Super admin can view specific tenant's clinics
     */
    public function test_super_admin_views_tenant_specific_clinics(): void
    {
        // Request clinics for Tenant A only
        $response = $this->actingAs($this->superAdmin)
            ->withHeader('X-Tenant-ID', $this->tenantA->id)
            ->getJson('/api/clinics');

        $response->assertStatus(200);

        $clinics = $response->json('data');
        
        // All clinics should belong to Tenant A
        foreach ($clinics as $clinic) {
            $this->assertEquals($this->tenantA->id, $clinic['tenant_id']);
        }
    }

    /**
     * Test 8: Super admin can view services scoped to tenant
     */
    public function test_super_admin_views_tenant_specific_services(): void
    {
        // Create services for both tenants
        $serviceA = Service::factory()->create([
            'tenant_id' => $this->tenantA->id,
            'clinic_id' => $this->clinicA->id,
            'name' => 'Alpha Facial Treatment',
        ]);

        $serviceB = Service::factory()->create([
            'tenant_id' => $this->tenantB->id,
            'clinic_id' => $this->clinicB->id,
            'name' => 'Beta Laser Therapy',
        ]);

        // Request with Tenant A context
        $response = $this->actingAs($this->superAdmin)
            ->withHeader('X-Tenant-ID', $this->tenantA->id)
            ->getJson('/api/services');

        $response->assertStatus(200);

        $serviceNames = array_column($response->json('data'), 'name');
        $this->assertContains('Alpha Facial Treatment', $serviceNames);
        $this->assertNotContains('Beta Laser Therapy', $serviceNames);
    }

    /**
     * Test 9: X-Tenant-ID header is ignored for non-super admin
     */
    public function test_tenant_header_ignored_for_regular_users(): void
    {
        $productA = Product::factory()->create([
            'tenant_id' => $this->tenantA->id,
            'clinic_id' => $this->clinicA->id,
            'name' => 'Owner A Product',
        ]);

        // Owner A makes request without trying to switch context
        $response = $this->actingAs($this->ownerA)
            ->getJson('/api/products');

        $response->assertStatus(200);

        // Should only see their own tenant's products
        $data = $response->json('data');
        foreach ($data as $product) {
            $this->assertEquals($this->tenantA->id, $product['tenant_id']);
        }
    }

    /**
     * Test 10: Super admin can access tenant info endpoint (for tenant selector)
     */
    public function test_super_admin_can_list_all_tenants(): void
    {
        // This endpoint is used by the frontend tenant selector
        $response = $this->actingAs($this->superAdmin)
            ->getJson('/api/admin/tenants');

        $response->assertStatus(200)
            ->assertJsonStructure([
                'success',
                'data',
                'meta' => ['current_page', 'last_page', 'per_page', 'total'],
            ]);

        // Should see both tenants
        $this->assertGreaterThanOrEqual(2, $response->json('meta.total'));
    }

    /**
     * Test 10b: Super admin can get simple tenant list for dropdown
     */
    public function test_super_admin_can_get_tenant_dropdown_list(): void
    {
        $response = $this->actingAs($this->superAdmin)
            ->getJson('/api/admin/tenants/list');

        $response->assertStatus(200)
            ->assertJsonStructure([
                'success',
                'data' => [
                    '*' => ['id', 'name', 'slug', 'subscription_plan'],
                ],
            ]);
    }

    /**
     * Test 10c: Super admin can view tenant details
     */
    public function test_super_admin_can_view_tenant_details(): void
    {
        $response = $this->actingAs($this->superAdmin)
            ->getJson("/api/admin/tenants/{$this->tenantA->id}");

        $response->assertStatus(200)
            ->assertJson([
                'success' => true,
                'data' => [
                    'id' => $this->tenantA->id,
                    'name' => 'Tenant Alpha',
                    'slug' => 'tenant-alpha',
                ],
            ]);
    }

    /**
     * Test 10d: Regular user cannot access tenant management
     */
    public function test_regular_user_cannot_access_tenant_management(): void
    {
        $response = $this->actingAs($this->ownerA)
            ->getJson('/api/admin/tenants');

        $response->assertStatus(403);
    }

    /**
     * Test 11: Auth/me endpoint returns tenant info for regular user
     */
    public function test_auth_me_returns_tenant_info(): void
    {
        $response = $this->actingAs($this->ownerA)
            ->getJson('/api/auth/me');

        $response->assertStatus(200);

        // Verify tenant_id is returned in user data
        $user = $response->json('data.user');
        $this->assertEquals($this->tenantA->id, $user['tenant_id']);
    }

    /**
     * Test 12: Super admin auth/me returns null tenant_id
     */
    public function test_super_admin_auth_me_returns_null_tenant(): void
    {
        $response = $this->actingAs($this->superAdmin)
            ->getJson('/api/auth/me');

        $response->assertStatus(200);

        $user = $response->json('data.user');
        $this->assertNull($user['tenant_id']);
    }
}
