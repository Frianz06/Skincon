<?php

namespace Database\Seeders;

use App\Models\HrSalaryComponent;
use App\Models\Tenant;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;

/**
 * Seeds and standardizes salary components for ALL active tenants.
 *
 * Safe to re-run at any time:
 *   - Creates any missing components via createDefaultsForTenant()
 *   - Syncs frequencies and values on existing components to the current standard
 *   - Deactivates legacy/duplicate codes (WTAX, RICE_ALLOW, TRANSPO_ALLOW)
 */
class HrSalaryComponentSeeder extends Seeder
{
    /**
     * Standard frequency and value overrides applied to every tenant.
     * Only fields listed here are touched on existing records.
     */
    private const STANDARDS = [
        // Government deductions — frequency is the critical field
        'SSS'          => ['apply_frequency' => 'second_cutoff'],
        'PHILHEALTH'   => ['apply_frequency' => 'every_run', 'computation_type' => 'percentage', 'percentage_base' => 'basic_salary', 'percentage_value' => 0.0250],
        'PAGIBIG'      => ['apply_frequency' => 'second_cutoff', 'default_amount' => 200],
        'TAX'          => ['apply_frequency' => 'second_cutoff'],
        // 13th Month — yearly (PD 851: released on or before December 24)
        '13TH_MONTH'   => ['apply_frequency' => 'yearly'],
        // Loans — every payslip
        'SSS_LOAN'     => ['apply_frequency' => 'every_run'],
        'PAGIBIG_LOAN' => ['apply_frequency' => 'every_run'],
        'CO_LOAN'      => ['apply_frequency' => 'every_run'],
        'CASH_ADV'     => ['apply_frequency' => 'every_run'],
        // Rice subsidy default = 0 (clinics configure their own amount)
        'RICE'         => ['default_amount' => 0],
    ];

    /** Legacy codes that should be deactivated on all tenants. */
    private const DEACTIVATE = ['WTAX', 'RICE_ALLOW', 'TRANSPO_ALLOW'];

    public function run(): void
    {
        $tenants = Tenant::where('is_active', true)->get();

        if ($tenants->isEmpty()) {
            $this->command->warn('No active tenants found. Skipping.');
            return;
        }

        $this->command->info("Processing salary components for {$tenants->count()} tenant(s)...");

        foreach ($tenants as $tenant) {
            // Step 1: Create any missing components
            $created = HrSalaryComponent::createDefaultsForTenant($tenant->id);

            // Step 2: Sync standard frequencies/values on existing components
            $synced = 0;
            foreach (self::STANDARDS as $code => $updates) {
                $affected = HrSalaryComponent::withoutGlobalScopes()
                    ->where('tenant_id', $tenant->id)
                    ->where('code', $code)
                    ->update($updates);
                $synced += $affected;
            }

            // Step 3: Deactivate legacy duplicate codes
            HrSalaryComponent::withoutGlobalScopes()
                ->where('tenant_id', $tenant->id)
                ->whereIn('code', self::DEACTIVATE)
                ->update(['is_active' => false]);

            $this->command->info("  ✓ {$tenant->name}: {$created} created, {$synced} synced");
        }

        $this->command->info('Salary component seeding complete.');
    }
}
