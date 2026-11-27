<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class ServiceBlockedDate extends Model
{
    use HasFactory;

    protected $fillable = [
        'service_id',
        'blocked_date',
        'start_time',
        'end_time',
        'reason',
    ];

    protected $casts = [
        'blocked_date' => 'date',
    ];

    /**
     * Relationships
     */
    public function service(): BelongsTo
    {
        return $this->belongsTo(Service::class);
    }

    /**
     * Check if full day is blocked
     */
    public function getIsFullDayBlockAttribute(): bool
    {
        return is_null($this->start_time);
    }

    /**
     * Get formatted start time
     */
    public function getFormattedStartTimeAttribute(): ?string
    {
        if (!$this->start_time) return null;
        return date('g:i A', strtotime($this->start_time));
    }

    /**
     * Get formatted end time
     */
    public function getFormattedEndTimeAttribute(): ?string
    {
        if (!$this->end_time) return null;
        return date('g:i A', strtotime($this->end_time));
    }

    /**
     * Scope for upcoming dates
     */
    public function scopeUpcoming($query)
    {
        return $query->where('blocked_date', '>=', now()->toDateString());
    }
}
