<?php

namespace Database\Factories;

use App\Models\ScmSupplier;
use App\Models\Tenant;
use Illuminate\Database\Eloquent\Factories\Factory;

class ScmSupplierFactory extends Factory
{
    protected $model = ScmSupplier::class;

    public function definition(): array
    {
        return [
            'tenant_id' => Tenant::factory(),
            'name' => fake()->company(),
            'code' => 'SUP-' . str_pad(fake()->unique()->numberBetween(1, 9999), 3, '0', STR_PAD_LEFT),
            'contact_person' => fake()->name(),
            'email' => fake()->unique()->companyEmail(),
            'phone' => fake()->phoneNumber(),
            'address' => fake()->streetAddress(),
            'city' => fake()->city(),
            'province' => fake()->state(),
            'payment_terms' => fake()->randomElement(['Net 30', 'Net 60', 'COD', 'Net 15']),
            'lead_time_days' => fake()->numberBetween(3, 30),
            'rating' => fake()->optional()->numberBetween(1, 5),
            'is_active' => true,
            'notes' => fake()->optional()->sentence(),
        ];
    }

    public function forTenant(Tenant $tenant): static
    {
        return $this->state(fn () => ['tenant_id' => $tenant->id]);
    }

    public function inactive(): static
    {
        return $this->state(fn () => ['is_active' => false]);
    }
}
