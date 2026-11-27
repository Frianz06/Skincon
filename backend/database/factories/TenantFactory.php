<?php

namespace Database\Factories;

use Illuminate\Database\Eloquent\Factories\Factory;
use Illuminate\Support\Str;

/**
 * @extends \Illuminate\Database\Eloquent\Factories\Factory<\App\Models\Tenant>
 */
class TenantFactory extends Factory
{
    /**
     * Define the model's default state.
     *
     * @return array<string, mixed>
     */
    public function definition(): array
    {
        $name = fake()->company();

        return [
            'name' => $name,
            'slug' => Str::slug($name) . '-' . Str::random(5),
            'billing_email' => fake()->unique()->companyEmail(),
            'subscription_plan' => fake()->randomElement(['basic', 'premium', 'enterprise']),
            'subscription_expires_at' => now()->addYear(),
            'trial_ends_at' => null,
            'settings' => [
                'timezone' => 'Asia/Manila',
                'currency' => 'PHP',
                'date_format' => 'Y-m-d',
            ],
            'is_active' => true,
        ];
    }

    /**
     * Indicate that the tenant is on trial.
     */
    public function onTrial(): static
    {
        return $this->state(fn (array $attributes) => [
            'subscription_plan' => 'free',
            'subscription_expires_at' => null,
            'trial_ends_at' => now()->addDays(14),
        ]);
    }

    /**
     * Indicate that the tenant subscription is expired.
     */
    public function expired(): static
    {
        return $this->state(fn (array $attributes) => [
            'subscription_expires_at' => now()->subDay(),
            'trial_ends_at' => null,
        ]);
    }

    /**
     * Indicate that the tenant is inactive.
     */
    public function inactive(): static
    {
        return $this->state(fn (array $attributes) => [
            'is_active' => false,
        ]);
    }

    /**
     * Indicate that the tenant has a basic plan.
     */
    public function basic(): static
    {
        return $this->state(fn (array $attributes) => [
            'subscription_plan' => 'basic',
        ]);
    }

    /**
     * Indicate that the tenant has a premium plan.
     */
    public function premium(): static
    {
        return $this->state(fn (array $attributes) => [
            'subscription_plan' => 'premium',
        ]);
    }

    /**
     * Indicate that the tenant has an enterprise plan.
     */
    public function enterprise(): static
    {
        return $this->state(fn (array $attributes) => [
            'subscription_plan' => 'enterprise',
        ]);
    }
}
