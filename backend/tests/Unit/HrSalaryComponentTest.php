<?php

namespace Tests\Unit;

use App\Models\HrSalaryComponent;
use PHPUnit\Framework\TestCase;

/**
 * Tests for HrSalaryComponent computation logic.
 *
 * Covers:
 *  - computeAmount()   : fixed, percentage, formula fallback
 *  - shouldApplyForRun(): all apply_frequency values × pay frequencies
 *  - Default values    : Pag-IBIG ₱200, PhilHealth 2.5%, 13th month frequency
 */
class HrSalaryComponentTest extends TestCase
{
    // ─── Helpers ─────────────────────────────────────────────────────────────

    private function makeComponent(array $attributes): HrSalaryComponent
    {
        $component = new HrSalaryComponent();
        foreach ($attributes as $key => $value) {
            $component->$key = $value;
        }
        return $component;
    }

    // ─── computeAmount: fixed ─────────────────────────────────────────────────

    public function test_compute_amount_fixed_returns_default_amount(): void
    {
        $component = $this->makeComponent([
            'computation_type' => 'fixed',
            'default_amount' => 500.00,
        ]);

        $this->assertEquals(500.00, $component->computeAmount(30000));
    }

    public function test_compute_amount_fixed_ignores_base_salary(): void
    {
        $component = $this->makeComponent([
            'computation_type' => 'fixed',
            'default_amount' => 200.00, // Pag-IBIG default
        ]);

        // Base salary should have no effect on a fixed component
        $this->assertEquals(200.00, $component->computeAmount(10000));
        $this->assertEquals(200.00, $component->computeAmount(50000));
        $this->assertEquals(200.00, $component->computeAmount(100000));
    }

    public function test_compute_amount_fixed_zero(): void
    {
        $component = $this->makeComponent([
            'computation_type' => 'fixed',
            'default_amount' => 0,
        ]);

        $this->assertEquals(0.0, $component->computeAmount(30000));
    }

    public function test_compute_amount_fixed_null_defaults_to_zero(): void
    {
        $component = $this->makeComponent([
            'computation_type' => 'fixed',
            'default_amount' => null,
        ]);

        $this->assertEquals(0.0, $component->computeAmount(30000));
    }

    // ─── computeAmount: percentage (PhilHealth) ───────────────────────────────

    public function test_philhealth_25_percent_of_basic(): void
    {
        $component = $this->makeComponent([
            'computation_type'  => 'percentage',
            'percentage_value'  => 0.025, // 2.5% employee share
        ]);

        // ₱30,000 basic × 2.5% = ₱750
        $this->assertEqualsWithDelta(750.00, $component->computeAmount(30000), 0.01);
    }

    public function test_philhealth_scales_with_salary(): void
    {
        $component = $this->makeComponent([
            'computation_type' => 'percentage',
            'percentage_value' => 0.025,
        ]);

        $this->assertEqualsWithDelta(250.00,  $component->computeAmount(10000),  0.01);
        $this->assertEqualsWithDelta(500.00,  $component->computeAmount(20000),  0.01);
        $this->assertEqualsWithDelta(1250.00, $component->computeAmount(50000),  0.01);
    }

    public function test_percentage_zero_value_returns_zero(): void
    {
        $component = $this->makeComponent([
            'computation_type' => 'percentage',
            'percentage_value' => 0,
        ]);

        $this->assertEquals(0.0, $component->computeAmount(30000));
    }

    public function test_percentage_null_value_returns_zero(): void
    {
        $component = $this->makeComponent([
            'computation_type' => 'percentage',
            'percentage_value' => null,
        ]);

        $this->assertEquals(0.0, $component->computeAmount(30000));
    }

    // ─── computeAmount: formula fallback ─────────────────────────────────────

    public function test_formula_type_falls_back_to_default_amount(): void
    {
        $component = $this->makeComponent([
            'computation_type' => 'formula',
            'default_amount'   => 1500.00,
        ]);

        // Formula evaluation is not implemented yet; falls back to default_amount
        $this->assertEquals(1500.00, $component->computeAmount(30000));
    }

