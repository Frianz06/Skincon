<?php

namespace Database\Factories;

use App\Models\Tenant;
use Illuminate\Database\Eloquent\Factories\Factory;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Str;

/**
 * @extends \Illuminate\Database\Eloquent\Factories\Factory<\App\Models\User>
 */
class UserFactory extends Factory
{
    /**
     * The current password being used by the factory.
     */
    protected static ?string $password;

    /**
     * Define the model's default state.
     *
     * @return array<string, mixed>
     */
    public function definition(): array
    {
        return [
            'tenant_id' => null, // Will be set for non-super-admin users
            'name' => fake()->name(),
            'email' => fake()->unique()->safeEmail(),
            'email_verified_at' => now(),
            'password' => static::$password ??= Hash::make('password'),
            'remember_token' => Str::random(10),
            'user_type' => 'patient',
            'phone_number' => '+639' . fake()->numerify('#########'),
            'status' => 'active',
            'is_approved' => true,
            'approval_status' => 'approved',
            'access_level' => 1,
        ];
    }

    /**
     * Indicate that the model's email address should be unverified.
     */
    public function unverified(): static
    {
        return $this->state(fn (array $attributes) => [
            'email_verified_at' => null,
        ]);
    }

    /**
     * Create a super admin user.
     */
    public function superAdmin(): static
    {
        return $this->state(fn (array $attributes) => [
            'tenant_id' => null,
            'user_type' => 'super_admin',
            'access_level' => 0,
            'is_approved' => true,
            'approval_status' => 'approved',
        ]);
    }

    /**
     * Create a clinic admin user.
     */
    public function clinicAdmin(): static
    {
        return $this->state(fn (array $attributes) => [
            'user_type' => 'clinic_admin',
            'access_level' => 1,
            'is_approved' => true,
            'approval_status' => 'approved',
        ]);
    }

    /**
     * Create a dermatologist user.
     */
    public function dermatologist(): static
    {
        return $this->state(fn (array $attributes) => [
            'user_type' => 'dermatologist',
            'access_level' => 1,
            'is_approved' => true,
            'approval_status' => 'approved',
        ]);
    }

    /**
     * Create a patient user.
     */
    public function patient(): static
    {
        return $this->state(fn (array $attributes) => [
            'user_type' => 'patient',
            'access_level' => 1,
            'date_of_birth' => fake()->date('Y-m-d', '-18 years'),
            'gender' => fake()->randomElement(['male', 'female']),
        ]);
    }

    /**
     * Set the tenant for this user.
     */
    public function forTenant(Tenant $tenant): static
    {
        return $this->state(fn (array $attributes) => [
            'tenant_id' => $tenant->id,
        ]);
    }

    /**
     * Create a pending approval user.
     */
    public function pendingApproval(): static
    {
        return $this->state(fn (array $attributes) => [
            'is_approved' => false,
            'approval_status' => 'pending',
        ]);
    }

    /**
     * Create a suspended user.
     */
    public function suspended(): static
    {
        return $this->state(fn (array $attributes) => [
            'status' => 'suspended',
        ]);
    }
}
