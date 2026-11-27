<?php

namespace Database\Seeders;

/**
 * Guards a seeder that only produces mock/demo records.
 *
 * Seeders using this trait refuse to run when SEED_DEMO_DATA is disabled, so
 * mock data cannot reach a production database even if the seeder is invoked
 * directly with `php artisan db:seed --class=...`.
 */
trait SkipsWhenDemoDataDisabled
{
    protected function demoDataDisabled(): bool
    {
        if (config('seeding.demo_data')) {
            return false;
        }

        $name = class_basename(static::class);
        $this->command?->warn("  ⊘ {$name} skipped — SEED_DEMO_DATA is disabled (set SEED_DEMO_DATA=true in .env to seed mock data).");

        return true;
    }
}
