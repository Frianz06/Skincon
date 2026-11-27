<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class ServiceSchedule extends Model
{
    use HasFactory;

    protected $fillable = [
        'service_id',
        'day_of_week',
        'start_time',
        'end_time',
        'slot_duration_minutes',
        'max_appointments_per_slot',
        'is_active',
    ];

    protected $casts = [
        'day_of_week' => 'integer',
        'slot_duration_minutes' => 'integer',
        'max_appointments_per_slot' => 'integer',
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
    public function service(): BelongsTo
    {
        return $this->belongsTo(Service::class);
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

        // Use service duration if set, otherwise use schedule slot duration
        $service = $this->service;
        $duration = ($service && $service->duration_minutes > 0)
            ? $service->duration_minutes * 60
            : $this->slot_duration_minutes * 60;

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
     * Scope for active schedules
     */
    public function scopeActive($query)
    {
        return $query->where('is_active', true);
    }
}
