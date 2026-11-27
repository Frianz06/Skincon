<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Support\Facades\DB;

/**
 * Standardize salary component frequencies for all existing tenants.
 *
 * Root causes being fixed:
 *
 * 1. SSS (fixed amount) was every_run → deducted twice/month for semi-monthly payroll
 *    Fix: second_cutoff — deduct once per month
 *
 * 2. PhilHealth (percentage) was second_cutoff on T6 → only ₱375/month instead of ₱750
 *    Fix: every_run — 2.5% × pro-rated × 2 payslips = correct monthly total
 *
 * 3. Pag-IBIG (fixed ₱200) was every_run → ₱400/month instead of ₱200
 *    Fix: second_cutoff — deduct once per month
 *
 * 4. TAX (fixed) was every_run → computed twice/month
 *    Fix: second_cutoff — compute once per month
 *
 * 5. WTAX exists on all tenants (legacy duplicate of TAX)
 *    Fix: deactivate — TAX is the canonical withholding tax code
 *
 * 6. RICE_ALLOW / TRANSPO_ALLOW are legacy codes from old seeder (already inactive)
 *    Fix: deactivate — RICE and TRANSPO are the canonical codes
 *
 * 7. Loan components had mixed second_cutoff/every_run
 *    Fix: every_run — loan repayments are deducted every payslip
 *
 * 8. Rice Subsidy default_amount was ₱2,000 (seeder default)
 *    Fix: ₱0 — clinics set their own subsidy amount; ₱2,000 appearing on every payslip
 *    surprised owners who hadn't configured it. Set to 0 so it only appears when set.
 */
return new class extends Migration
{
    public function up(): void
    {
        // ── 1. SSS: every_run → second_cutoff ────────────────────
        DB::table('hr_salary_components')
            ->where('code', 'SSS')
            ->where('apply_frequency', 'every_run')
            ->update(['apply_frequency' => 'second_cutoff']);

        // ── 2. PhilHealth: second_cutoff → every_run ─────────────
        //    (percentage-based components must run every payslip
        //     so that 2.5% × pro-rated × 2 = correct monthly total)
        DB::table('hr_salary_components')
            ->where('code', 'PHILHEALTH')
            ->where('apply_frequency', 'second_cutoff')
            ->update(['apply_frequency' => 'every_run']);

        // ── 3. Pag-IBIG: every_run → second_cutoff ───────────────
        DB::table('hr_salary_components')
            ->where('code', 'PAGIBIG')
            ->where('apply_frequency', 'every_run')
            ->update(['apply_frequency' => 'second_cutoff']);

        // ── 4. Withholding Tax: every_run → second_cutoff ────────
        DB::table('hr_salary_components')
            ->where('code', 'TAX')
            ->where('apply_frequency', 'every_run')
            ->update(['apply_frequency' => 'second_cutoff']);

        // ── 5. Deactivate WTAX (duplicate of TAX) ────────────────
        DB::table('hr_salary_components')
            ->where('code', 'WTAX')
            ->update(['is_active' => false]);

        // ── 6. Deactivate legacy allowance codes ─────────────────
        DB::table('hr_salary_components')
            ->whereIn('code', ['RICE_ALLOW', 'TRANSPO_ALLOW'])
            ->update(['is_active' => false]);

        // ── 7. Loans: standardize to every_run ───────────────────
        DB::table('hr_salary_components')
            ->whereIn('code', ['SSS_LOAN', 'PAGIBIG_LOAN', 'CO_LOAN', 'CASH_ADV'])
            ->where('apply_frequency', 'second_cutoff')
            ->update(['apply_frequency' => 'every_run']);

        // ── 8. Rice Subsidy: reset default to ₱0 ─────────────────
        //    Clinics that want to give ₱2,000 can set it manually.
        //    ₱0 means the component is present but won't appear on
        //    payslips until configured — avoids surprise deductions.
        DB::table('hr_salary_components')
            ->where('code', 'RICE')
            ->where('default_amount', 2000)
            ->update(['default_amount' => 0]);
    }

    public function down(): void
    {
        DB::table('hr_salary_components')->where('code', 'SSS')->where('apply_frequency', 'second_cutoff')->update(['apply_frequency' => 'every_run']);
        DB::table('hr_salary_components')->where('code', 'PHILHEALTH')->where('apply_frequency', 'every_run')->update(['apply_frequency' => 'second_cutoff']);
        DB::table('hr_salary_components')->where('code', 'PAGIBIG')->where('apply_frequency', 'second_cutoff')->update(['apply_frequency' => 'every_run']);
        DB::table('hr_salary_components')->where('code', 'TAX')->where('apply_frequency', 'second_cutoff')->update(['apply_frequency' => 'every_run']);
        DB::table('hr_salary_components')->whereIn('code', ['WTAX', 'RICE_ALLOW', 'TRANSPO_ALLOW'])->update(['is_active' => true]);
        DB::table('hr_salary_components')->where('code', 'RICE')->where('default_amount', 0)->update(['default_amount' => 2000]);
    }
};
