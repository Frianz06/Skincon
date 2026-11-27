<?php

namespace Tests\Feature;

use App\Models\Clinic;
use App\Models\Product;
use App\Models\ScmPurchaseOrder;
use App\Models\ScmPurchaseOrderItem;
use App\Models\ScmStockMovement;
use App\Models\ScmSupplier;
use App\Models\Tenant;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Artisan;
use Tests\TestCase;

class ScmPurchaseOrderLifecycleTest extends TestCase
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
            'stock_quantity' => 50,
        ]);
    }

    public function test_can_create_po_with_items(): void
    {
        $response = $this->actingAs($this->admin)->postJson('/api/scm/purchase-orders', [
            'supplier_id' => $this->supplier->id,
            'order_date' => now()->toDateString(),
            'items' => [
                ['product_id' => $this->product->id, 'quantity_ordered' => 10, 'unit_cost' => 100.00],
            ],
        ]);

        $response->assertStatus(201)
            ->assertJson(['success' => true]);

        $po = ScmPurchaseOrder::latest()->first();
        $this->assertEquals('draft', $po->status);
        $this->assertStringStartsWith('PO-', $po->po_number);
        $this->assertCount(1, $po->items);
    }

    public function test_po_totals_auto_calculated(): void
    {
        $response = $this->actingAs($this->admin)->postJson('/api/scm/purchase-orders', [
            'supplier_id' => $this->supplier->id,
            'order_date' => now()->toDateString(),
            'tax_type' => 'vat_12',
            'shipping_cost' => 50,
            'items' => [
                ['product_id' => $this->product->id, 'quantity_ordered' => 5, 'unit_cost' => 200.00],
            ],
        ]);

        $response->assertStatus(201);
        $po = ScmPurchaseOrder::latest()->first();
        $this->assertEquals(1000.00, (float) $po->subtotal); // 5 * 200
        $this->assertEquals(120.00, (float) $po->tax_amount); // 12% VAT, server-derived
        $this->assertEquals(1170.00, (float) $po->total_amount); // 1000 + 120 + 50
    }

    public function test_submit_draft_to_submitted(): void
    {
        $po = $this->createDraftPO();

        $response = $this->actingAs($this->admin)->postJson("/api/scm/purchase-orders/{$po->id}/submit");

        $response->assertStatus(200);
        $po->refresh();
        $this->assertEquals('submitted', $po->status);
    }

    public function test_approve_submitted_po(): void
    {
        $po = $this->createDraftPO();
        $po->update(['status' => 'submitted']);

        $response = $this->actingAs($this->admin)->postJson("/api/scm/purchase-orders/{$po->id}/approve");

        $response->assertStatus(200);
        $po->refresh();
        $this->assertEquals('approved', $po->status);
        $this->assertEquals($this->admin->id, $po->approved_by);
        $this->assertNotNull($po->approved_at);
    }

    public function test_reject_submitted_po(): void
    {
        $po = $this->createDraftPO();
        $po->update(['status' => 'submitted']);

        $response = $this->actingAs($this->admin)->postJson("/api/scm/purchase-orders/{$po->id}/reject", [
            'rejection_reason' => 'Over budget',
        ]);

        $response->assertStatus(200);
        $po->refresh();
        $this->assertEquals('cancelled', $po->status);
        $this->assertEquals('Over budget', $po->rejection_reason);
    }

    public function test_partial_receiving(): void
    {
        $po = $this->createDraftPO(20);
        $po->update(['status' => 'approved']);

        $item = $po->items->first();

        $response = $this->actingAs($this->admin)->postJson("/api/scm/purchase-orders/{$po->id}/receive", [
            'items' => [
                ['item_id' => $item->id, 'quantity_received' => 10],
            ],
        ]);

        $response->assertStatus(200);
        $po->refresh();
        $this->assertEquals('partially_received', $po->status);

        $item->refresh();
        $this->assertEquals(10, $item->quantity_received);
    }

    public function test_full_receiving(): void
    {
        $po = $this->createDraftPO(10);
        $po->update(['status' => 'approved']);

        $item = $po->items->first();

        $response = $this->actingAs($this->admin)->postJson("/api/scm/purchase-orders/{$po->id}/receive", [
            'items' => [
                ['item_id' => $item->id, 'quantity_received' => 10],
            ],
        ]);

        $response->assertStatus(200);
        $po->refresh();
        $this->assertEquals('received', $po->status);

        $item->refresh();
        $this->assertEquals(10, $item->quantity_received);
    }

    public function test_receiving_updates_product_stock(): void
    {
        $initialStock = $this->product->stock_quantity;
        $po = $this->createDraftPO(15);
        $po->update(['status' => 'approved']);

        $item = $po->items->first();

        $this->actingAs($this->admin)->postJson("/api/scm/purchase-orders/{$po->id}/receive", [
            'items' => [
                ['item_id' => $item->id, 'quantity_received' => 15],
            ],
        ]);

        $this->product->refresh();
        $this->assertEquals($initialStock + 15, $this->product->stock_quantity);
    }

    public function test_receiving_creates_stock_movements(): void
    {
        $po = $this->createDraftPO(5);
        $po->update(['status' => 'approved']);

        $item = $po->items->first();

        $this->actingAs($this->admin)->postJson("/api/scm/purchase-orders/{$po->id}/receive", [
            'items' => [
                ['item_id' => $item->id, 'quantity_received' => 5],
            ],
        ]);

        $movement = ScmStockMovement::where('product_id', $this->product->id)
            ->where('movement_type', 'received')
            ->latest()
            ->first();

        $this->assertNotNull($movement);
        $this->assertEquals(5, $movement->quantity);
        $this->assertEquals(50, $movement->quantity_before); // initial stock
        $this->assertEquals(55, $movement->quantity_after);
    }

    public function test_cannot_approve_draft_po(): void
    {
        $po = $this->createDraftPO();

        $response = $this->actingAs($this->admin)->postJson("/api/scm/purchase-orders/{$po->id}/approve");

        $response->assertStatus(422);
    }

    public function test_cannot_receive_draft_po(): void
    {
        $po = $this->createDraftPO();
        $item = $po->items->first();

        $response = $this->actingAs($this->admin)->postJson("/api/scm/purchase-orders/{$po->id}/receive", [
            'items' => [
                ['item_id' => $item->id, 'quantity_received' => 5],
            ],
        ]);

        $response->assertStatus(422);
    }

    public function test_only_draft_pos_can_be_edited(): void
    {
        $po = $this->createDraftPO();
        $po->update(['status' => 'submitted']);

        $response = $this->actingAs($this->admin)->putJson("/api/scm/purchase-orders/{$po->id}", [
            'supplier_id' => $this->supplier->id,
            'order_date' => now()->toDateString(),
            'items' => [
                ['product_id' => $this->product->id, 'quantity_ordered' => 20, 'unit_cost' => 100.00],
            ],
        ]);

        $response->assertStatus(422);
    }

    public function test_only_draft_pos_can_be_deleted(): void
    {
        $po = $this->createDraftPO();
        $po->update(['status' => 'approved']);

        $response = $this->actingAs($this->admin)->deleteJson("/api/scm/purchase-orders/{$po->id}");

        $response->assertStatus(422);
    }

    public function test_po_number_auto_generation(): void
    {
        $po1 = $this->createDraftPO();
        $po2 = $this->createDraftPO();

        $this->assertStringStartsWith('PO-' . date('Y') . '-', $po1->po_number);
        $this->assertNotEquals($po1->po_number, $po2->po_number);
    }

    private function createDraftPO(int $qty = 10): ScmPurchaseOrder
    {
        $response = $this->actingAs($this->admin)->postJson('/api/scm/purchase-orders', [
            'supplier_id' => $this->supplier->id,
            'order_date' => now()->toDateString(),
            'items' => [
                ['product_id' => $this->product->id, 'quantity_ordered' => $qty, 'unit_cost' => 100.00],
            ],
        ]);

        return ScmPurchaseOrder::find($response->json('data.id'));
    }
}
