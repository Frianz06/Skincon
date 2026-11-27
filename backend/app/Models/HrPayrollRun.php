<?php

namespace App\Models;

use App\Traits\Auditable;
use App\Traits\BelongsToTenant;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Database\Eloquent\SoftDeletes;

class HrPayrollRun extends Model
{
    use HasFactory, BelongsToTenant, Auditable, SoftDeletes;

    protected $table = 'hr_payroll_runs';

    protected $fillable = [
        'tenant_id',
        'clinic_id',
        'payroll_number',
        'period_start',
        'period_end',
        'pay_date',
        'pay_frequency',
        'cutoff_number',
        'department_id',
        'status',
        'total_gross',
        'total_deductions',
        'total_net',
        'employee_count',
        'created_by',
        'approved_by',
        'approved_at',
        'released_by',
        'released_at',
        'rejection_reason',
        'notes',
    ];

    protected function casts(): array
    {
        return [
            'period_start' => 'date',
            'period_end' => 'date',
            'pay_date' => 'date',
            'cutoff_number' => 'integer',
            'total_gross' => 'decimal:2',
            'total_deductions' => 'decimal:2',
            'total_net' => 'decimal:2',
            'approved_at' => 'datetime',
            'released_at' => 'datetime',
        ];
    }

    protected array $auditEvents = ['created', 'updated', 'deleted'];

    /**
     * Boot the model.
     */
    protected static function boot()
    {
        parent::boot();

        static::creating(function ($payrollRun) {
            if (empty($payrollRun->payroll_number)) {
                // Resolve tenant_id — may not be set yet if BelongsToTenant hasn't fired
                $tenantId = $payrollRun->tenant_id;
                if (empty($tenantId) && app()->bound('current_tenant') && app('current_tenant')) {
                    $tenantId = app('current_tenant')->id;
                }
                $payrollRun->payroll_number = static::generatePayrollNumber($tenantId);
            }
        });
    }

    /**
     * Generate a unique payroll number.
     */
    public static function generatePayrollNumber(?int $tenantId): string
    {
        $year = date('Y');
        $month = date('m');
        $prefix = 'PR-' . $year . $month . '-';

        $query = static::withoutGlobalScopes()
            ->where('payroll_number', 'like', $prefix . '%');

        if ($tenantId) {
            $query->where('tenant_id', $tenantId);
        }

        $lastRun = $query->orderByRaw("CAST(SUBSTRING(payroll_number, -4) AS UNSIGNED) DESC")
            ->first();

        $sequence = 1;
        if ($lastRun && preg_match('/PR-' . $year . $month . '-(\d+)/', $lastRun->payroll_number, $matches)) {
            $sequence = (int) $matches[1] + 1;
        }

        return $prefix . str_pad($sequence, 4, '0', STR_PAD_LEFT);
    }

    // ─── Relationships ────────────────────────────────────────

    public function tenant(): BelongsTo
    {
        return $this->belongsTo(Tenant::class);
    }

    public function department(): BelongsTo
    {
        return $this->belongsTo(HrDepartment::class, 'department_id');
    }

    public function clinic(): BelongsTo
    {
        return $this->belongsTo(\App\Models\Clinic::class);
    }

    public function creator(): BelongsTo
    {
        return $this->belongsTo(User::class, 'created_by');
    }

    public function approver(): BelongsTo
    {
        return $this->belongsTo(User::class, 'approved_by');
    }

    public function releasedByUser(): BelongsTo
    {
        return $this->belongsTo(User::class, 'released_by');
    }

    public function payrollItems(): HasMany
    {
        return $this->hasMany(HrPayrollItem::class, 'payroll_run_id');
    }

    public function approvals(): HasMany
    {
        return $this->hasMany(HrPayrollApproval::class, 'payroll_run_id');
    }

    // ─── Scopes ───────────────────────────────────────────────

    public function scopeStatus($query, string $status)
    {
        return $query->where('status', $status);
    }

    public function scopeDraft($query)
    {
        return $query->where('status', 'draft');
    }

    public function scopePendingApproval($query)
    {
        return $query->where('status', 'pending_approval');
    }

    public function scopeApproved($query)
    {
        return $query->where('status', 'approved');
    }

    public function scopeReleased($query)
    {
        return $query->where('status', 'released');
    }

    public function scopeForPeriod($query, string $startDate, string $endDate)
    {
        return $query->where('period_start', '>=', $startDate)
            ->where('period_end', '<=', $endDate);
    }

    // ─── State Machine ───────────────────────────────────────

    public function isDraft(): bool
    {
        return $this->status === 'draft';
    }

    public function isPendingApproval(): bool
    {
        return $this->status === 'pending_approval';
    }

    public function isApproved(): bool
    {
        return $this->status === 'approved';
    }

    public function isReleased(): bool
    {
        return $this->status === 'released';
    }

    public function isRejected(): bool
    {
        return $this->status === 'rejected';
    }

    public function canSubmitForApproval(): bool
    {
        return in_array($this->status, ['draft', 'rejected']);
    }

    public function canApprove(): bool
    {
        // Owner can approve from draft (skip submit) or from pending_approval
        return in_array($this->status, ['draft', 'pending_approval']);
    }

    public function canReject(): bool
    {
        return $this->status === 'pending_approval';
    }

    public function canRelease(): bool
    {
        return $this->status === 'approved';
    }

    /**
     * Recalculate totals from payroll items.
     */
    public function recalculateTotals(): void
    {
        $this->load('payrollItems');
        $items = $this->payrollItems;
        $this->total_gross = $items->sum('gross_pay');
        $this->total_deductions = $items->sum('total_deductions');
        $this->total_net = $items->sum('net_pay');
        $this->employee_count = $items->count();
        $this->save();
    }
}
