<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class DermatologistBlockedDate extends Model
{
    use HasFactory;

    protected $fillable = [
        'dermatologist_id',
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
    public function dermatologist(): BelongsTo
    {
        return $this->belongsTo(User::class, 'dermatologist_id');
    }

    /**
     * Check if entire day is blocked
     */
    public function getIsFullDayAttribute(): bool
    {
        return is_null($this->start_time) && is_null($this->end_time);
    }

    /**
     * Scopes
     */
    public function scopeForDate($query, $date)
    {
        return $query->whereDate('blocked_date', $date);
    }

    public function scopeUpcoming($query)
    {
        return $query->where('blocked_date', '>=', now()->toDateString());
    }
}