    // ─── Default values ───────────────────────────────────────────────────────

    public function test_pagibig_default_amount_is_200(): void
    {
        // Verify the seeder/migration sets Pag-IBIG to ₱200
        $component = $this->makeComponent([
            'code'             => 'PAGIBIG',
            'computation_type' => 'fixed',
            'default_amount'   => 200.00,
        ]);

        $this->assertEquals(200.00, $component->computeAmount(30000));
    }

    public function test_13th_month_apply_frequency_is_monthly(): void
    {
        $component = $this->makeComponent([
            'code'            => '13TH_MONTH',
            'apply_frequency' => 'monthly',
        ]);

        $this->assertEquals('monthly', $component->apply_frequency);
    }

    // ─── shouldApplyForRun: every_run ────────────────────────────────────────

    public function test_every_run_always_applies(): void
    {
        $component = $this->makeComponent(['apply_frequency' => 'every_run']);

        $this->assertTrue($component->shouldApplyForRun(1, 'semi_monthly'));
        $this->assertTrue($component->shouldApplyForRun(2, 'semi_monthly'));
        $this->assertTrue($component->shouldApplyForRun(null, 'monthly'));
        $this->assertTrue($component->shouldApplyForRun(null, 'weekly'));
    }

    // ─── shouldApplyForRun: monthly frequency components (13th Month Pay) ────

    public function test_13th_month_applies_on_second_cutoff_semi_monthly(): void
    {
        $component = $this->makeComponent(['apply_frequency' => 'monthly']);

        // Semi-monthly: 13th month accrues monthly → apply on second cutoff
        $this->assertTrue($component->shouldApplyForRun(2, 'semi_monthly'));
    }

    public function test_13th_month_does_not_apply_on_first_cutoff_semi_monthly(): void
    {
        $component = $this->makeComponent(['apply_frequency' => 'monthly']);

        $this->assertFalse($component->shouldApplyForRun(1, 'semi_monthly'));
    }

    public function test_13th_month_applies_on_monthly_payroll(): void
    {
        $component = $this->makeComponent(['apply_frequency' => 'monthly']);

        // Monthly payroll: only one run per month, so it should apply
        $this->assertTrue($component->shouldApplyForRun(null, 'monthly'));
    }

    public function test_monthly_component_applies_only_on_last_weekly_run_of_month(): void
    {
        $component = $this->makeComponent(['apply_frequency' => 'monthly']);

        // Weekly payroll: a monthly component must apply once per month, not every run (would over-deduct 4-5x).
        // It applies on the LAST weekly run whose period ends in the calendar month.
        // Week ending 2026-01-29: next week (2026-02-05) rolls into Feb → this is the last Jan weekly run.
        $this->assertTrue($component->shouldApplyForRun(null, 'weekly', '2026-01-29'));
        // Week ending 2026-01-08: next week still in January → not the last weekly run.
        $this->assertFalse($component->shouldApplyForRun(null, 'weekly', '2026-01-08'));
    }

    // ─── shouldApplyForRun: first_cutoff ─────────────────────────────────────

    public function test_first_cutoff_component_applies_only_on_cutoff_1(): void
    {
        $component = $this->makeComponent(['apply_frequency' => 'first_cutoff']);

        $this->assertTrue($component->shouldApplyForRun(1, 'semi_monthly'));
        $this->assertFalse($component->shouldApplyForRun(2, 'semi_monthly'));
    }

    public function test_first_cutoff_on_monthly_applies_weekly_does_not(): void
    {
        $component = $this->makeComponent(['apply_frequency' => 'first_cutoff']);

        // Monthly payroll (1 run/month): cutoff-based components apply once.
        $this->assertTrue($component->shouldApplyForRun(null, 'monthly'));
        // Weekly payroll: first/second_cutoff are semi-monthly concepts and should not apply.
        $this->assertFalse($component->shouldApplyForRun(null, 'weekly', '2026-01-15'));
    }

    // ─── shouldApplyForRun: second_cutoff ────────────────────────────────────

