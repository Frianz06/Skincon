<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class DatabaseSeeder extends Seeder
{
    use WithoutModelEvents;

    /**
     * Reference data the application needs to function. Always seeded,
     * safe to run against production — no fabricated business records.
     */
    private const REFERENCE_SEEDERS = [
        RolePermissionSeeder::class,        // roles + permissions
        SuperAdminSeeder::class,            // platform administrator account
        PlatformSettingsSeeder::class,      // platform configuration
        DssSkinConditionsSeeder::class,     // DSS skin condition catalogue
        PhGovernmentDeductionsSeeder::class, // SSS / PhilHealth / Pag-IBIG tables
    ];

    /**
     * Standard per-tenant reference data. Runs for whichever tenants exist —
     * demo tenants when demo data is on, real ones otherwise.
     */
    private const TENANT_REFERENCE_SEEDERS = [
        HrLeaveTypeSeeder::class,
        HrDepartmentSeeder::class,
        HrSalaryComponentSeeder::class,
    ];

    /**
     * Mock data for demos and presentations. Only seeded when
     * SEED_DEMO_DATA=true.
     */
    private const DEMO_SEEDERS = [
        ComprehensiveDataSeeder::class,  // tenants, clinics, staff, patients, catalogue, transactions
        ProcurementDemoSeeder::class,    // suppliers, finance approver, PO chain, low stock
        DermatologistCredentialSeeder::class, // approved PRC credentials (must precede prescriptions)
        ClinicalDemoSeeder::class,       // diagnoses, prescriptions, appointment downpayments
    ];

    public function run(): void
    {
        $demoEnabled = (bool) config('seeding.demo_data');

        $this->command->info('Seeding reference data (always applied)...');
        $this->call(self::REFERENCE_SEEDERS);

        if ($demoEnabled) {
            $this->command->newLine();
            $this->command->info('SEED_DEMO_DATA=true — seeding mock/demo data...');
            $this->call(self::DEMO_SEEDERS[0]); // tenants must exist before tenant-scoped seeders
            $this->call(self::TENANT_REFERENCE_SEEDERS);
            $this->call(array_slice(self::DEMO_SEEDERS, 1));
        } else {
            // Real tenants still need their standard leave types, departments etc.
            $this->call(self::TENANT_REFERENCE_SEEDERS);

            $this->command->newLine();
            $this->command->warn('SEED_DEMO_DATA is disabled — no mock data was created.');
            $this->command->warn('Set SEED_DEMO_DATA=true in .env to populate demo tenants, clinics and transactions.');
        }

        $this->command->newLine();
        $this->command->info('Database seeding completed'
            . ($demoEnabled ? ' (including demo data).' : ' (reference data only).'));
    }
}
