<?php

namespace App\Models;

use App\Traits\BelongsToTenant;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\SoftDeletes;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class ClinicHoliday extends Model
{
    use SoftDeletes, BelongsToTenant;

    protected $table = 'clinic_holidays';

    protected $fillable = [
        'tenant_id',
        'clinic_id',
        'date',
        'name',
        'type',
        'is_recurring',
        'reason',
    ];

    protected $casts = [
        'date' => 'date',
        'is_recurring' => 'boolean',
    ];

    /**
     * Get the tenant that owns this holiday.
     */
    public function tenant(): BelongsTo
    {
        return $this->belongsTo(Tenant::class);
    }

    /**
     * Get the clinic that owns this holiday.
     */
    public function clinic(): BelongsTo
    {
        return $this->belongsTo(Clinic::class);
    }

    /**
     * Scope to filter holidays for a specific clinic.
     */
    public function scopeForClinic($query, int $clinicId)
    {
        return $query->where('clinic_id', $clinicId);
    }

    /**
     * Scope to filter holidays for a specific date.
     */
    public function scopeForDate($query, $date)
    {
        return $query->whereDate('date', $date);
    }

    /**
     * Scope to filter holidays for a specific year.
     */
    public function scopeForYear($query, int $year)
    {
        return $query->whereYear('date', $year);
    }
}
