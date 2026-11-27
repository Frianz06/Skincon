<?php

namespace Tests\Feature;

use App\Models\CrmCustomer;
use App\Models\CrmInteraction;
use App\Models\CrmTag;
use App\Models\CrmTask;
use App\Models\Tenant;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Artisan;
use Tests\TestCase;

class CrmInteractionTaskTest extends TestCase
{
    use RefreshDatabase;

    private User $admin;
    private Tenant $tenant;
    private CrmCustomer $customer;

    protected function setUp(): void
    {
        parent::setUp();

        Artisan::call('db:seed', ['--class' => 'RolePermissionSeeder']);

        $this->tenant = Tenant::factory()->create();
        $this->admin = User::factory()->create(['tenant_id' => $this->tenant->id]);
        $this->admin->assignRole('owner');

        $this->customer = CrmCustomer::factory()->create(['tenant_id' => $this->tenant->id]);
    }

    // ── Interactions ──

    public function test_can_create_interaction(): void
    {
        $response = $this->actingAs($this->admin)->postJson('/api/crm/interactions', [
            'customer_id' => $this->customer->id,
            'type' => 'call',
            'subject' => 'Follow-up call',
            'notes' => 'Discussed treatment plan',
            'interaction_date' => now()->toDateTimeString(),
        ]);

        $response->assertStatus(201)
            ->assertJson(['success' => true]);

        $this->assertDatabaseHas('crm_interactions', [
            'customer_id' => $this->customer->id,
            'type' => 'call',
            'subject' => 'Follow-up call',
        ]);
    }

    public function test_can_list_interactions_with_filters(): void
    {
        CrmInteraction::factory()->count(3)->create([
            'tenant_id' => $this->tenant->id,
            'customer_id' => $this->customer->id,
            'type' => 'call',
        ]);
        CrmInteraction::factory()->create([
            'tenant_id' => $this->tenant->id,
            'customer_id' => $this->customer->id,
            'type' => 'email',
        ]);

        $response = $this->actingAs($this->admin)->getJson('/api/crm/interactions?type=call');

        $response->assertStatus(200);
        $this->assertCount(3, $response->json('data'));
    }

    public function test_can_update_interaction(): void
    {
        $interaction = CrmInteraction::factory()->create([
            'tenant_id' => $this->tenant->id,
            'customer_id' => $this->customer->id,
        ]);

        $response = $this->actingAs($this->admin)->putJson("/api/crm/interactions/{$interaction->id}", [
            'subject' => 'Updated Subject',
            'notes' => 'Updated notes',
        ]);

        $response->assertStatus(200);
        $this->assertDatabaseHas('crm_interactions', [
            'id' => $interaction->id,
            'subject' => 'Updated Subject',
        ]);
    }

    public function test_can_delete_interaction(): void
    {
        $interaction = CrmInteraction::factory()->create([
            'tenant_id' => $this->tenant->id,
            'customer_id' => $this->customer->id,
        ]);

        $response = $this->actingAs($this->admin)->deleteJson("/api/crm/interactions/{$interaction->id}");

        $response->assertStatus(200);
    }

    // ── Tasks ──

    public function test_can_create_task(): void
    {
        $response = $this->actingAs($this->admin)->postJson('/api/crm/tasks', [
            'customer_id' => $this->customer->id,
            'title' => 'Follow up on treatment',
            'description' => 'Call patient to check progress',
            'priority' => 'high',
            'due_date' => now()->addDays(3)->toDateString(),
            'assigned_to' => $this->admin->id,
        ]);

        $response->assertStatus(201)
            ->assertJson(['success' => true]);

        $this->assertDatabaseHas('crm_tasks', [
            'customer_id' => $this->customer->id,
            'title' => 'Follow up on treatment',
            'priority' => 'high',
        ]);
    }

    public function test_can_complete_task(): void
    {
        $task = CrmTask::factory()->create([
            'tenant_id' => $this->tenant->id,
            'customer_id' => $this->customer->id,
            'status' => 'pending',
        ]);

        $response = $this->actingAs($this->admin)->postJson("/api/crm/tasks/{$task->id}/complete");

        $response->assertStatus(200);

        $task->refresh();
        $this->assertEquals('completed', $task->status);
        $this->assertNotNull($task->completed_at);
    }

    public function test_can_list_tasks_with_priority_filter(): void
    {
        CrmTask::factory()->count(2)->create([
            'tenant_id' => $this->tenant->id,
            'customer_id' => $this->customer->id,
            'priority' => 'high',
        ]);
        CrmTask::factory()->create([
            'tenant_id' => $this->tenant->id,
            'customer_id' => $this->customer->id,
            'priority' => 'low',
        ]);

        $response = $this->actingAs($this->admin)->getJson('/api/crm/tasks?priority=high');

        $response->assertStatus(200);
        $this->assertCount(2, $response->json('data'));
    }

    public function test_can_filter_overdue_tasks(): void
    {
        CrmTask::factory()->create([
            'tenant_id' => $this->tenant->id,
            'customer_id' => $this->customer->id,
            'due_date' => now()->subDays(2),
            'status' => 'pending',
        ]);
        CrmTask::factory()->create([
            'tenant_id' => $this->tenant->id,
            'customer_id' => $this->customer->id,
            'due_date' => now()->addDays(5),
            'status' => 'pending',
        ]);

        $response = $this->actingAs($this->admin)->getJson('/api/crm/tasks?overdue=1');

        $response->assertStatus(200);
        $this->assertCount(1, $response->json('data'));
    }

    // ── Tags ──

    public function test_can_crud_tags(): void
    {
        // Create
        $response = $this->actingAs($this->admin)->postJson('/api/crm/tags', [
            'name' => 'VIP Patient',
            'color' => '#FF0000',
        ]);
        $response->assertStatus(201);
        $tagId = $response->json('data.id');

        // List
        $response = $this->actingAs($this->admin)->getJson('/api/crm/tags');
        $response->assertStatus(200);

        // Update
        $response = $this->actingAs($this->admin)->putJson("/api/crm/tags/{$tagId}", [
            'name' => 'Super VIP',
        ]);
        $response->assertStatus(200);
        $this->assertDatabaseHas('crm_tags', ['id' => $tagId, 'name' => 'Super VIP']);

        // Delete
        $response = $this->actingAs($this->admin)->deleteJson("/api/crm/tags/{$tagId}");
        $response->assertStatus(200);
    }

    public function test_tasks_are_listed_in_priority_order(): void
    {
        // Created out of order on purpose; the endpoint must sort them
        // urgent -> high -> medium -> low regardless of insertion order.
        foreach (['low', 'urgent', 'medium', 'high'] as $priority) {
            CrmTask::factory()->create([
                'tenant_id' => $this->tenant->id,
                'customer_id' => $this->customer->id,
                'priority' => $priority,
            ]);
        }

        $response = $this->actingAs($this->admin)->getJson('/api/crm/tasks');

        $response->assertStatus(200);

        $this->assertSame(
            ['urgent', 'high', 'medium', 'low'],
            array_column($response->json('data'), 'priority')
        );
    }
}
