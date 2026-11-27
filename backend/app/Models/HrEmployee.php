<?php

namespace App\Models;

use App\Traits\Auditable;
use App\Traits\BelongsToTenant;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Database\Eloquent\Relations\HasManyThrough;
use Illuminate\Database\Eloquent\SoftDeletes;

class HrEmployee extends Model
{
    use HasFactory, BelongsToTenant, Auditable, SoftDeletes;

    protected $table = 'hr_employees';

    protected $fillable = [
        'tenant_id',
        'clinic_id',
        'user_id',
        'employee_number',
        'department_id',
        'position_id',
        'work_schedule_id',
        'employment_type',
        'employment_status',
        'date_hired',
        'date_regularized',
        'date_separated',
        'basic_salary',
        'pay_frequency',
        'bank_name',
        'bank_account_number',
        'bank_account_name',
        'tax_id_number',
        'sss_number',
        'philhealth_number',
        'pagibig_number',
        'emergency_contact_name',
        'emergency_contact_phone',
        'emergency_contact_relationship',
        'notes',
    ];

    protected function casts(): array
    {
        return [
            'date_hired' => 'date',
            'date_regularized' => 'date',
            'date_separated' => 'date',
            'basic_salary' => 'decimal:2',
            'bank_account_number' => 'encrypted',
        ];
    }

    protected array $auditEvents = ['created', 'updated', 'deleted'];

    /**
     * Sensitive fields to hide from audit logs.
     */
    protected array $auditExclude = [
        'bank_account_number',
        'tax_id_number',
        'sss_number',
        'philhealth_number',
        'pagibig_number',
    ];

    /**
     * Boot the model.
     */
    protected static function boot()
    {
        parent::boot();

        static::creating(function ($employee) {
            if (empty($employee->employee_number)) {
                $employee->employee_number = static::generateEmployeeNumber($employee->tenant_id);
            }
        });
    }

    /**
     * Generate a unique employee number.
     */
    public static function generateEmployeeNumber(int $tenantId): string
    {
        $year = date('Y');
        $lastEmployee = static::withoutGlobalScopes()
            ->where('tenant_id', $tenantId)
            ->whereYear('created_at', $year)
            ->orderByDesc('id')
            ->first();

        $sequence = 1;
        if ($lastEmployee && preg_match('/EMP-' . $year . '-(\d+)/', $lastEmployee->employee_number, $matches)) {
            $sequence = (int) $matches[1] + 1;
        }

        return 'EMP-' . $year . '-' . str_pad($sequence, 4, '0', STR_PAD_LEFT);
    }

    // ─── Relationships ────────────────────────────────────────

    public function tenant(): BelongsTo
    {
        return $this->belongsTo(Tenant::class);
    }

    public function clinic(): BelongsTo
    {
        return $this->belongsTo(\App\Models\Clinic::class);
    }

    public function user(): BelongsTo
    {
        return $this->belongsTo(User::class);
    }

    public function department(): BelongsTo
    {
        return $this->belongsTo(HrDepartment::class, 'department_id');
    }

    public function position(): BelongsTo
    {
        return $this->belongsTo(HrPosition::class, 'position_id');
    }

    public function workSchedule(): BelongsTo
    {
        return $this->belongsTo(HrWorkSchedule::class, 'work_schedule_id');
    }

    public function timeEntries(): HasMany
    {
        return $this->hasMany(HrTimeEntry::class, 'employee_id');
    }

    public function leaveBalances(): HasMany
    {
        return $this->hasMany(HrLeaveBalance::class, 'employee_id');
    }

    public function leaveRequests(): HasMany
    {
        return $this->hasMany(HrLeaveRequest::class, 'employee_id');
    }

    public function payrollItems(): HasMany
    {
        return $this->hasMany(HrPayrollItem::class, 'employee_id');
    }

    public function payslips(): HasMany
    {
        return $this->hasMany(HrPayslip::class, 'employee_id');
    }

    // ─── Scopes ───────────────────────────────────────────────

    public function scopeActive($query)
    {
        return $query->where('employment_status', 'active');
    }

    public function scopeForDepartment($query, int $departmentId)
    {
        return $query->where('department_id', $departmentId);
    }

    public function scopeForClinic($query, int $clinicId)
    {
        return $query->where('clinic_id', $clinicId);
    }

    public function scopeStatus($query, string $status)
    {
        return $query->where('employment_status', $status);
    }

    // ─── Helpers ──────────────────────────────────────────────

    public function isActive(): bool
    {
        return $this->employment_status === 'active';
    }

    public function getFullNameAttribute(): string
    {
        return $this->user?->name ?? 'Unknown';
    }
}
