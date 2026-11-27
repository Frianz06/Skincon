<?php

namespace Database\Factories;

use App\Models\CrmCustomer;
use App\Models\CrmInteraction;
use App\Models\Tenant;
use Illuminate\Database\Eloquent\Factories\Factory;

class CrmInteractionFactory extends Factory
{
    protected $model = CrmInteraction::class;

    public function definition(): array
    {
        return [
            'tenant_id' => Tenant::factory(),
            'customer_id' => CrmCustomer::factory(),
            'user_id' => null,
            'type' => fake()->randomElement(['call', 'email', 'order', 'consultation', 'appointment', 'note', 'other']),
            'subject' => fake()->sentence(4),
            'notes' => fake()->optional()->paragraph(),
            'interaction_date' => fake()->dateTimeBetween('-3 months', 'now'),
            'next_follow_up_date' => fake()->optional()->dateTimeBetween('now', '+1 month'),
        ];
    }

    public function forTenant(Tenant $tenant): static
    {
        return $this->state(fn () => ['tenant_id' => $tenant->id]);
    }
}
