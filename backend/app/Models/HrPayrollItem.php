<?php

namespace App\Models;

use App\Traits\BelongsToTenant;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasOne;

class HrPayrollItem extends Model
{
    use HasFactory, BelongsToTenant;

    protected $table = 'hr_payroll_items';

    protected $fillable = [
        'tenant_id',
        'payroll_run_id',
        'employee_id',
        'basic_salary',
        'days_worked',
        'scheduled_days',
        'hours_worked',
        'overtime_hours',
        'late_deduction_minutes',
        'undertime_deduction_minutes',
        'absences',
        'absent_days',
        'leave_days_paid',
        'leave_days_unpaid',
        'holiday_days_worked',
        'rest_day_days_worked',
        'late_deduction_amount',
        'undertime_deduction_amount',
        'absence_deduction_amount',
        'unpaid_leave_deduction',
        'overtime_pay',
        'holiday_pay',
        'leave_pay',
        'night_diff_pay',
        'gross_pay',
        'total_earnings',
        'total_deductions',
        'net_pay',
        'earnings_breakdown',
        'deductions_breakdown',
        'leave_breakdown',
    ];

    protected function casts(): array
    {
        return [
            'basic_salary' => 'decimal:2',
            'days_worked' => 'decimal:2',
            'hours_worked' => 'decimal:2',
            'overtime_hours' => 'decimal:2',
            'absences' => 'decimal:2',
            'absent_days' => 'decimal:2',
            'leave_days_paid' => 'decimal:2',
            'leave_days_unpaid' => 'decimal:2',
            'late_deduction_amount' => 'decimal:2',
            'undertime_deduction_amount' => 'decimal:2',
            'absence_deduction_amount' => 'decimal:2',
            'unpaid_leave_deduction' => 'decimal:2',
            'overtime_pay' => 'decimal:2',
            'holiday_pay' => 'decimal:2',
            'leave_pay' => 'decimal:2',
            'night_diff_pay' => 'decimal:2',
            'gross_pay' => 'decimal:2',
            'total_earnings' => 'decimal:2',
            'total_deductions' => 'decimal:2',
            'net_pay' => 'decimal:2',
            'earnings_breakdown' => 'array',
            'deductions_breakdown' => 'array',
            'leave_breakdown' => 'array',
        ];
    }

    // ─── Relationships ────────────────────────────────────────

    public function tenant(): BelongsTo
    {
        return $this->belongsTo(Tenant::class);
    }

    public function payrollRun(): BelongsTo
    {
        return $this->belongsTo(HrPayrollRun::class, 'payroll_run_id');
    }

    public function employee(): BelongsTo
    {
        return $this->belongsTo(HrEmployee::class, 'employee_id');
    }

    public function payslip(): HasOne
    {
        return $this->hasOne(HrPayslip::class, 'payroll_item_id');
    }
}
