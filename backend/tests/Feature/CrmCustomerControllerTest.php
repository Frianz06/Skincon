<?php

namespace Tests\Feature;

use App\Models\Clinic;
use App\Models\CrmCustomer;
use App\Models\CrmTag;
use App\Models\Tenant;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Artisan;
use Tests\TestCase;

class CrmCustomerControllerTest extends TestCase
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

    public function test_can_create_customer(): void
    {
        $response = $this->actingAs($this->admin)->postJson('/api/crm/customers', [
            'first_name' => 'John',
            'last_name' => 'Doe',
            'email' => 'john@example.com',
            'phone' => '09171234567',
            'source' => 'online',
            'status' => 'active',
            'segment' => 'new',
        ]);

        $response->assertStatus(201)
            ->assertJson(['success' => true]);

        $this->assertDatabaseHas('crm_customers', [
            'tenant_id' => $this->tenant->id,
            'first_name' => 'John',
            'last_name' => 'Doe',
            'email' => 'john@example.com',
        ]);
    }

    public function test_can_list_customers_with_filters(): void
    {
        CrmCustomer::factory()->count(3)->create([
            'tenant_id' => $this->tenant->id,
            'status' => 'active',
            'segment' => 'regular',
        ]);
        CrmCustomer::factory()->create([
            'tenant_id' => $this->tenant->id,
            'status' => 'inactive',
            'segment' => 'new',
        ]);

        $response = $this->actingAs($this->admin)->getJson('/api/crm/customers?status=active');

        $response->assertStatus(200)
            ->assertJson(['success' => true]);

        $this->assertCount(3, $response->json('data'));
    }

    public function test_can_search_customers(): void
    {
        CrmCustomer::factory()->create([
            'tenant_id' => $this->tenant->id,
            'first_name' => 'UniqueSearch',
            'last_name' => 'Name',
        ]);
        CrmCustomer::factory()->create([
            'tenant_id' => $this->tenant->id,
            'first_name' => 'Other',
            'last_name' => 'Person',
        ]);

        $response = $this->actingAs($this->admin)->getJson('/api/crm/customers?search=UniqueSearch');

        $response->assertStatus(200);
        $this->assertCount(1, $response->json('data'));
    }

    public function test_can_view_customer_detail(): void
    {
        $customer = CrmCustomer::factory()->create(['tenant_id' => $this->tenant->id]);

        $response = $this->actingAs($this->admin)->getJson("/api/crm/customers/{$customer->id}");

        $response->assertStatus(200)
            ->assertJson(['success' => true]);
    }

    public function test_can_update_customer(): void
    {
        $customer = CrmCustomer::factory()->create(['tenant_id' => $this->tenant->id]);

        $response = $this->actingAs($this->admin)->putJson("/api/crm/customers/{$customer->id}", [
            'first_name' => 'Updated',
            'last_name' => 'Name',
            'status' => 'inactive',
        ]);

        $response->assertStatus(200);
        $this->assertDatabaseHas('crm_customers', [
            'id' => $customer->id,
            'first_name' => 'Updated',
            'status' => 'inactive',
        ]);
    }

    public function test_can_delete_customer(): void
    {
        $customer = CrmCustomer::factory()->create(['tenant_id' => $this->tenant->id]);

        $response = $this->actingAs($this->admin)->deleteJson("/api/crm/customers/{$customer->id}");

        $response->assertStatus(200);
        $this->assertSoftDeleted('crm_customers', ['id' => $customer->id]);
    }

    public function test_tenant_isolation(): void
    {
        $customer = CrmCustomer::factory()->create(['tenant_id' => $this->tenant->id]);

        // Other tenant admin should not see tenant A's customers
        $response = $this->actingAs($this->otherAdmin)->getJson('/api/crm/customers');

        $response->assertStatus(200);
        $customerIds = collect($response->json('data'))->pluck('id')->toArray();
        $this->assertNotContains($customer->id, $customerIds);
    }

    public function test_statistics_endpoint(): void
    {
        CrmCustomer::factory()->count(5)->create([
            'tenant_id' => $this->tenant->id,
            'status' => 'active',
        ]);

        $response = $this->actingAs($this->admin)->getJson('/api/crm/customers/statistics');

        $response->assertStatus(200)
            ->assertJson(['success' => true]);
    }

    public function test_unauthorized_user_gets_403(): void
    {
        $patient = User::factory()->create(['tenant_id' => $this->tenant->id]);
        $patient->assignRole('patient');

        $response = $this->actingAs($patient)->getJson('/api/crm/customers');

        $response->assertStatus(403);
    }

    public function test_customer_with_tags(): void
    {
        $tag = CrmTag::factory()->create(['tenant_id' => $this->tenant->id]);

        $response = $this->actingAs($this->admin)->postJson('/api/crm/customers', [
            'first_name' => 'Tagged',
            'last_name' => 'Customer',
            'email' => 'tagged@example.com',
            'source' => 'referral',
            'status' => 'active',
            'segment' => 'new',
            'tag_ids' => [$tag->id],
        ]);

        $response->assertStatus(201);
        $customerId = $response->json('data.id');
        $this->assertDatabaseHas('crm_customer_tag', [
            'customer_id' => $customerId,
            'tag_id' => $tag->id,
        ]);
    }
}
