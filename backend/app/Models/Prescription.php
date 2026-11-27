<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

class Prescription extends Model
{
    protected $fillable = [
        'diagnosis_id',
        'notes',
        'valid_until',
    ];

    protected $casts = [
        'valid_until' => 'date',
    ];

    /**
     * Get the diagnosis this prescription belongs to.
     */
    public function diagnosis(): BelongsTo
    {
        return $this->belongsTo(Diagnosis::class);
    }

    /**
     * Get the prescription items.
     */
    public function items(): HasMany
    {
        return $this->hasMany(PrescriptionItem::class)->orderBy('order');
    }

    /**
     * Check if prescription is still valid.
     */
    public function isValid(): bool
    {
        if (is_null($this->valid_until)) {
            return true; // No expiry = always valid
        }
        return $this->valid_until->isFuture() || $this->valid_until->isToday();
    }

    /**
     * Get the consultation through diagnosis.
     */
    public function consultation()
    {
        return $this->diagnosis->consultation;
    }

    /**
     * Get the dermatologist through diagnosis.
     */
    public function dermatologist()
    {
        return $this->diagnosis->dermatologist;
    }
}
