<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

class DermatologistSchedule extends Model
{
    use HasFactory;

    protected $fillable = [
        'dermatologist_id',
        'day_of_week',
        'start_time',
        'end_time',
        'slot_duration_minutes',
        'max_consultations_per_slot',
        'is_active',
    ];

    protected $casts = [
        'day_of_week' => 'integer',
        'slot_duration_minutes' => 'integer',
        'max_consultations_per_slot' => 'integer',
        'is_active' => 'boolean',
    ];

    /**
     * Days of week mapping
     */
    public const DAYS = [
        0 => 'Sunday',
        1 => 'Monday',
        2 => 'Tuesday',
        3 => 'Wednesday',
        4 => 'Thursday',
        5 => 'Friday',
        6 => 'Saturday',
    ];

    /**
     * Relationships
     */
    public function dermatologist(): BelongsTo
    {
        return $this->belongsTo(User::class, 'dermatologist_id');
    }

    public function breakTimes(): HasMany
    {
        return $this->hasMany(DermatologistBreakTime::class, 'dermatologist_id', 'dermatologist_id')
            ->where('day_of_week', $this->day_of_week)
            ->orderBy('start_time');
    }

    /**
     * Get day name
     */
    public function getDayNameAttribute(): string
    {
        return self::DAYS[$this->day_of_week] ?? 'Unknown';
    }

    /**
     * Get formatted start time
     */
    public function getFormattedStartTimeAttribute(): string
    {
        return date('g:i A', strtotime($this->start_time));
    }

    /**
     * Get formatted end time
     */
    public function getFormattedEndTimeAttribute(): string
    {
        return date('g:i A', strtotime($this->end_time));
    }

    /**
     * Generate time slots for this schedule
     */
    public function generateTimeSlots(): array
    {
        $slots = [];
        $start = strtotime($this->start_time);
        $end = strtotime($this->end_time);
        $duration = $this->slot_duration_minutes * 60; // Convert to seconds

        while ($start < $end) {
            $slotEnd = $start + $duration;
            if ($slotEnd <= $end) {
                $slots[] = [
                    'start' => date('H:i', $start),
                    'end' => date('H:i', $slotEnd),
                    'formatted_start' => date('g:i A', $start),
                    'formatted_end' => date('g:i A', $slotEnd),
                ];
            }
            $start = $slotEnd;
        }

        return $slots;
    }

    /**
     * Scopes
     */
    public function scopeActive($query)
    {
        return $query->where('is_active', true);
    }

    public function scopeForDay($query, int $dayOfWeek)
    {
        return $query->where('day_of_week', $dayOfWeek);
    }
}
