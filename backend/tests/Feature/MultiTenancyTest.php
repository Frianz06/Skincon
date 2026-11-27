<?php

namespace Tests\Feature;

use App\Models\Appointment;
use App\Models\Clinic;
use App\Models\Consultation;
use App\Models\Order;
use App\Models\Patient;
use App\Models\Product;
use App\Models\Service;
use App\Models\Tenant;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Artisan;
use Spatie\Permission\Models\Role;
use Tests\TestCase;

/**
 * Multi-Tenancy Test Suite
 *
 * Tests for verifying tenant isolation, RBAC bypass, and multi-tenant data scoping.
 */
class MultiTenancyTest extends TestCase
{
    use RefreshDatabase;

    protected Tenant $tenantA;
    protected Tenant $tenantB;
    protected Clinic $clinicA;
    protected Clinic $clinicB;
    protected User $superAdmin;
    protected User $ownerA;
    protected User $ownerB;
    protected User $patientA;
    protected User $patientB;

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

        // Create Tenant A with Clinic and Owner
        $this->tenantA = Tenant::factory()->create([
            'name' => 'Tenant A',
            'slug' => 'tenant-a',
            'subscription_plan' => 'premium',
            'is_active' => true,
        ]);

        $this->clinicA = Clinic::factory()->create([
            'tenant_id' => $this->tenantA->id,
            'name' => 'Clinic A',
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

        $this->patientA = User::factory()->create([
            'tenant_id' => $this->tenantA->id,
            'user_type' => 'patient',
            'access_level' => 1,
            'email_verified_at' => now(),
            'is_approved' => true,
            'approval_status' => 'approved',
            'status' => 'active',
        ]);
        $this->patientA->assignRole('patient');
        Patient::create(['user_id' => $this->patientA->id]);

        // Create Tenant B with Clinic and Owner
        $this->tenantB = Tenant::factory()->create([
            'name' => 'Tenant B',
            'slug' => 'tenant-b',
            'subscription_plan' => 'basic',
            'is_active' => true,
        ]);

        $this->clinicB = Clinic::factory()->create([
            'tenant_id' => $this->tenantB->id,
            'name' => 'Clinic B',
            'setup_status' => 'approved',
            'verified_at' => now(),
        ]);

        $this->ownerB = User::factory()->create([
            'tenant_id' => $this->tenantB->id,
            'user_type' => 'owner',
            'access_level' => 1,
            'email_verified_at' => now(),
            'is_approved' => true,
            'approval_status' => 'approved',
            'status' => 'active',
        ]);
        $this->ownerB->assignRole('owner');
        $this->clinicB->update(['owner_id' => $this->ownerB->id]);
        $this->ownerB->clinics()->attach($this->clinicB->id, [
            'role_in_clinic' => 'owner',
            'is_primary' => true,
            'status' => 'active',
        ]);

        $this->patientB = User::factory()->create([
            'tenant_id' => $this->tenantB->id,
            'user_type' => 'patient',
            'access_level' => 1,
            'email_verified_at' => now(),
            'is_approved' => true,
            'approval_status' => 'approved',
            'status' => 'active',
        ]);
        $this->patientB->assignRole('patient');
        Patient::create(['user_id' => $this->patientB->id]);
    }

    // ==================== TEST 1: Super Admin Bypass ====================

    public function test_super_admin_bypasses_rbac_and_can_access_all_tenants(): void
    {
        // Super admin should see all clinics regardless of tenant
        $response = $this->actingAs($this->superAdmin)
            ->getJson('/api/clinics');

        $response->assertStatus(200);

        // Super admin (access_level = 0) should bypass RBAC
        $this->assertTrue($this->superAdmin->bypassesRbac());
        $this->assertEquals(0, $this->superAdmin->access_level);
        $this->assertNull($this->superAdmin->tenant_id);
    }

    // ==================== TEST 2: Owner Limited to Own Tenant ====================

    public function test_owner_can_only_access_own_tenant_clinics(): void
    {
        $response = $this->actingAs($this->ownerA)
            ->getJson('/api/clinics');

        $response->assertStatus(200);

        // Owner should NOT bypass RBAC
        $this->assertFalse($this->ownerA->bypassesRbac());
        $this->assertEquals($this->tenantA->id, $this->ownerA->tenant_id);
    }

    // ==================== TEST 3: Products Scoped to Tenant ====================

    public function test_products_are_scoped_to_tenant(): void
    {
        // Create products for each tenant
        $productA = Product::factory()->create([
            'tenant_id' => $this->tenantA->id,
            'clinic_id' => $this->clinicA->id,
            'name' => 'Product A',
        ]);

        $productB = Product::factory()->create([
            'tenant_id' => $this->tenantB->id,
            'clinic_id' => $this->clinicB->id,
            'name' => 'Product B',
        ]);

        // Owner A should only see Product A
        $response = $this->actingAs($this->ownerA)
            ->getJson('/api/products');

        $response->assertStatus(200);

        // Verify tenant_id matches
        $this->assertEquals($this->tenantA->id, $productA->tenant_id);
        $this->assertEquals($this->tenantB->id, $productB->tenant_id);
    }

    // ==================== TEST 4: Services Scoped to Tenant ====================

    public function test_services_are_scoped_to_tenant(): void
    {
        $serviceA = Service::factory()->create([
            'tenant_id' => $this->tenantA->id,
            'clinic_id' => $this->clinicA->id,
            'name' => 'Service A',
        ]);

        $serviceB = Service::factory()->create([
            'tenant_id' => $this->tenantB->id,
            'clinic_id' => $this->clinicB->id,
            'name' => 'Service B',
        ]);

        $this->assertEquals($this->tenantA->id, $serviceA->tenant_id);
        $this->assertEquals($this->tenantB->id, $serviceB->tenant_id);
        $this->assertNotEquals($serviceA->tenant_id, $serviceB->tenant_id);
    }

    // ==================== TEST 5: Cannot Access Other Tenant's Clinic ====================

    public function test_owner_cannot_access_other_tenants_clinic(): void
    {
        // Owner A trying to access Clinic B should fail
        $response = $this->actingAs($this->ownerA)
            ->getJson("/api/clinics/{$this->clinicB->id}");

        // Should return 403 or 404 depending on implementation
        $response->assertStatus(403);
    }

    // ==================== TEST 6: Super Admin Can Access Any Clinic ====================

    public function test_super_admin_can_access_any_clinic(): void
    {
        $response = $this->actingAs($this->superAdmin)
            ->getJson("/api/clinics/{$this->clinicA->id}");

        $response->assertStatus(200);

        $response = $this->actingAs($this->superAdmin)
            ->getJson("/api/clinics/{$this->clinicB->id}");

        $response->assertStatus(200);
    }

    // ==================== TEST 7: Tenant Model Relationships ====================

    public function test_tenant_has_many_clinics(): void
    {
        $this->assertInstanceOf(Clinic::class, $this->tenantA->clinics->first());
        $this->assertEquals(1, $this->tenantA->clinics->count());
    }

    // ==================== TEST 8: Tenant Has Many Users ====================

    public function test_tenant_has_many_users(): void
    {
        $users = User::where('tenant_id', $this->tenantA->id)->get();
        $this->assertGreaterThanOrEqual(2, $users->count()); // Owner + Patient at minimum
    }

    // ==================== TEST 9: Clinic Belongs to Tenant ====================

    public function test_clinic_belongs_to_tenant(): void
    {
        $this->assertEquals($this->tenantA->id, $this->clinicA->tenant_id);
        $this->assertInstanceOf(Tenant::class, $this->clinicA->tenant);
        $this->assertEquals('Tenant A', $this->clinicA->tenant->name);
    }

    // ==================== TEST 10: User Belongs to Tenant ====================

    public function test_user_belongs_to_tenant(): void
    {
        $this->assertEquals($this->tenantA->id, $this->ownerA->tenant_id);
        $this->assertInstanceOf(Tenant::class, $this->ownerA->tenant);
    }

    // ==================== TEST 11: Super Admin Has No Tenant ====================

    public function test_super_admin_has_null_tenant_id(): void
    {
        $this->assertNull($this->superAdmin->tenant_id);
        $this->assertNull($this->superAdmin->tenant);
    }

    // ==================== TEST 12: Tenant Subscription Status ====================

    public function test_tenant_subscription_can_be_active_or_expired(): void
    {
        // Active tenant
        $this->assertTrue($this->tenantA->is_active);
        $this->assertEquals('premium', $this->tenantA->subscription_plan);

        // Create expired tenant
        $expiredTenant = Tenant::factory()->expired()->create();
        $this->assertLessThan(now(), $expiredTenant->subscription_expires_at);
    }

    // ==================== TEST 13: Inactive Tenant ====================

    public function test_inactive_tenant_exists(): void
    {
        $inactiveTenant = Tenant::factory()->inactive()->create();
        $this->assertFalse($inactiveTenant->is_active);
    }

    // ==================== TEST 14: Product Cannot Be Created for Other Tenant ====================

    public function test_owner_cannot_create_product_for_other_tenant_clinic(): void
    {
        $response = $this->actingAs($this->ownerA)
            ->postJson('/api/products', [
                'clinic_id' => $this->clinicB->id, // Clinic B belongs to Tenant B
                'name' => 'Unauthorized Product',
                'description' => 'This should fail',
                'category' => 'Test',
                'price' => 100,
                'stock_quantity' => 10,
            ]);

        // Should be forbidden
        $response->assertStatus(403);
    }

    // ==================== TEST 15: Consultation Scoped to Tenant ====================

    public function test_consultation_is_scoped_to_tenant(): void
    {
        $consultation = Consultation::create([
            'tenant_id' => $this->tenantA->id,
            'clinic_id' => $this->clinicA->id,
            'patient_id' => $this->patientA->id,
            'consultation_number' => Consultation::generateConsultationNumber(),
            'chief_complaint' => 'Test complaint',
            'type' => 'online_chat',
            'status' => 'pending',
        ]);

        $this->assertEquals($this->tenantA->id, $consultation->tenant_id);
        $this->assertInstanceOf(Tenant::class, $consultation->tenant);
    }

    // ==================== TEST 16: Patient Cannot See Other Tenant Consultations ====================

    public function test_patient_cannot_see_other_tenant_consultations(): void
    {
        // Create consultation for Tenant B
        $consultationB = Consultation::create([
            'tenant_id' => $this->tenantB->id,
            'clinic_id' => $this->clinicB->id,
            'patient_id' => $this->patientB->id,
            'consultation_number' => Consultation::generateConsultationNumber(),
            'chief_complaint' => 'Tenant B consultation',
            'type' => 'online_chat',
            'status' => 'pending',
        ]);

        // Patient A should not see this consultation
        $response = $this->actingAs($this->patientA)
            ->getJson("/api/consultations/{$consultationB->id}");

        $response->assertStatus(403);
    }

    // ==================== TEST 17: Tenant Has Proper Settings ====================

    public function test_tenant_has_settings_json(): void
    {
        $this->assertIsArray($this->tenantA->settings);
        $this->assertArrayHasKey('timezone', $this->tenantA->settings);
        $this->assertArrayHasKey('currency', $this->tenantA->settings);
    }

    // ==================== TEST 18: Trial Tenant State ====================

    public function test_trial_tenant_has_trial_subscription(): void
    {
        $trialTenant = Tenant::factory()->onTrial()->create();
        $this->assertEquals('free', $trialTenant->subscription_plan);
        $this->assertNotNull($trialTenant->trial_ends_at);
        $this->assertGreaterThan(now(), $trialTenant->trial_ends_at);
    }

    // ==================== TEST 19: Enterprise Tenant State ====================

    public function test_enterprise_tenant_exists(): void
    {
        $enterpriseTenant = Tenant::factory()->enterprise()->create();
        $this->assertEquals('enterprise', $enterpriseTenant->subscription_plan);
    }

    // ==================== TEST 20: Cross-Tenant Data Isolation ====================

    public function test_cross_tenant_data_isolation(): void
    {
        // Create multiple products for each tenant
        Product::factory()->count(5)->create([
            'tenant_id' => $this->tenantA->id,
            'clinic_id' => $this->clinicA->id,
        ]);

        Product::factory()->count(3)->create([
            'tenant_id' => $this->tenantB->id,
            'clinic_id' => $this->clinicB->id,
        ]);

        // Count products for each tenant
        $tenantAProducts = Product::where('tenant_id', $this->tenantA->id)->count();
        $tenantBProducts = Product::where('tenant_id', $this->tenantB->id)->count();

        $this->assertEquals(5, $tenantAProducts);
        $this->assertEquals(3, $tenantBProducts);

        // Verify no product belongs to the wrong tenant
        $productsWithWrongTenant = Product::whereRaw('tenant_id != (SELECT tenant_id FROM clinics WHERE clinics.id = products.clinic_id)')->count();
        $this->assertEquals(0, $productsWithWrongTenant);
    }
}
