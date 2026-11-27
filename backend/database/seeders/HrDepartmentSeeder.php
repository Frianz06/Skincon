<?php

namespace Database\Seeders;

use App\Models\HrDepartment;
use App\Models\Tenant;
use Illuminate\Database\Seeder;

class HrDepartmentSeeder extends Seeder
{
    /**
     * Seed default departments and positions.
     *
     * Creates defaults for:
     * - Internal (tenant_id = null) for super_admin/platform staff
     * - All existing active tenants that don't have them yet
     */
    public function run(): void
    {
        // 1. Internal (super_admin) departments
        $internalCreated = HrDepartment::createDefaultsForTenant(null);
        $this->command->info("Created {$internalCreated} internal (platform) department(s) with positions.");

        // 2. Backfill for all existing tenants
        $tenants = Tenant::where('is_active', true)->get();
        $totalTenants = 0;
        $totalDepts = 0;

        foreach ($tenants as $tenant) {
            $created = HrDepartment::createDefaultsForTenant($tenant->id);
            if ($created > 0) {
                $totalTenants++;
                $totalDepts += $created;
                $this->command->info("  Tenant #{$tenant->id} ({$tenant->name}): created {$created} department(s)");
            }
        }

        if ($totalTenants > 0) {
            $this->command->info("Backfilled {$totalDepts} department(s) across {$totalTenants} tenant(s).");
        } else {
            $this->command->info('All tenants already have default departments.');
        }
    }
}
