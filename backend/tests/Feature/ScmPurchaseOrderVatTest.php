<?php

namespace Tests\Feature;

use App\Models\Clinic;
use App\Models\Product;
use App\Models\ScmPurchaseOrder;
use App\Models\ScmSupplier;
use App\Models\Tenant;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Artisan;
use Tests\TestCase;

class ScmPurchaseOrderVatTest extends TestCase
{
    use RefreshDatabase;

    private User $admin;
    private Tenant $tenant;
    private Clinic $clinic;
    private ScmSupplier $supplier;
    private Product $product;

    protected function setUp(): void
    {
        parent::setUp();

        Artisan::call('db:seed', ['--class' => 'RolePermissionSeeder']);

        $this->tenant = Tenant::factory()->create();
        $this->clinic = Clinic::factory()->create(['tenant_id' => $this->tenant->id]);

        $this->admin = User::factory()->create(['tenant_id' => $this->tenant->id]);
        $this->admin->assignRole('owner');

        $this->supplier = ScmSupplier::factory()->create(['tenant_id' => $this->tenant->id]);
        $this->product = Product::factory()->create([
            'tenant_id' => $this->tenant->id,
            'clinic_id' => $this->clinic->id,
        ]);
    }

    /** 20 x P600 = P12,000 subtotal — the client's own worked example. */
    private function createPo(array $payload = [])
    {
        return $this->actingAs($this->admin)->postJson('/api/scm/purchase-orders', array_merge([
            'supplier_id' => $this->supplier->id,
            'order_date' => now()->toDateString(),
            'shipping_cost' => 200,
            'items' => [
                ['product_id' => $this->product->id, 'quantity_ordered' => 20, 'unit_cost' => 600],
            ],
        ], $payload));
    }

    public function test_vat_registered_purchase_order_adds_twelve_percent(): void
    {
        $this->createPo(['tax_type' => 'vat_12'])->assertStatus(201);

        $po = ScmPurchaseOrder::latest()->first();

        $this->assertSame('12000.00', $po->subtotal);
        $this->assertSame('1440.00', $po->tax_amount);
        $this->assertSame('13640.00', $po->total_amount);
    }

    public function test_non_vat_purchase_order_is_taxed_at_zero(): void
    {
        $this->createPo(['tax_type' => 'none'])->assertStatus(201);

        $po = ScmPurchaseOrder::latest()->first();

        $this->assertSame('0.00', $po->tax_amount);
        $this->assertSame('12200.00', $po->total_amount);
    }

    public function test_tax_type_defaults_to_non_vat_when_omitted(): void
    {
        $this->createPo()->assertStatus(201);

        $po = ScmPurchaseOrder::latest()->first();

        $this->assertSame(ScmPurchaseOrder::TAX_NONE, $po->tax_type);
        $this->assertSame('0.00', $po->tax_amount);
    }

    public function test_a_client_supplied_tax_amount_is_ignored(): void
    {
        // The old free-text field let any figure through; tax is server-derived now.
        $this->createPo(['tax_type' => 'none', 'tax_amount' => 999999])->assertStatus(201);

        $po = ScmPurchaseOrder::latest()->first();

        $this->assertSame('0.00', $po->tax_amount);
        $this->assertSame('12200.00', $po->total_amount);
    }

    public function test_switching_tax_type_alone_updates_the_total(): void
    {
        $this->createPo(['tax_type' => 'none'])->assertStatus(201);
        $po = ScmPurchaseOrder::latest()->first();

        $this->actingAs($this->admin)
            ->putJson("/api/scm/purchase-orders/{$po->id}", ['tax_type' => 'vat_12'])
            ->assertStatus(200);

        $po->refresh();

        $this->assertSame('1440.00', $po->tax_amount);
        $this->assertSame('13640.00', $po->total_amount);
    }

    public function test_adding_an_item_recomputes_the_vat(): void
    {
        $this->createPo(['tax_type' => 'vat_12'])->assertStatus(201);
        $po = ScmPurchaseOrder::latest()->first();

        $this->actingAs($this->admin)
            ->putJson("/api/scm/purchase-orders/{$po->id}", [
                'items' => [
                    ['product_id' => $this->product->id, 'quantity_ordered' => 20, 'unit_cost' => 600],
                    ['product_id' => $this->product->id, 'quantity_ordered' => 5, 'unit_cost' => 200],
                ],
            ])
            ->assertStatus(200);

        $po->refresh();

        // 12,000 + 1,000 = 13,000 subtotal; + 1,560 VAT + 200 shipping
        $this->assertSame('13000.00', $po->subtotal);
        $this->assertSame('1560.00', $po->tax_amount);
        $this->assertSame('14760.00', $po->total_amount);
    }

    public function test_an_invalid_tax_type_is_rejected(): void
    {
        $this->createPo(['tax_type' => 'vat_20'])->assertStatus(422);
    }

    public function test_a_supplier_can_be_marked_vat_registered(): void
    {
        $response = $this->actingAs($this->admin)->postJson('/api/scm/suppliers', [
            'name' => 'MedSupply Corp',
            'code' => 'SUP-VAT-1',
            'is_vat_registered' => true,
        ]);

        $response->assertStatus(201)
            ->assertJsonPath('data.is_vat_registered', true);

        $this->assertTrue(ScmSupplier::where('code', 'SUP-VAT-1')->firstOrFail()->is_vat_registered);
    }

    public function test_a_supplier_is_not_vat_registered_by_default(): void
    {
        $this->actingAs($this->admin)->postJson('/api/scm/suppliers', [
            'name' => 'Small Trader',
            'code' => 'SUP-NONVAT-1',
        ])->assertStatus(201);

        $this->assertFalse(ScmSupplier::where('code', 'SUP-NONVAT-1')->firstOrFail()->is_vat_registered);
    }

    public function test_a_suppliers_vat_registration_can_be_toggled(): void
    {
        $this->actingAs($this->admin)
            ->putJson("/api/scm/suppliers/{$this->supplier->id}", ['is_vat_registered' => true])
            ->assertStatus(200);

        $this->assertTrue($this->supplier->fresh()->is_vat_registered);
    }
}
