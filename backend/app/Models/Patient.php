<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;

class Patient extends Model
{
    use HasFactory;

    protected $fillable = [
        'user_id',
        'blood_type',
        'height',
        'weight',
        'skin_type',
        'educational_attainment',
        'allergies',
        'current_medications',
        'medical_conditions',
        'emergency_contact_name',
        'emergency_contact_phone',
        'emergency_contact_relationship',
        'consent_telemedicine',
        'consent_data_storage',
        'consent_image_storage',
        'consented_at',
    ];

    protected function casts(): array
    {
        return [
            'consent_telemedicine' => 'boolean',
            'consent_data_storage' => 'boolean',
            'consent_image_storage' => 'boolean',
            'consented_at' => 'datetime',
            'height' => 'decimal:2',
            'weight' => 'decimal:2',
        ];
    }

    public function user()
    {
        return $this->belongsTo(User::class);
    }

    public function hasConsented(): bool
    {
        return $this->consent_telemedicine
            && $this->consent_data_storage
            && $this->consent_image_storage;
    }
}