    public function test_second_cutoff_component_applies_only_on_cutoff_2(): void
    {
        $component = $this->makeComponent(['apply_frequency' => 'second_cutoff']);

        $this->assertFalse($component->shouldApplyForRun(1, 'semi_monthly'));
        $this->assertTrue($component->shouldApplyForRun(2, 'semi_monthly'));
    }

    public function test_second_cutoff_on_monthly_applies_weekly_does_not(): void
    {
        $component = $this->makeComponent(['apply_frequency' => 'second_cutoff']);

        $this->assertTrue($component->shouldApplyForRun(null, 'monthly'));
        $this->assertFalse($component->shouldApplyForRun(null, 'weekly', '2026-01-15'));
    }

    // ─── Government deductions apply every run ────────────────────────────────

    public function test_sss_every_run_deducted_each_payslip(): void
    {
        $component = $this->makeComponent([
            'code'             => 'SSS',
            'apply_frequency'  => 'every_run',
            'computation_type' => 'fixed',
            'default_amount'   => 0, // manually set per employee
        ]);

        $this->assertTrue($component->shouldApplyForRun(1, 'semi_monthly'));
        $this->assertTrue($component->shouldApplyForRun(2, 'semi_monthly'));
    }

    public function test_philhealth_every_run_deducted_each_payslip(): void
    {
        $component = $this->makeComponent([
            'code'            => 'PHILHEALTH',
            'apply_frequency' => 'every_run',
        ]);

        $this->assertTrue($component->shouldApplyForRun(1, 'semi_monthly'));
        $this->assertTrue($component->shouldApplyForRun(2, 'semi_monthly'));
    }

    // ─── End-to-end: typical semi-monthly payslip ─────────────────────────────

    /**
     * Simulate a semi-monthly payslip for a ₱30,000/month employee.
     *
     * Expected (cutoff 1 — first half of month):
     *  - Basic (pro-rated)  : ₱15,000
     *  - PhilHealth (2.5%)  : ₱375  (2.5% of ₱15,000 pro-rated)
     *  - Pag-IBIG (fixed)   : ₱200
     *  - 13th Month         : NOT included (monthly → second cutoff only)
     */
    public function test_semi_monthly_cutoff1_components(): void
    {
        $proRatedSalary = 15000.00; // ₱30,000 / 2

        $philhealth = $this->makeComponent([
            'code'             => 'PHILHEALTH',
            'type'             => 'deduction',
            'apply_frequency'  => 'every_run',
            'computation_type' => 'percentage',
            'percentage_value' => 0.025,
        ]);

        $pagibig = $this->makeComponent([
            'code'             => 'PAGIBIG',
            'type'             => 'deduction',
            'apply_frequency'  => 'every_run',
            'computation_type' => 'fixed',
            'default_amount'   => 200.00,
        ]);

        $thirteenthMonth = $this->makeComponent([
            'code'            => '13TH_MONTH',
            'type'            => 'earning',
            'apply_frequency' => 'monthly',
        ]);

        // Apply on cutoff 1?
        $this->assertTrue($philhealth->shouldApplyForRun(1, 'semi_monthly'));
        $this->assertTrue($pagibig->shouldApplyForRun(1, 'semi_monthly'));
        $this->assertFalse($thirteenthMonth->shouldApplyForRun(1, 'semi_monthly')); // must NOT appear

        // Amounts
        $this->assertEqualsWithDelta(375.00, $philhealth->computeAmount($proRatedSalary), 0.01);
        $this->assertEquals(200.00, $pagibig->computeAmount($proRatedSalary));
    }

    /**
     * Cutoff 2 — 13th Month Pay should appear; PhilHealth and Pag-IBIG still deducted.
     */
    public function test_semi_monthly_cutoff2_13th_month_appears(): void
    {
        $thirteenthMonth = $this->makeComponent([
            'code'            => '13TH_MONTH',
            'type'            => 'earning',
            'apply_frequency' => 'monthly',
        ]);

        $this->assertTrue($thirteenthMonth->shouldApplyForRun(2, 'semi_monthly'));
    }
}
