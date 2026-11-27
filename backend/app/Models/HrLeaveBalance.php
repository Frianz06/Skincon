<?php

namespace App\Models;

use App\Traits\BelongsToTenant;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class HrLeaveBalance extends Model
{
    use HasFactory, BelongsToTenant;

    protected $table = 'hr_leave_balances';

    protected $fillable = [
        'tenant_id',
        'employee_id',
        'leave_type_id',
        'year',
        'total_days',
        'used_days',
        'pending_days',
        'remaining_days',
        'carried_over_days',
    ];

    protected function casts(): array
    {
        return [
            'total_days' => 'decimal:2',
            'used_days' => 'decimal:2',
            'pending_days' => 'decimal:2',
            'remaining_days' => 'decimal:2',
            'carried_over_days' => 'decimal:2',
        ];
    }

    // ─── Relationships ────────────────────────────────────────

    public function tenant(): BelongsTo
    {
        return $this->belongsTo(Tenant::class);
    }

    public function employee(): BelongsTo
    {
        return $this->belongsTo(HrEmployee::class, 'employee_id');
    }

    public function leaveType(): BelongsTo
    {
        return $this->belongsTo(HrLeaveType::class, 'leave_type_id');
    }

    // ─── Scopes ───────────────────────────────────────────────

    public function scopeForYear($query, int $year)
    {
        return $query->where('year', $year);
    }

    public function scopeCurrentYear($query)
    {
        return $query->where('year', date('Y'));
    }

    // ─── Helpers ──────────────────────────────────────────────

    /**
     * Recalculate remaining days based on used and pending.
     */
    public function recalculate(): void
    {
        $this->remaining_days = $this->total_days - $this->used_days - $this->pending_days;
        $this->save();
    }

    /**
     * Check if employee has enough balance for a leave request.
     */
    public function hasEnoughBalance(float $requestedDays): bool
    {
        return $this->remaining_days >= $requestedDays;
    }
}
