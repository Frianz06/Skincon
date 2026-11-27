<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class DermatologistBreakTime extends Model
{
    use HasFactory;

    protected $fillable = [
        'dermatologist_id',
        'day_of_week',
        'start_time',
        'end_time',
        'label',
    ];

    protected $casts = [
        'day_of_week' => 'integer',
    ];

    public function dermatologist(): BelongsTo
    {
        return $this->belongsTo(User::class, 'dermatologist_id');
    }

    public function scopeForDay($query, int $dayOfWeek)
    {
        return $query->where('day_of_week', $dayOfWeek);
    }
}
