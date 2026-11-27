<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Support\Facades\DB;

return new class extends Migration
{
    /**
     * Fix default salary component values for all existing tenants:
     *
     * 1. 13th Month Pay — apply_frequency: every_run → monthly
     *    (It's a yearly benefit, not a per-payslip line item)
     *
     * 2. Pag-IBIG Contribution — default_amount: 0 → 200
     *    (HDMF mandatory ₱200/month for employees earning above ₱1,500)
     *
     * 3. PhilHealth Contribution — percentage_value: 0/null → 0.025
     *    (5% of basic salary, employee pays 2.5%)
     */
    public function up(): void
    {
        // 1. Fix 13th Month Pay frequency
        DB::table('hr_salary_components')
            ->where('code', '13TH_MONTH')
            ->where('apply_frequency', 'every_run')
            ->update(['apply_frequency' => 'monthly']);

        // 2. Fix Pag-IBIG default amount (only if still at 0 — don't override manual changes)
        DB::table('hr_salary_components')
            ->where('code', 'PAGIBIG')
            ->where('default_amount', 0)
            ->update(['default_amount' => 200.00]);

        // 3. Fix PhilHealth percentage (only if not yet set)
        DB::table('hr_salary_components')
            ->where('code', 'PHILHEALTH')
            ->where(function ($query) {
                $query->whereNull('percentage_value')
                      ->orWhere('percentage_value', 0);
            })
            ->update([
                'computation_type'  => 'percentage',
                'percentage_base'   => 'basic_salary',
                'percentage_value'  => 0.0250,
            ]);
    }

    public function down(): void
    {
        DB::table('hr_salary_components')
            ->where('code', '13TH_MONTH')
            ->where('apply_frequency', 'monthly')
            ->update(['apply_frequency' => 'every_run']);

        DB::table('hr_salary_components')
            ->where('code', 'PAGIBIG')
            ->where('default_amount', 200.00)
            ->update(['default_amount' => 0]);

        DB::table('hr_salary_components')
            ->where('code', 'PHILHEALTH')
            ->where('percentage_value', 0.0250)
            ->update(['percentage_value' => 0]);
    }
};
