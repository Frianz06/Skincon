<?php

namespace Database\Seeders;

use App\Models\HrLeaveType;
use App\Models\Tenant;
use Illuminate\Database\Seeder;

class HrLeaveTypeSeeder extends Seeder
{
    /**
     * Seed standard Philippine leave types for ALL active tenants.
     * Reuses HrLeaveType::createDefaultsForTenant() to avoid data duplication.
     */
    public function run(): void
    {
        $tenants = Tenant::where('is_active', true)->get();

        if ($tenants->isEmpty()) {
            $this->command->warn('No active tenants found. Skipping leave type seeding.');
            return;
        }

        $this->command->info("Seeding standard leave types for {$tenants->count()} tenant(s)...");

        foreach ($tenants as $tenant) {
            $created = HrLeaveType::createDefaultsForTenant($tenant->id);
            $this->command->info("  ✓ {$tenant->name}: {$created} created");
        }

        $this->command->info('Leave type seeding complete.');
    }
}
