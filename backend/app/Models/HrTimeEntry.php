<?php

namespace App\Models;

use App\Traits\Auditable;
use App\Traits\BelongsToTenant;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Support\Carbon;

class HrTimeEntry extends Model
{
    use HasFactory, BelongsToTenant, Auditable;

    protected $table = 'hr_time_entries';

    protected $fillable = [
        'tenant_id',
        'clinic_id',
        'employee_id',
        'date',
        'clock_in',
        'clock_in_latitude',
        'clock_in_longitude',
        'clock_in_address',
        'clock_in_photo_path',
        'clock_out',
        'clock_out_latitude',
        'clock_out_longitude',
        'clock_out_address',
        'clock_out_photo_path',
        'break_minutes',
        'total_hours',
        'overtime_hours',
        'detected_overtime_minutes',
        'overtime_status',
        'overtime_type',
        'approved_overtime_hours',
        'overtime_approved_by',
        'overtime_approved_at',
        'overtime_notes',
        'status',
        'adjustment_reason',
        'adjusted_by',
        'is_late',
        'late_minutes',
        'is_undertime',
        'undertime_minutes',
        'scheduled_start',
        'scheduled_end',
        'is_rest_day_work',
        'is_holiday_work',
        'holiday_type',
        'remarks',
    ];

    protected function casts(): array
    {
        return [
            'date' => 'date:Y-m-d',
            'clock_in' => 'datetime',
            'clock_out' => 'datetime',
            'clock_in_latitude' => 'decimal:8',
            'clock_in_longitude' => 'decimal:8',
            'clock_out_latitude' => 'decimal:8',
            'clock_out_longitude' => 'decimal:8',
            'total_hours' => 'decimal:2',
            'overtime_hours' => 'decimal:2',
            'approved_overtime_hours' => 'decimal:2',
            'detected_overtime_minutes' => 'integer',
            'overtime_approved_at' => 'datetime',
            'is_overtime_legacy' => 'boolean',
            'is_late' => 'boolean',
            'is_undertime' => 'boolean',
            'is_rest_day_work' => 'boolean',
            'is_holiday_work' => 'boolean',
        ];
    }

    protected array $auditEvents = ['created', 'updated'];

    // ─── Model Events ────────────────────────────────────────

    protected static function booted(): void
    {
        // Auto-redetect overtime when time-related fields change on an EXISTING row.
        // Heals rows edited via tinker / admin tools / direct model updates that
        // forget to call the controller's adjust flow. Raw SQL UPDATEs still bypass
        // this (by design — use `php artisan hr:redetect-overtime` for those).
        //
        // Fires on updating only, not creating, because clockIn/clockOut/factories
        // set OT fields explicitly and may not yet have tenant_id bound.
        static::updating(function (HrTimeEntry $entry) {
            if ($entry->is_overtime_legacy || !$entry->tenant_id) {
                return;
            }

            $timeDirty = $entry->isDirty([
                'clock_in', 'clock_out', 'scheduled_end',
                'is_rest_day_work', 'is_holiday_work', 'holiday_type',
            ]);

            // If the caller is explicitly setting OT state (e.g. approveOvertime /
            // rejectOvertime, or the controller that already re-detected), respect it.
            $otExplicit = $entry->isDirty([
                'overtime_status', 'detected_overtime_minutes', 'approved_overtime_hours',
            ]);

            if (!$timeDirty || $otExplicit) {
                return;
            }

            $config = HrPayrollConfig::getForTenant((int) $entry->tenant_id);
            foreach ($entry->computeOvertimeFields((int) $config->minimum_ot_minutes) as $k => $v) {
                $entry->{$k} = $v;
            }
        });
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

    public function adjustedByUser(): BelongsTo
    {
        return $this->belongsTo(User::class, 'adjusted_by');
    }

    public function overtimeApprover(): BelongsTo
    {
        return $this->belongsTo(User::class, 'overtime_approved_by');
    }

    // ─── Scopes ───────────────────────────────────────────────

    public function scopeForDate($query, string $date)
    {
        return $query->where('date', $date);
    }

    public function scopeForPeriod($query, string $startDate, string $endDate)
    {
        return $query->whereBetween('date', [$startDate, $endDate]);
    }

    public function scopeStatus($query, string $status)
    {
        return $query->where('status', $status);
    }

    public function scopeClockedIn($query)
    {
        return $query->where('status', 'clocked_in');
    }

    public function scopePendingOvertime($query)
    {
        return $query->where('overtime_status', 'pending')->where('is_overtime_legacy', false);
    }

    public function scopeApprovedOvertime($query)
    {
        return $query->where('overtime_status', 'approved')->where('is_overtime_legacy', false);
    }

    // ─── Helpers ──────────────────────────────────────────────

    public function isClockedIn(): bool
    {
        return $this->status === 'clocked_in';
    }

    /**
     * Calculate total hours from clock in/out times.
     */
    public function calculateTotalHours(): ?float
    {
        if (!$this->clock_in || !$this->clock_out) {
            return null;
        }

        $diffMinutes = $this->clock_in->diffInMinutes($this->clock_out);
        $workMinutes = $diffMinutes - ($this->break_minutes ?? 0);

        return round($workMinutes / 60, 2);
    }

    /**
     * Compute the overtime payload for this entry against `scheduled_end`.
     * Returns the full reset-or-detected column set so callers can apply it
     * in one atomic update. Keeps the clockOut/adjust/redetect-command paths
     * in sync.
     */
    public function computeOvertimeFields(int $minimumOtMinutes): array
    {
        $reset = [
            'detected_overtime_minutes' => 0,
            'overtime_status' => 'none',
            'overtime_type' => null,
            'approved_overtime_hours' => 0,
            'overtime_hours' => 0,
            'overtime_approved_by' => null,
            'overtime_approved_at' => null,
            'overtime_notes' => null,
        ];

        if (!$this->scheduled_end || $this->is_rest_day_work || !$this->clock_out || !$this->date) {
            return $reset;
        }

        $dateStr = $this->date instanceof \DateTimeInterface
            ? $this->date->format('Y-m-d')
            : (string) $this->date;
        $expectedEnd = Carbon::parse($dateStr . ' ' . $this->scheduled_end);

        if (!$this->clock_out->isAfter($expectedEnd)) {
            return $reset;
        }

        $otMinutes = (int) $expectedEnd->diffInMinutes($this->clock_out);
        if ($otMinutes < $minimumOtMinutes) {
            return $reset;
        }

        $type = 'regular';
        if ($this->is_holiday_work && $this->holiday_type === 'regular') {
            $type = 'regular_holiday';
        } elseif ($this->is_holiday_work && $this->holiday_type === 'special') {
            $type = 'special_holiday';
        }

        return array_merge($reset, [
            'detected_overtime_minutes' => $otMinutes,
            'overtime_status' => 'pending',
            'overtime_type' => $type,
        ]);
    }
}
