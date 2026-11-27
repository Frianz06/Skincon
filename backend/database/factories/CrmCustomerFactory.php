<?php

namespace Database\Factories;

use App\Models\CrmCustomer;
use App\Models\Tenant;
use App\Models\User;
use Illuminate\Database\Eloquent\Factories\Factory;

class CrmCustomerFactory extends Factory
{
    protected $model = CrmCustomer::class;

    public function definition(): array
    {
        return [
            'tenant_id' => Tenant::factory(),
            'user_id' => null,
            'first_name' => fake()->firstName(),
            'last_name' => fake()->lastName(),
            'email' => fake()->unique()->safeEmail(),
            'phone' => fake()->phoneNumber(),
            'source' => fake()->randomElement(['online', 'referral', 'walk_in', 'social_media', 'other']),
            'status' => 'active',
            'segment' => fake()->randomElement(['new', 'regular', 'loyal', 'vip']),
            'lifetime_value' => fake()->randomFloat(2, 0, 50000),
            'total_orders' => fake()->numberBetween(0, 20),
            'total_consultations' => fake()->numberBetween(0, 10),
            'total_appointments' => fake()->numberBetween(0, 15),
            'last_interaction_at' => fake()->optional()->dateTimeBetween('-6 months', 'now'),
            'last_purchase_at' => fake()->optional()->dateTimeBetween('-6 months', 'now'),
            'notes' => fake()->optional()->sentence(),
        ];
    }

    public function forTenant(Tenant $tenant): static
    {
        return $this->state(fn () => ['tenant_id' => $tenant->id]);
    }

    public function withUser(User $user): static
    {
        return $this->state(fn () => [
            'user_id' => $user->id,
            'first_name' => explode(' ', $user->name)[0],
            'last_name' => implode(' ', array_slice(explode(' ', $user->name), 1)) ?: null,
            'email' => $user->email,
        ]);
    }

    public function inactive(): static
    {
        return $this->state(fn () => ['status' => 'inactive']);
    }

    public function vip(): static
    {
        return $this->state(fn () => [
            'segment' => 'vip',
            'lifetime_value' => fake()->randomFloat(2, 50000, 200000),
        ]);
    }
}
