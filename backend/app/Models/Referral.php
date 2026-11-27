<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Referral extends Model
{
    use HasFactory;

    protected $fillable = [
        'referral_number',
        'patient_id',
        'referring_dermatologist_id',
        'referred_dermatologist_id',
        'consultation_id',
        'tenant_id',
        'reason',
        'clinical_notes',
        'status',
        'urgency',
        'accepted_at',
        'declined_at',
        'decline_reason',
    ];

    protected $casts = [
        'accepted_at' => 'datetime',
        'declined_at' => 'datetime',
    ];

    public function patient()
    {
        return $this->belongsTo(User::class, 'patient_id');
    }

    public function referringDermatologist()
    {
        return $this->belongsTo(User::class, 'referring_dermatologist_id');
    }

    public function referredDermatologist()
    {
        return $this->belongsTo(User::class, 'referred_dermatologist_id');
    }

    public function consultation()
    {
        return $this->belongsTo(Consultation::class);
    }

    public function tenant()
    {
        return $this->belongsTo(Tenant::class);
    }

    public static function generateNumber(): string
    {
        $date = now()->format('Ymd');
        $random = str_pad(random_int(0, 9999), 4, '0', STR_PAD_LEFT);
        return "REF-{$date}-{$random}";
    }
}
