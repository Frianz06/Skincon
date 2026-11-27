<?php

namespace Database\Factories;

use App\Models\Clinic;
use App\Models\Tenant;
use Illuminate\Database\Eloquent\Factories\Factory;
use Illuminate\Support\Str;

/**
 * @extends \Illuminate\Database\Eloquent\Factories\Factory<\App\Models\Service>
 */
class ServiceFactory extends Factory
{
    /**
     * Define the model's default state.
     *
     * @return array<string, mixed>
     */
    public function definition(): array
    {
        $name = fake()->words(3, true);
        $categories = ['Facial', 'Laser Treatment', 'Chemical Peel', 'Acne Treatment', 'Anti-Aging', 'Consultation'];

        return [
            'tenant_id' => Tenant::factory(),
            'clinic_id' => Clinic::factory(),
            'name' => ucwords($name),
            'slug' => Str::slug($name) . '-' . Str::random(5),
            'description' => fake()->paragraph(),
            'category' => fake()->randomElement($categories),
            'price' => fake()->randomFloat(2, 500, 15000),
            'discounted_price' => null,
            'duration_minutes' => fake()->randomElement([30, 45, 60, 90, 120]),
            'preparation_instructions' => fake()->boolean(70) ? fake()->paragraph() : null,
            'aftercare_instructions' => fake()->boolean(70) ? fake()->paragraph() : null,
            'contraindications' => fake()->boolean(50) ? fake()->sentence() : null,
            'is_active' => true,
            'is_featured' => fake()->boolean(30),
            'requires_consultation' => fake()->boolean(40),
            'max_daily_slots' => fake()->numberBetween(3, 10),
            'image_path' => null,
            'sort_order' => 0,
        ];
    }

    /**
     * Set the tenant for this service.
     */
    public function forTenant(Tenant $tenant): static
    {
        return $this->state(fn (array $attributes) => [
            'tenant_id' => $tenant->id,
        ]);
    }

    /**
     * Set the clinic for this service.
     */
    public function forClinic(Clinic $clinic): static
    {
        return $this->state(fn (array $attributes) => [
            'tenant_id' => $clinic->tenant_id,
            'clinic_id' => $clinic->id,
        ]);
    }

    /**
     * Indicate that the service is featured.
     */
    public function featured(): static
    {
        return $this->state(fn (array $attributes) => [
            'is_featured' => true,
        ]);
    }

    /**
     * Indicate that the service is inactive.
     */
    public function inactive(): static
    {
        return $this->state(fn (array $attributes) => [
            'is_active' => false,
        ]);
    }

    /**
     * Indicate that the service requires consultation.
     */
    public function requiresConsultation(): static
    {
        return $this->state(fn (array $attributes) => [
            'requires_consultation' => true,
        ]);
    }

    /**
     * Indicate that the service has a discount.
     */
    public function withDiscount(): static
    {
        return $this->state(function (array $attributes) {
            $price = $attributes['price'] ?? 1000;
            return [
                'discounted_price' => $price * 0.85, // 15% off
            ];
        });
    }

    /**
     * Short duration service (30 minutes).
     */
    public function shortDuration(): static
    {
        return $this->state(fn (array $attributes) => [
            'duration_minutes' => 30,
        ]);
    }

    /**
     * Long duration service (2+ hours).
     */
    public function longDuration(): static
    {
        return $this->state(fn (array $attributes) => [
            'duration_minutes' => fake()->randomElement([120, 150, 180]),
        ]);
    }
}
