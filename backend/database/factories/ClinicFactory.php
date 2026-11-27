<?php

namespace Database\Factories;

use App\Models\Tenant;
use App\Models\User;
use App\Support\CaviteCities;
use Illuminate\Database\Eloquent\Factories\Factory;
use Illuminate\Support\Str;

/**
 * @extends \Illuminate\Database\Eloquent\Factories\Factory<\App\Models\Clinic>
 */
class ClinicFactory extends Factory
{
    /**
     * Define the model's default state.
     *
     * @return array<string, mixed>
     */
    public function definition(): array
    {
        // The platform serves Cavite only — generated clinics must satisfy the same
        // city/province rules the application enforces on real submissions.
        $city = fake()->randomElement(CaviteCities::cities());
        $brand = fake()->randomElement([
            'SkinFirst', 'Derma Care', 'GlowMed', 'ClearSkin', 'Radiance',
            'Luminous', 'PureSkin', 'Vital Derma', 'Aesthetica', 'Renew',
        ]);
        $name = "{$brand} Skin Clinic - {$city}";

        return [
            'tenant_id' => Tenant::factory(),
            'owner_id' => null, // Will be set after tenant is created
            'name' => $name,
            'slug' => Str::slug($name) . '-' . Str::random(5),
            'description' => "A dermatology clinic in {$city}, Cavite offering consultations, "
                . 'acne and scar treatments, laser procedures, and medical-grade skincare products.',
            'address' => fake()->buildingNumber() . ' ' . fake()->randomElement([
                'Aguinaldo Highway', 'Governor\'s Drive', 'Molino Boulevard',
                'Tirona Highway', 'Palapala Road', 'Congressional Avenue',
            ]) . ', ' . $city,
            'city' => $city,
            'province' => CaviteCities::PROVINCE,
            'postal_code' => CaviteCities::postalCodeFor($city),
            'phone_number' => '09' . fake()->numerify('#########'),
            'email' => fake()->unique()->companyEmail(),
            'operating_hours' => [
                'monday' => ['open' => '09:00', 'close' => '18:00'],
                'tuesday' => ['open' => '09:00', 'close' => '18:00'],
                'wednesday' => ['open' => '09:00', 'close' => '18:00'],
                'thursday' => ['open' => '09:00', 'close' => '18:00'],
                'friday' => ['open' => '09:00', 'close' => '18:00'],
                'saturday' => ['open' => '09:00', 'close' => '14:00'],
                'sunday' => ['open' => null, 'close' => null],
            ],
            'logo_path' => null,
            'is_active' => true,
            'verified_at' => now(),
            'setup_status' => 'approved',
        ];
    }

    /**
     * Set the tenant for this clinic.
     */
    public function forTenant(Tenant $tenant): static
    {
        return $this->state(fn (array $attributes) => [
            'tenant_id' => $tenant->id,
        ]);
    }

    /**
     * Set the owner for this clinic.
     */
    public function withOwner(User $owner): static
    {
        return $this->state(fn (array $attributes) => [
            'owner_id' => $owner->id,
        ]);
    }

    /**
     * Indicate that the clinic is unverified.
     */
    public function unverified(): static
    {
        return $this->state(fn (array $attributes) => [
            'verified_at' => null,
        ]);
    }

    /**
     * Indicate that the clinic is inactive.
     */
    public function inactive(): static
    {
        return $this->state(fn (array $attributes) => [
            'is_active' => false,
        ]);
    }

    /**
     * Indicate the clinic is pending review.
     */
    public function pendingReview(): static
    {
        return $this->state(fn (array $attributes) => [
            'setup_status' => 'pending_review',
            'verified_at' => null,
        ]);
    }

    /**
     * Indicate the clinic is in draft status.
     */
    public function draft(): static
    {
        return $this->state(fn (array $attributes) => [
            'setup_status' => 'draft',
            'verified_at' => null,
        ]);
    }
}
