<?php

namespace Database\Seeders;

use App\Models\HrSalaryComponent;
use App\Models\Tenant;
use Illuminate\Database\Seeder;

/**
 * Seeds Philippine government-mandated deductions for all tenants.
 *
 * These are configurable — amounts/rates can be changed in HR > Salary Components.
 * Apply frequency is set to 'second_cutoff' (deducted on 16th-end payroll only).
 *
 * PH Mandatory Deductions (2025 rates):
 * - SSS: Bracket-based (simplified as fixed amount, configurable per employee via component)
 * - PhilHealth: 5% of basic salary, employee share = 2.5%
 * - Pag-IBIG: 2% of basic salary, capped at ₱100/month
 * - Withholding Tax: Progressive (simplified as percentage, adjust per bracket)
 */
class PhGovernmentDeductionsSeeder extends Seeder
{
    public function run(): void
    {
        $tenants = Tenant::all();

        foreach ($tenants as $tenant) {
            $this->seedForTenant($tenant->id);
        }
    }

    public function seedForTenant(int $tenantId): void
    {
        $components = [
            // ─── Government Mandatory Deductions ────────────────
            [
                'name' => 'SSS Contribution',
                'code' => 'SSS',
                'type' => 'deduction',
                'category' => 'government',
                'is_taxable' => false,
                'is_mandatory' => true,
                'apply_frequency' => 'second_cutoff',
                'computation_type' => 'fixed',
                'default_amount' => 900.00, // Default for ~₱25k salary bracket, adjust per employee
                'is_active' => true,
                'sort_order' => 1,
            ],
            [
                'name' => 'PhilHealth Contribution',
                'code' => 'PHILHEALTH',
                'type' => 'deduction',
                'category' => 'government',
                'is_taxable' => false,
                'is_mandatory' => true,
                'apply_frequency' => 'second_cutoff',
                'computation_type' => 'percentage',
                'percentage_value' => 0.025, // 2.5% employee share (total 5%, split 50/50)
                'percentage_base' => 'basic_salary',
                'is_active' => true,
                'sort_order' => 2,
            ],
            [
                'name' => 'Pag-IBIG Contribution',
                'code' => 'PAGIBIG',
                'type' => 'deduction',
                'category' => 'government',
                'is_taxable' => false,
                'is_mandatory' => true,
                'apply_frequency' => 'second_cutoff',
                'computation_type' => 'fixed',
                'default_amount' => 100.00, // Standard ₱100/month cap
                'is_active' => true,
                'sort_order' => 3,
            ],
            [
                'name' => 'Withholding Tax',
                'code' => 'WTAX',
                'type' => 'deduction',
                'category' => 'tax',
                'is_taxable' => false,
                'is_mandatory' => true,
                'apply_frequency' => 'second_cutoff',
                'computation_type' => 'fixed',
                'default_amount' => 0.00, // Set per employee's tax bracket
                'is_active' => true,
                'sort_order' => 4,
            ],

            // ─── Common Optional Deductions ─────────────────────
            [
                'name' => 'SSS Loan',
                'code' => 'SSS_LOAN',
                'type' => 'deduction',
                'category' => 'loan',
                'is_taxable' => false,
                'is_mandatory' => false,
                'apply_frequency' => 'second_cutoff',
                'computation_type' => 'fixed',
                'default_amount' => 0.00,
                'is_active' => false, // Enable when needed
                'sort_order' => 10,
            ],
            [
                'name' => 'Pag-IBIG Loan',
                'code' => 'PAGIBIG_LOAN',
                'type' => 'deduction',
                'category' => 'loan',
                'is_taxable' => false,
                'is_mandatory' => false,
                'apply_frequency' => 'second_cutoff',
                'computation_type' => 'fixed',
                'default_amount' => 0.00,
                'is_active' => false,
                'sort_order' => 11,
            ],
            [
                'name' => 'Cash Advance',
                'code' => 'CASH_ADV',
                'type' => 'deduction',
                'category' => 'loan',
                'is_taxable' => false,
                'is_mandatory' => false,
                'apply_frequency' => 'every_run',
                'computation_type' => 'fixed',
                'default_amount' => 0.00,
                'is_active' => false,
                'sort_order' => 12,
            ],

            // ─── Common Earnings/Allowances ─────────────────────
            [
                'name' => 'Rice Allowance',
                'code' => 'RICE_ALLOW',
                'type' => 'earning',
                'category' => 'allowance',
                'is_taxable' => false,
                'is_mandatory' => false,
                'apply_frequency' => 'every_run',
                'computation_type' => 'fixed',
                'default_amount' => 0.00,
                'is_active' => false,
                'sort_order' => 20,
            ],
            [
                'name' => 'Transportation Allowance',
                'code' => 'TRANSPO_ALLOW',
                'type' => 'earning',
                'category' => 'allowance',
                'is_taxable' => false,
                'is_mandatory' => false,
                'apply_frequency' => 'every_run',
                'computation_type' => 'fixed',
                'default_amount' => 0.00,
                'is_active' => false,
                'sort_order' => 21,
            ],
        ];

        foreach ($components as $component) {
            HrSalaryComponent::firstOrCreate(
                ['tenant_id' => $tenantId, 'code' => $component['code']],
                array_merge($component, ['tenant_id' => $tenantId])
            );
        }
    }
}
