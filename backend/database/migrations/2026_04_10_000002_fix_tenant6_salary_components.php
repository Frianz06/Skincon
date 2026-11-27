<?php

use App\Models\HrSalaryComponent;
use App\Models\Tenant;
use Illuminate\Database\Migrations\Migration;
use Illuminate\Support\Facades\DB;

return new class extends Migration
{
    /**
     * Fix Tenant 6 (Guinevere Bailey / Carter Estes) salary components:
     *
     * 1. Pag-IBIG ₱100 → ₱200  (HDMF mandatory ₱200/month; was set at ₱100)
     * 2. Add missing components via createDefaultsForTenant()
     *    Missing: BASIC, OT_PAY, HOL_PAY, NIGHT_DIFF, TRANSPO, MEAL, RICE,
     *             CLOTHING, 13TH_MONTH, TAX, CO_LOAN, LATE_UT, ABSENT
     *    Skips: SSS, PHILHEALTH, PAGIBIG, WTAX, SSS_LOAN, PAGIBIG_LOAN,
     *            CASH_ADV, RICE_ALLOW, TRANSPO_ALLOW (already exist)
     *
     * Also applies same Pag-IBIG fix to ALL tenants where it is still ₱100.
     */
    public function up(): void
    {
        // 1. Fix Pag-IBIG: ₱100 → ₱200 for any tenant where it was set to ₱100
        //    (HDMF mandatory is ₱200/month regardless of pay frequency)
        DB::table('hr_salary_components')
            ->where('code', 'PAGIBIG')
            ->where('default_amount', 100)
            ->update(['default_amount' => 200.00]);

        // 2. Add missing components for every active tenant (idempotent — skips existing codes)
        $tenants = Tenant::where('is_active', true)->get();
        foreach ($tenants as $tenant) {
            HrSalaryComponent::createDefaultsForTenant($tenant->id);
        }

        // 3. Fix 13th Month Pay frequency across all tenants that still have every_run
        //    (already handled by migration 000001, but createDefaultsForTenant seeds
        //     new records with 'monthly' so this covers the newly created ones)
        DB::table('hr_salary_components')
            ->where('code', '13TH_MONTH')
            ->where('apply_frequency', 'every_run')
            ->update(['apply_frequency' => 'monthly']);
    }

    public function down(): void
    {
        // Revert Pag-IBIG back to ₱100 only for records that were ₱100
        // (cannot reliably distinguish from records that were ₱0 and upgraded to ₱200 by migration 000001)
        // Safe to leave as-is; ₱200 is the correct value.
    }
};
