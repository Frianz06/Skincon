<?php

namespace Tests\Feature;

use App\Models\ScmPurchaseOrder;
use App\Models\ScmSupplier;
use App\Models\Tenant;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Artisan;
use Tests\TestCase;

class ScmSupplierControllerTest extends TestCase
{
    use RefreshDatabase;

    private User $admin;
    private User $otherAdmin;
    private Tenant $tenant;
    private Tenant $otherTenant;

    protected function setUp(): void
    {
        parent::setUp();

        Artisan::call('db:seed', ['--class' => 'RolePermissionSeeder']);

        $this->tenant = Tenant::factory()->create();
        $this->otherTenant = Tenant::factory()->create();

        $this->admin = User::factory()->create(['tenant_id' => $this->tenant->id]);
        $this->admin->assignRole('owner');

        $this->otherAdmin = User::factory()->create(['tenant_id' => $this->otherTenant->id]);
        $this->otherAdmin->assignRole('owner');
    }

    public function test_can_create_supplier_with_auto_code(): void
    {
        $response = $this->actingAs($this->admin)->postJson('/api/scm/suppliers', [
            'name' => 'Pharma Corp',
            'contact_person' => 'Jane Smith',
            'email' => 'jane@pharmacorp.com',
            'phone' => '09171234567',
        ]);

        $response->assertStatus(201)
            ->assertJson(['success' => true]);

        $supplier = ScmSupplier::where('tenant_id', $this->tenant->id)->first();
        $this->assertNotNull($supplier);
        $this->assertStringStartsWith('SUP-', $supplier->code);
    }

    public function test_can_list_suppliers_with_search(): void
    {
        ScmSupplier::factory()->create([
            'tenant_id' => $this->tenant->id,
            'name' => 'AlphaSupplier',
        ]);
        ScmSupplier::factory()->create([
            'tenant_id' => $this->tenant->id,
            'name' => 'BetaSupplier',
        ]);

        $response = $this->actingAs($this->admin)->getJson('/api/scm/suppliers?search=Alpha');

        $response->assertStatus(200);
        $this->assertCount(1, $response->json('data'));
    }

    public function test_can_filter_active_suppliers(): void
    {
        ScmSupplier::factory()->create(['tenant_id' => $this->tenant->id, 'is_active' => true]);
        ScmSupplier::factory()->create(['tenant_id' => $this->tenant->id, 'is_active' => false]);

        $response = $this->actingAs($this->admin)->getJson('/api/scm/suppliers?is_active=1');

        $response->assertStatus(200);
        $this->assertCount(1, $response->json('data'));
    }

    public function test_can_update_supplier(): void
    {
        $supplier = ScmSupplier::factory()->create(['tenant_id' => $this->tenant->id]);

        $response = $this->actingAs($this->admin)->putJson("/api/scm/suppliers/{$supplier->id}", [
            'name' => 'Updated Name',
            'contact_person' => 'New Contact',
        ]);

        $response->assertStatus(200);
        $this->assertDatabaseHas('scm_suppliers', [
            'id' => $supplier->id,
            'name' => 'Updated Name',
        ]);
    }

    public function test_can_soft_delete_supplier(): void
    {
        $supplier = ScmSupplier::factory()->create(['tenant_id' => $this->tenant->id]);

        $response = $this->actingAs($this->admin)->deleteJson("/api/scm/suppliers/{$supplier->id}");

        $response->assertStatus(200);
        $this->assertSoftDeleted('scm_suppliers', ['id' => $supplier->id]);
    }

    public function test_cannot_delete_supplier_with_open_pos(): void
    {
        $supplier = ScmSupplier::factory()->create(['tenant_id' => $this->tenant->id]);
        ScmPurchaseOrder::factory()->create([
            'tenant_id' => $this->tenant->id,
            'supplier_id' => $supplier->id,
            'status' => 'submitted',
        ]);

        $response = $this->actingAs($this->admin)->deleteJson("/api/scm/suppliers/{$supplier->id}");

        $response->assertStatus(422);
    }

    public function test_tenant_isolation(): void
    {
        $supplier = ScmSupplier::factory()->create(['tenant_id' => $this->tenant->id]);

        $response = $this->actingAs($this->otherAdmin)->getJson('/api/scm/suppliers');

        $response->assertStatus(200);
        $supplierIds = collect($response->json('data'))->pluck('id')->toArray();
        $this->assertNotContains($supplier->id, $supplierIds);
    }

    public function test_unique_supplier_code_per_tenant(): void
    {
        ScmSupplier::factory()->create([
            'tenant_id' => $this->tenant->id,
            'code' => 'SUP-001',
        ]);

        // Same code in different tenant should work
        $otherSupplier = ScmSupplier::factory()->create([
            'tenant_id' => $this->otherTenant->id,
            'code' => 'SUP-001',
        ]);

        $this->assertDatabaseHas('scm_suppliers', ['id' => $otherSupplier->id, 'code' => 'SUP-001']);
    }
}
