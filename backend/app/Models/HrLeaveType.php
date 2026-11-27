<?php

namespace App\Models;

use App\Traits\Auditable;
use App\Traits\BelongsToTenant;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

class HrLeaveType extends Model
{
    use HasFactory, BelongsToTenant, Auditable;

    protected $table = 'hr_leave_types';

    protected $fillable = [
        'tenant_id',
        'name',
        'code',
        'description',
        'default_days_per_year',
        'is_paid',
        'is_carry_over',
        'max_carry_over_days',
        'requires_document',
        'is_active',
    ];

    protected function casts(): array
    {
        return [
            'default_days_per_year' => 'decimal:2',
            'max_carry_over_days' => 'decimal:2',
            'is_paid' => 'boolean',
            'is_carry_over' => 'boolean',
            'requires_document' => 'boolean',
            'is_active' => 'boolean',
        ];
    }

    protected array $auditEvents = ['created', 'updated'];

    // ─── Relationships ────────────────────────────────────────

    public function tenant(): BelongsTo
    {
        return $this->belongsTo(Tenant::class);
    }

    public function leaveBalances(): HasMany
    {
        return $this->hasMany(HrLeaveBalance::class, 'leave_type_id');
    }

    public function leaveRequests(): HasMany
    {
        return $this->hasMany(HrLeaveRequest::class, 'leave_type_id');
    }

    // ─── Default Leave Types ────────────────────────────────────

    /**
     * Create default Philippine leave types for a tenant.
     */
    public static function createDefaultsForTenant(int $tenantId): int
    {
        $defaults = [
            ['name' => 'Vacation Leave', 'code' => 'VL', 'description' => 'Paid time off for personal rest, travel, or recreation.', 'default_days_per_year' => 15, 'is_paid' => true, 'is_carry_over' => true, 'max_carry_over_days' => 5, 'requires_document' => false],
            ['name' => 'Sick Leave', 'code' => 'SL', 'description' => 'Paid leave for illness or medical appointments.', 'default_days_per_year' => 15, 'is_paid' => true, 'is_carry_over' => false, 'max_carry_over_days' => 0, 'requires_document' => true],
            ['name' => 'Emergency Leave', 'code' => 'EL', 'description' => 'Leave for unforeseen personal or family emergencies.', 'default_days_per_year' => 3, 'is_paid' => true, 'is_carry_over' => false, 'max_carry_over_days' => 0, 'requires_document' => false],
            ['name' => 'Bereavement Leave', 'code' => 'BL', 'description' => 'Leave granted upon the death of an immediate family member.', 'default_days_per_year' => 5, 'is_paid' => true, 'is_carry_over' => false, 'max_carry_over_days' => 0, 'requires_document' => true],
            ['name' => 'Service Incentive Leave', 'code' => 'SIL', 'description' => 'Mandated under Art. 95 of the Labor Code. 5 days paid leave after 1 year of service.', 'default_days_per_year' => 5, 'is_paid' => true, 'is_carry_over' => false, 'max_carry_over_days' => 0, 'requires_document' => false],
            ['name' => 'Maternity Leave', 'code' => 'ML', 'description' => 'RA 11210 (Expanded Maternity Leave Law). 105 days for live childbirth.', 'default_days_per_year' => 105, 'is_paid' => true, 'is_carry_over' => false, 'max_carry_over_days' => 0, 'requires_document' => true],
            ['name' => 'Paternity Leave', 'code' => 'PL', 'description' => 'RA 8187 (Paternity Leave Act). 7 days paid leave for married male employees.', 'default_days_per_year' => 7, 'is_paid' => true, 'is_carry_over' => false, 'max_carry_over_days' => 0, 'requires_document' => true],
            ['name' => 'Solo Parent Leave', 'code' => 'SPL', 'description' => 'RA 8972 (Solo Parents Welfare Act). 7 working days per year for solo parents.', 'default_days_per_year' => 7, 'is_paid' => true, 'is_carry_over' => false, 'max_carry_over_days' => 0, 'requires_document' => true],
            ['name' => 'VAWC Leave', 'code' => 'VAWC', 'description' => 'RA 9262 (Anti-VAWC Act). 10 days paid leave for women victims of violence.', 'default_days_per_year' => 10, 'is_paid' => true, 'is_carry_over' => false, 'max_carry_over_days' => 0, 'requires_document' => true],
            ['name' => 'Special Leave for Women', 'code' => 'SLW', 'description' => 'RA 9710 (Magna Carta of Women). Up to 60 days for gynecological surgery.', 'default_days_per_year' => 60, 'is_paid' => true, 'is_carry_over' => false, 'max_carry_over_days' => 0, 'requires_document' => true],
        ];

        $created = 0;
        foreach ($defaults as $lt) {
            $exists = static::where('tenant_id', $tenantId)
                ->where('code', $lt['code'])
                ->exists();

            if (!$exists) {
                static::create(array_merge($lt, [
                    'tenant_id' => $tenantId,
                    'is_active' => true,
                ]));
                $created++;
            }
        }

        return $created;
    }

    // ─── Scopes ───────────────────────────────────────────────

    public function scopeActive($query)
    {
        return $query->where('is_active', true);
    }

    public function scopePaid($query)
    {
        return $query->where('is_paid', true);
    }
}
