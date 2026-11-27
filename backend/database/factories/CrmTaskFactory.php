<?php

namespace Database\Factories;

use App\Models\CrmCustomer;
use App\Models\CrmTask;
use App\Models\Tenant;
use Illuminate\Database\Eloquent\Factories\Factory;

class CrmTaskFactory extends Factory
{
    protected $model = CrmTask::class;

    public function definition(): array
    {
        return [
            'tenant_id' => Tenant::factory(),
            'customer_id' => CrmCustomer::factory(),
            'assigned_to' => null,
            'title' => fake()->sentence(4),
            'description' => fake()->optional()->paragraph(),
            'status' => 'pending',
            'priority' => fake()->randomElement(['low', 'medium', 'high', 'urgent']),
            'due_date' => fake()->dateTimeBetween('now', '+2 weeks'),
            'completed_at' => null,
        ];
    }

    public function forTenant(Tenant $tenant): static
    {
        return $this->state(fn () => ['tenant_id' => $tenant->id]);
    }

    public function completed(): static
    {
        return $this->state(fn () => [
            'status' => 'completed',
            'completed_at' => now(),
        ]);
    }

    public function overdue(): static
    {
        return $this->state(fn () => [
            'due_date' => fake()->dateTimeBetween('-2 weeks', '-1 day'),
            'status' => 'pending',
        ]);
    }
}
