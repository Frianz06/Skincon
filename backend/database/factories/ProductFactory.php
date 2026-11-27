<?php

namespace Database\Factories;

use App\Models\Clinic;
use App\Models\Tenant;
use Illuminate\Database\Eloquent\Factories\Factory;
use Illuminate\Support\Str;

/**
 * @extends \Illuminate\Database\Eloquent\Factories\Factory<\App\Models\Product>
 */
class ProductFactory extends Factory
{
    /**
     * Define the model's default state.
     *
     * @return array<string, mixed>
     */
    public function definition(): array
    {
        $name = fake()->words(3, true);
        $categories = ['Serum', 'Cream', 'Cleanser', 'Toner', 'Sunscreen', 'Moisturizer'];
        $brands = ['DermaCare', 'SkinPro', 'ClearSkin', 'GlowLab', 'PureDerm'];

        return [
            'tenant_id' => Tenant::factory(),
            'clinic_id' => Clinic::factory(),
            'sku' => 'PRD-' . strtoupper(Str::random(8)),
            'name' => ucwords($name),
            'slug' => Str::slug($name) . '-' . Str::random(5),
            'description' => fake()->paragraph(),
            'ingredients' => fake()->words(10, true),
            'category' => fake()->randomElement($categories),
            'brand' => fake()->randomElement($brands),
            'price' => fake()->randomFloat(2, 299, 5999),
            'discounted_price' => null,
            'stock_quantity' => fake()->numberBetween(0, 100),
            'low_stock_threshold' => 10,
            'prescription_required' => fake()->boolean(20),
            'is_active' => true,
            'is_featured' => fake()->boolean(30),
            'image_path' => null,
            'additional_images' => null,
            'usage_instructions' => fake()->paragraph(),
            'warnings' => fake()->boolean(50) ? fake()->sentence() : null,
            'size_volume' => fake()->randomElement(['30ml', '50ml', '100ml', '200ml']),
            'sort_order' => 0,
        ];
    }

    /**
     * Set the tenant for this product.
     */
    public function forTenant(Tenant $tenant): static
    {
        return $this->state(fn (array $attributes) => [
            'tenant_id' => $tenant->id,
        ]);
    }

    /**
     * Set the clinic for this product.
     */
    public function forClinic(Clinic $clinic): static
    {
        return $this->state(fn (array $attributes) => [
            'tenant_id' => $clinic->tenant_id,
            'clinic_id' => $clinic->id,
        ]);
    }

    /**
     * Indicate that the product is out of stock.
     */
    public function outOfStock(): static
    {
        return $this->state(fn (array $attributes) => [
            'stock_quantity' => 0,
        ]);
    }

    /**
     * Indicate that the product is low stock.
     */
    public function lowStock(): static
    {
        return $this->state(fn (array $attributes) => [
            'stock_quantity' => fake()->numberBetween(1, 9),
        ]);
    }

    /**
     * Indicate that the product is featured.
     */
    public function featured(): static
    {
        return $this->state(fn (array $attributes) => [
            'is_featured' => true,
        ]);
    }

    /**
     * Indicate that the product is inactive.
     */
    public function inactive(): static
    {
        return $this->state(fn (array $attributes) => [
            'is_active' => false,
        ]);
    }

    /**
     * Indicate that the product has a discount.
     */
    public function withDiscount(): static
    {
        return $this->state(function (array $attributes) {
            $price = $attributes['price'] ?? 1000;
            return [
                'discounted_price' => $price * 0.8, // 20% off
            ];
        });
    }
}
