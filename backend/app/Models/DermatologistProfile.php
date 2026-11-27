<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class DermatologistProfile extends Model
{
    /**
     * The attributes that are mass assignable.
     *
     * @var array<string>
     */
    protected $fillable = [
        'user_id',
        'specialties',
        'years_of_experience',
        'consultation_fee',
        'bio',
        'education',
        'certifications',
        'is_accepting_patients',
    ];

    /**
     * The attributes that should be cast.
     *
     * @var array<string, string>
     */
    protected $casts = [
        'specialties' => 'array',
        'education' => 'array',
        'certifications' => 'array',
        'is_accepting_patients' => 'boolean',
        'average_rating' => 'decimal:2',
        'consultation_fee' => 'decimal:2',
        'years_of_experience' => 'integer',
        'total_reviews' => 'integer',
    ];

    /**
     * Get the user that owns the dermatologist profile.
     */
    public function user(): BelongsTo
    {
        return $this->belongsTo(User::class);
    }

    /**
     * Get the clinic associated with this dermatologist.
     */
    public function clinic()
    {
        return $this->user->clinics()->first();
    }

    /**
     * Scope a query to only include accepting patients.
     */
    public function scopeAcceptingPatients($query)
    {
        return $query->where('is_accepting_patients', true);
    }

    /**
     * Scope a query to only include verified dermatologists.
     */
    public function scopeVerified($query)
    {
        return $query->whereHas('user', function ($q) {
            $q->where('is_approved', true);
        });
    }

    /**
     * Scope a query to filter by specialty.
     */
    public function scopeWithSpecialty($query, $specialty)
    {
        return $query->whereJsonContains('specialties', $specialty);
    }

    /**
     * Scope a query to filter by minimum rating.
     */
    public function scopeMinRating($query, $rating)
    {
        return $query->where('average_rating', '>=', $rating);
    }
}
