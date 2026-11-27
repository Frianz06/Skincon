<?php

namespace App\Models;

use App\Traits\Auditable;
use App\Traits\BelongsToTenant;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class HrSalaryComponent extends Model
{
    use HasFactory, BelongsToTenant, Auditable;

    protected $table = 'hr_salary_components';

    protected $fillable = [
        'tenant_id',
        'name',
        'code',
        'type',
        'category',
        'is_taxable',
        'is_mandatory',
        'apply_frequency',
        'computation_type',
        'default_amount',
        'percentage_base',
        'percentage_value',
        'formula',
        'sort_order',
        'is_active',
    ];

    protected function casts(): array
    {
        return [
            'is_taxable' => 'boolean',
            'is_mandatory' => 'boolean',
            'is_active' => 'boolean',
            'default_amount' => 'decimal:2',
            'percentage_value' => 'decimal:4',
        ];
    }

    protected array $auditEvents = ['created', 'updated'];

    // ─── Relationships ────────────────────────────────────────

    public function tenant(): BelongsTo
    {
        return $this->belongsTo(Tenant::class);
    }

    // ─── Scopes ───────────────────────────────────────────────

    public function scopeActive($query)
    {
        return $query->where('is_active', true);
    }

    public function scopeEarnings($query)
    {
        return $query->where('type', 'earning');
    }

    public function scopeDeductions($query)
    {
        return $query->where('type', 'deduction');
    }

    public function scopeMandatory($query)
    {
        return $query->where('is_mandatory', true);
    }

    public function scopeOrdered($query)
    {
        return $query->orderBy('sort_order')->orderBy('name');
    }

    // ─── Helpers ──────────────────────────────────────────────

    public function isEarning(): bool
    {
        return $this->type === 'earning';
    }

    public function isDeduction(): bool
    {
        return $this->type === 'deduction';
    }

    /**
     * Seed default Philippine salary components for a newly created tenant.
     * Skips any component whose code already exists for that tenant.
     *
     * @return int Number of components created
     */
    public static function createDefaultsForTenant(int $tenantId): int
    {
        // ─────────────────────────────────────────────────────────────────
        // Frequency guide:
        //   every_run    – deducted/paid on every payslip
        //   second_cutoff – once per month on the 2nd payslip (for semi-monthly)
        //   yearly       – only on the December payroll run (PD 851)
        //
        // Government deduction rules (semi-monthly payroll):
        //   PhilHealth : every_run  – 2.5% × pro-rated × 2 = correct monthly total
        //   SSS        : second_cutoff – fixed amount deducted once per month
        //   Pag-IBIG   : second_cutoff – fixed ₱200 deducted once per month
        //   Tax        : second_cutoff – computed once per month
        // ─────────────────────────────────────────────────────────────────
        $defaults = [
            // ─── EARNINGS ─────────────────────────────────────────
            ['name' => 'Basic Salary',              'code' => 'BASIC',        'type' => 'earning',   'category' => 'basic',      'is_taxable' => true,  'is_mandatory' => true,  'apply_frequency' => 'every_run',     'computation_type' => 'fixed',      'default_amount' => 0,    'sort_order' => 1],
            ['name' => 'Overtime Pay',              'code' => 'OT_PAY',       'type' => 'earning',   'category' => 'allowance',  'is_taxable' => true,  'is_mandatory' => false, 'apply_frequency' => 'every_run',     'computation_type' => 'fixed',      'default_amount' => 0,    'sort_order' => 2],
            ['name' => 'Holiday Pay',               'code' => 'HOL_PAY',      'type' => 'earning',   'category' => 'allowance',  'is_taxable' => true,  'is_mandatory' => false, 'apply_frequency' => 'every_run',     'computation_type' => 'fixed',      'default_amount' => 0,    'sort_order' => 3],
            ['name' => 'Night Differential',        'code' => 'NIGHT_DIFF',   'type' => 'earning',   'category' => 'allowance',  'is_taxable' => true,  'is_mandatory' => false, 'apply_frequency' => 'every_run',     'computation_type' => 'fixed',      'default_amount' => 0,    'sort_order' => 4],
            ['name' => 'Transportation Allowance',  'code' => 'TRANSPO',      'type' => 'earning',   'category' => 'allowance',  'is_taxable' => false, 'is_mandatory' => false, 'apply_frequency' => 'every_run',     'computation_type' => 'fixed',      'default_amount' => 0,    'sort_order' => 5],
            ['name' => 'Meal Allowance',            'code' => 'MEAL',         'type' => 'earning',   'category' => 'allowance',  'is_taxable' => false, 'is_mandatory' => false, 'apply_frequency' => 'every_run',     'computation_type' => 'fixed',      'default_amount' => 0,    'sort_order' => 6],
            ['name' => 'Rice Subsidy',              'code' => 'RICE',         'type' => 'earning',   'category' => 'allowance',  'is_taxable' => false, 'is_mandatory' => false, 'apply_frequency' => 'every_run',     'computation_type' => 'fixed',      'default_amount' => 0,    'sort_order' => 7],
            ['name' => 'Clothing Allowance',        'code' => 'CLOTHING',     'type' => 'earning',   'category' => 'allowance',  'is_taxable' => false, 'is_mandatory' => false, 'apply_frequency' => 'every_run',     'computation_type' => 'fixed',      'default_amount' => 0,    'sort_order' => 8],
            ['name' => '13th Month Pay',            'code' => '13TH_MONTH',   'type' => 'earning',   'category' => 'bonus',      'is_taxable' => false, 'is_mandatory' => true,  'apply_frequency' => 'yearly',        'computation_type' => 'fixed',      'default_amount' => 0,    'sort_order' => 9],
            // ─── DEDUCTIONS — Government ──────────────────────────
            ['name' => 'SSS Contribution',          'code' => 'SSS',          'type' => 'deduction', 'category' => 'government', 'is_taxable' => false, 'is_mandatory' => true,  'apply_frequency' => 'second_cutoff', 'computation_type' => 'fixed',      'default_amount' => 0,    'sort_order' => 20],
            ['name' => 'PhilHealth Contribution',   'code' => 'PHILHEALTH',   'type' => 'deduction', 'category' => 'government', 'is_taxable' => false, 'is_mandatory' => true,  'apply_frequency' => 'every_run',     'computation_type' => 'percentage', 'default_amount' => 0,    'sort_order' => 21, 'percentage_base' => 'basic_salary', 'percentage_value' => 0.0250],
            ['name' => 'Pag-IBIG Contribution',     'code' => 'PAGIBIG',      'type' => 'deduction', 'category' => 'government', 'is_taxable' => false, 'is_mandatory' => true,  'apply_frequency' => 'second_cutoff', 'computation_type' => 'fixed',      'default_amount' => 200,  'sort_order' => 22],
            ['name' => 'Withholding Tax',           'code' => 'TAX',          'type' => 'deduction', 'category' => 'tax',        'is_taxable' => false, 'is_mandatory' => true,  'apply_frequency' => 'second_cutoff', 'computation_type' => 'fixed',      'default_amount' => 0,    'sort_order' => 23],
            // ─── DEDUCTIONS — Loans ───────────────────────────────
            ['name' => 'SSS Loan',                  'code' => 'SSS_LOAN',     'type' => 'deduction', 'category' => 'loan',       'is_taxable' => false, 'is_mandatory' => false, 'apply_frequency' => 'every_run',     'computation_type' => 'fixed',      'default_amount' => 0,    'sort_order' => 30],
            ['name' => 'Pag-IBIG Loan',             'code' => 'PAGIBIG_LOAN', 'type' => 'deduction', 'category' => 'loan',       'is_taxable' => false, 'is_mandatory' => false, 'apply_frequency' => 'every_run',     'computation_type' => 'fixed',      'default_amount' => 0,    'sort_order' => 31],
            ['name' => 'Company Loan',              'code' => 'CO_LOAN',      'type' => 'deduction', 'category' => 'loan',       'is_taxable' => false, 'is_mandatory' => false, 'apply_frequency' => 'every_run',     'computation_type' => 'fixed',      'default_amount' => 0,    'sort_order' => 32],
            ['name' => 'Cash Advance',              'code' => 'CASH_ADV',     'type' => 'deduction', 'category' => 'other',      'is_taxable' => false, 'is_mandatory' => false, 'apply_frequency' => 'every_run',     'computation_type' => 'fixed',      'default_amount' => 0,    'sort_order' => 33],
            // ─── DEDUCTIONS — Attendance (computed by engine) ─────
            ['name' => 'Late / Undertime Deduction','code' => 'LATE_UT',      'type' => 'deduction', 'category' => 'attendance', 'is_taxable' => false, 'is_mandatory' => false, 'apply_frequency' => 'every_run',     'computation_type' => 'fixed',      'default_amount' => 0,    'sort_order' => 34],
            ['name' => 'Absent Deduction',          'code' => 'ABSENT',       'type' => 'deduction', 'category' => 'attendance', 'is_taxable' => false, 'is_mandatory' => false, 'apply_frequency' => 'every_run',     'computation_type' => 'fixed',      'default_amount' => 0,    'sort_order' => 35],
        ];

        $created = 0;
        foreach ($defaults as $component) {
            $exists = self::withoutGlobalScopes()
                ->where('tenant_id', $tenantId)
                ->where('code', $component['code'])
                ->exists();

            if (!$exists) {
                self::withoutGlobalScopes()->create(array_merge(
                    ['tenant_id' => $tenantId, 'is_active' => true],
                    $component
                ));
                $created++;
            }
        }

        return $created;
    }

    /**
     * Check if this component should apply for a given payroll run.
     *
     * @param int|null    $cutoffNumber  1 = first cutoff, 2 = second cutoff, null = monthly/weekly
     * @param string      $payFrequency  'monthly', 'semi_monthly', 'weekly'
     * @param string|null $periodEnd     Period end date (Y-m-d) — required for 'yearly' components
     */
    public function shouldApplyForRun(
        ?int   $cutoffNumber,
        string $payFrequency = 'semi_monthly',
        ?string $periodEnd   = null
    ): bool {
        if ($this->apply_frequency === 'every_run') {
            return true;
        }

        // Yearly components (e.g. 13th Month Pay): only apply in December payroll runs.
        // Per PD 851, 13th month must be released on or before December 24.
        if ($this->apply_frequency === 'yearly') {
            if ($periodEnd === null) {
                return false; // Cannot determine month without period date
            }
            $month = (int) \Illuminate\Support\Carbon::parse($periodEnd)->format('m');
            // December only, and on the last cutoff of the month
            return $month === 12 && ($cutoffNumber === 2 || $cutoffNumber === null);
        }

        // Monthly payroll: one run per month, so all non-yearly frequencies apply once.
        if ($payFrequency === 'monthly') {
            return true;
        }

        // Weekly payroll: monthly/cutoff components must not apply on every run (would over-deduct 4-5×).
        // Apply 'monthly' on the last weekly run of the calendar month; drop cutoff-based frequencies.
        if ($payFrequency === 'weekly') {
            if ($this->apply_frequency === 'monthly') {
                if ($periodEnd === null) return false;
                $end = \Illuminate\Support\Carbon::parse($periodEnd);
                // Last weekly run of the month: the next 7-day window starts in the next month.
                return $end->copy()->addDays(7)->month !== $end->month;
            }
            // first_cutoff / second_cutoff are semi-monthly concepts — skip for weekly.
            return false;
        }

        // Semi-monthly: gate by cutoff number.
        // If cutoff_number is null (should not happen — controller now requires it for semi_monthly),
        // fall through to apply as a safety fallback so deductions are never silently skipped.
        if ($cutoffNumber === null) {
            return true;
        }

        if ($this->apply_frequency === 'first_cutoff') {
            return $cutoffNumber === 1;
        }

        if ($this->apply_frequency === 'second_cutoff') {
            return $cutoffNumber === 2;
        }

        // Monthly frequency: apply once per month on the second cutoff
        if ($this->apply_frequency === 'monthly') {
            return $cutoffNumber === 2;
        }

        return true;
    }

    /**
     * Compute the amount for a given base salary.
     */
    public function computeAmount(float $baseSalary): float
    {
        return match ($this->computation_type) {
            'fixed' => (float) ($this->default_amount ?? 0),
            'percentage' => $baseSalary * (float) ($this->percentage_value ?? 0),
            default => (float) ($this->default_amount ?? 0),
        };
    }
}
