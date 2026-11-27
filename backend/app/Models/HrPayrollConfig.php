<?php

namespace App\Models;

use App\Traits\BelongsToTenant;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class HrPayrollConfig extends Model
{
    use BelongsToTenant;

    protected $table = 'hr_payroll_configs';

    protected $fillable = [
        'tenant_id',
        'grace_period_minutes',
        'late_deduction_type',
        'late_deduction_rate',
        'undertime_deduction_type',
        'undertime_deduction_rate',
        'ot_regular_multiplier',
        'ot_rest_day_multiplier',
        'ot_regular_holiday_multiplier',
        'ot_special_holiday_multiplier',
        'regular_holiday_rate',
        'special_holiday_rate',
        'night_diff_multiplier',
        'night_diff_start',
        'night_diff_end',
        'minimum_ot_minutes',
        'require_ot_approval',
    ];

    protected function casts(): array
    {
        return [
            'grace_period_minutes' => 'integer',
            'late_deduction_rate' => 'decimal:2',
            'undertime_deduction_rate' => 'decimal:2',
            'ot_regular_multiplier' => 'decimal:2',
            'ot_rest_day_multiplier' => 'decimal:2',
            'ot_regular_holiday_multiplier' => 'decimal:2',
            'ot_special_holiday_multiplier' => 'decimal:2',
            'regular_holiday_rate' => 'decimal:2',
            'special_holiday_rate' => 'decimal:2',
            'night_diff_multiplier' => 'decimal:2',
            'minimum_ot_minutes' => 'integer',
            'require_ot_approval' => 'boolean',
        ];
    }

    // ─── Relationships ────────────────────────────────────────

    public function tenant(): BelongsTo
    {
        return $this->belongsTo(Tenant::class);
    }

    // ─── Helpers ──────────────────────────────────────────────

    /**
     * Get config for a tenant, auto-creating defaults if none exists.
     */
    public static function getForTenant(int $tenantId): self
    {
        return static::firstOrCreate(
            ['tenant_id' => $tenantId],
            [
                'grace_period_minutes' => 15,
                'late_deduction_type' => 'per_minute_salary',
                'late_deduction_rate' => 0,
                'undertime_deduction_type' => 'per_minute_salary',
                'undertime_deduction_rate' => 0,
                'ot_regular_multiplier' => 1.25,
                'ot_rest_day_multiplier' => 1.30,
                'ot_regular_holiday_multiplier' => 2.00,
                'ot_special_holiday_multiplier' => 1.30,
                'regular_holiday_rate' => 2.00,
                'special_holiday_rate' => 1.30,
                'night_diff_multiplier' => 1.10,
                'night_diff_start' => '22:00:00',
                'night_diff_end' => '06:00:00',
                'minimum_ot_minutes' => 30,
                'require_ot_approval' => true,
            ]
        );
    }
}
