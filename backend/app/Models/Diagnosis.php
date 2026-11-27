<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasOne;

class Diagnosis extends Model
{
    protected $fillable = [
        'consultation_id',
        'dermatologist_id',
        'condition_name',
        'severity',
        'description',
        'recommendations',
        'follow_up_date',
        'icd_codes',
    ];

    protected $casts = [
        'follow_up_date' => 'date',
        'icd_codes' => 'array',
    ];

    /**
     * Severity levels for skin conditions
     */
    public const SEVERITY_MILD = 'mild';
    public const SEVERITY_MODERATE = 'moderate';
    public const SEVERITY_SEVERE = 'severe';
    public const SEVERITY_CRITICAL = 'critical';

    public static function severityOptions(): array
    {
        return [
            self::SEVERITY_MILD => 'Mild',
            self::SEVERITY_MODERATE => 'Moderate',
            self::SEVERITY_SEVERE => 'Severe',
            self::SEVERITY_CRITICAL => 'Critical',
        ];
    }

    /**
     * Get the consultation this diagnosis belongs to.
     */
    public function consultation(): BelongsTo
    {
        return $this->belongsTo(Consultation::class);
    }

    /**
     * Get the dermatologist who made the diagnosis.
     */
    public function dermatologist(): BelongsTo
    {
        return $this->belongsTo(User::class, 'dermatologist_id');
    }

    /**
     * Get the prescription for this diagnosis.
     */
    public function prescription(): HasOne
    {
        return $this->hasOne(Prescription::class);
    }

    /**
     * Check if diagnosis has a prescription.
     */
    public function hasPrescription(): bool
    {
        return $this->prescription()->exists();
    }

    /**
     * Check if follow-up is recommended.
     */
    public function needsFollowUp(): bool
    {
        return !is_null($this->follow_up_date) && $this->follow_up_date->isFuture();
    }
}
