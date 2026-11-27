<?php

namespace Database\Factories;

use App\Models\CrmTag;
use App\Models\Tenant;
use Illuminate\Database\Eloquent\Factories\Factory;

class CrmTagFactory extends Factory
{
    protected $model = CrmTag::class;

    public function definition(): array
    {
        return [
            'tenant_id' => Tenant::factory(),
            'name' => fake()->unique()->word(),
            'color' => fake()->hexColor(),
        ];
    }

    public function forTenant(Tenant $tenant): static
    {
        return $this->state(fn () => ['tenant_id' => $tenant->id]);
    }
}
