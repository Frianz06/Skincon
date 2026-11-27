<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;

class CredentialSubmission extends Model
{
    use HasFactory;

    protected $fillable = [
        'user_id',
        'credential_type',
        'clinic_id',
        'medical_license_path',
        'medical_license_number',
        'government_id_path',
        'government_id_number',
        'selfie_photo_path',
        'signature_path',
        'clinic_documents_path',
        'business_permit_path',
        'business_permit_number',
        'dti_registration_path',
        'dti_registration_number',
        'bir_registration_path',
        'doh_lto_path',
        'sanitary_permit_path',
        'prc_license_number',
        'specializations',
        'years_of_experience',
        'additional_notes',
        'submitted_at',
        'reviewed_at',
        'reviewed_by',
        'status',
        'admin_notes',
        // Profile fields
        'consultation_fee',
        'bio',
        'education',
        'certifications',
    ];

    protected function casts(): array
    {
        return [
            'submitted_at' => 'datetime',
            'reviewed_at' => 'datetime',
            'education' => 'array',
            'certifications' => 'array',
            'specializations' => 'array',
            'consultation_fee' => 'decimal:2',
        ];
    }

    public function user()
    {
        return $this->belongsTo(User::class);
    }

    public function clinic()
    {
        return $this->belongsTo(Clinic::class);
    }

    public function reviewer()
    {
        return $this->belongsTo(User::class, 'reviewed_by');
    }

    public function scopePending($query)
    {
        return $query->where('status', 'pending');
    }

    public function scopeUnderReview($query)
    {
        return $query->where('status', 'under_review');
    }

    public function scopeClinicCredentials($query)
    {
        return $query->where('credential_type', 'clinic');
    }

    public function scopeDermatologistCredentials($query)
    {
        return $query->where('credential_type', 'dermatologist');
    }

    public function isClinicCredential(): bool
    {
        return $this->credential_type === 'clinic';
    }

    public function isDermatologistCredential(): bool
    {
        return $this->credential_type === 'dermatologist';
    }

    public function approve(User $reviewer, ?string $notes = null)
    {
        $this->update([
            'status' => 'approved',
            'reviewed_by' => $reviewer->id,
            'reviewed_at' => now(),
            'admin_notes' => $notes,
        ]);

        // Handle different credential types
        if ($this->isClinicCredential() && $this->clinic) {
            // Approve the clinic
            $this->clinic->approve($reviewer->id);
        } elseif ($this->isDermatologistCredential()) {
            // Check if this is for an owner who is also a dermatologist
            if ($this->user->isOwner() && $this->user->is_also_dermatologist) {
                $this->user->update([
                    'dermatologist_status' => 'approved',
                ]);
            } else {
                // Regular dermatologist approval
                $this->user->update([
                    'is_approved' => true,
                    'approval_status' => 'approved',
                ]);
            }
        }
    }

    public function reject(User $reviewer, string $reason)
    {
        $this->update([
            'status' => 'rejected',
            'reviewed_by' => $reviewer->id,
            'reviewed_at' => now(),
            'admin_notes' => $reason,
        ]);

        // Handle different credential types
        if ($this->isClinicCredential() && $this->clinic) {
            $this->clinic->reject($reason);
        } elseif ($this->isDermatologistCredential()) {
            if ($this->user->isOwner() && $this->user->is_also_dermatologist) {
                $this->user->update([
                    'dermatologist_status' => 'rejected',
                ]);
            } else {
                $this->user->update([
                    'is_approved' => false,
                    'approval_status' => 'rejected',
                    'rejection_reason' => $reason,
                ]);
            }
        }
    }
}
