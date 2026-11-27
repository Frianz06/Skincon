<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class HrWorkScheduleDay extends Model
{
    protected $table = 'hr_work_schedule_days';

    protected $fillable = [
        'work_schedule_id',
        'day_of_week',
        'is_rest_day',
        'start_time',
        'end_time',
        'break_start',
        'break_end',
        'total_hours',
    ];

    protected function casts(): array
    {
        return [
            'is_rest_day' => 'boolean',
            'total_hours' => 'decimal:2',
        ];
    }

    // ─── Relationships ────────────────────────────────────────

    public function schedule(): BelongsTo
    {
        return $this->belongsTo(HrWorkSchedule::class, 'work_schedule_id');
    }

    // ─── Helpers ──────────────────────────────────────────────

    public function isRestDay(): bool
    {
        return $this->is_rest_day;
    }

    public function getExpectedHours(): float
    {
        return $this->is_rest_day ? 0 : (float) ($this->total_hours ?? 0);
    }

    public function getBreakMinutes(): int
    {
        if (!$this->break_start || !$this->break_end) {
            return 0;
        }

        $start = \Carbon\Carbon::parse($this->break_start);
        $end = \Carbon\Carbon::parse($this->break_end);

        return $start->diffInMinutes($end);
    }

    /**
     * Get the day name for this entry.
     */
    public function getDayNameAttribute(): string
    {
        $names = ['Sunday', 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday'];
        return $names[$this->day_of_week] ?? 'Unknown';
    }
}
