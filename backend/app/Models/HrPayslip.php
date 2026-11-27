<?php

namespace App\Models;

use App\Traits\BelongsToTenant;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class HrPayslip extends Model
{
    use HasFactory, BelongsToTenant;

    protected $table = 'hr_payslips';

    protected $fillable = [
        'tenant_id',
        'payroll_item_id',
        'employee_id',
        'payslip_number',
        'pdf_path',
        'is_sent',
        'sent_at',
        'sent_via',
        'viewed_at',
    ];

    protected function casts(): array
    {
        return [
            'is_sent' => 'boolean',
            'sent_at' => 'datetime',
            'viewed_at' => 'datetime',
        ];
    }

    /**
     * Boot the model.
     */
    protected static function boot()
    {
        parent::boot();

        static::creating(function ($payslip) {
            if (empty($payslip->payslip_number)) {
                $payslip->payslip_number = static::generatePayslipNumber($payslip->tenant_id);
            }
        });
    }

    /**
     * Generate a unique payslip number.
     */
    public static function generatePayslipNumber(int $tenantId): string
    {
        $year = date('Y');
        $month = date('m');
        $lastPayslip = static::withoutGlobalScopes()
            ->where('tenant_id', $tenantId)
            ->whereYear('created_at', $year)
            ->orderByDesc('id')
            ->first();

        $sequence = 1;
        if ($lastPayslip && preg_match('/PS-' . $year . $month . '-(\d+)/', $lastPayslip->payslip_number, $matches)) {
            $sequence = (int) $matches[1] + 1;
        }

        return 'PS-' . $year . $month . '-' . str_pad($sequence, 4, '0', STR_PAD_LEFT);
    }

    // ─── Relationships ────────────────────────────────────────

    public function tenant(): BelongsTo
    {
        return $this->belongsTo(Tenant::class);
    }

    public function payrollItem(): BelongsTo
    {
        return $this->belongsTo(HrPayrollItem::class, 'payroll_item_id');
    }

    public function employee(): BelongsTo
    {
        return $this->belongsTo(HrEmployee::class, 'employee_id');
    }

    // ─── Scopes ───────────────────────────────────────────────

    public function scopeSent($query)
    {
        return $query->where('is_sent', true);
    }

    public function scopeUnsent($query)
    {
        return $query->where('is_sent', false);
    }

    public function scopeViewed($query)
    {
        return $query->whereNotNull('viewed_at');
    }
}
