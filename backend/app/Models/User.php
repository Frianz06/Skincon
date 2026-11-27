<?php

namespace App\Models;

use App\Notifications\VerifyEmailNotification;
use Illuminate\Contracts\Auth\MustVerifyEmail;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\SoftDeletes;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use Laravel\Sanctum\HasApiTokens;
use Spatie\Permission\Traits\HasRoles;

class User extends Authenticatable implements MustVerifyEmail
{
    use HasFactory, Notifiable, HasApiTokens, HasRoles, SoftDeletes;

    /**
     * The attributes that are mass assignable.
     *
     * @var list<string>
     */
    protected $fillable = [
        'name',
        'email',
        'password',
        'user_type',
        'access_level',
        'tenant_id',
        'is_approved',
        'approval_status',
        'rejection_reason',
        'profile_photo_path',
        'phone_number',
        'date_of_birth',
        'gender',
        'status',
        'last_login_at',
        'invited_by_clinic_id',
        'invited_by_user_id',
        'is_also_dermatologist',
        'dermatologist_status',
    ];

    /**
     * The attributes that should be hidden for serialization.
     *
     * @var list<string>
     */
    protected $hidden = [
        'password',
        'remember_token',
    ];

    /**
     * Get the attributes that should be cast.
     *
     * @return array<string, string>
     */
    protected function casts(): array
    {
        return [
            'email_verified_at' => 'datetime',
            'password' => 'hashed',
            'date_of_birth' => 'date',
            'last_login_at' => 'datetime',
            'is_approved' => 'boolean',
            'is_also_dermatologist' => 'boolean',
        ];
    }

    /**
     * Relationships
     */
    public function patient()
    {
        return $this->hasOne(Patient::class);
    }

    /**
     * Get the tenant this user belongs to.
     */
    public function tenant()
    {
        return $this->belongsTo(Tenant::class);
    }

    public function credentialSubmission()
    {
        return $this->hasOne(CredentialSubmission::class)->latest();
    }

    public function credentialSubmissions()
    {
        return $this->hasMany(CredentialSubmission::class);
    }

    /**
     * PRC license number taken from this user's approved credential submission.
     *
     * Only an approved submission counts — an unverified number must never be
     * printed on a prescription. Returned on demand rather than appended to the
     * model so the license is not leaked into unrelated API responses.
     */
    public function approvedPrcLicenseNumber(): ?string
    {
        return $this->approvedDermatologistCredential()?->prc_license_number;
    }

    /**
     * Storage path of the signature image from this user's approved credential.
     *
     * Like the license number, only an approved submission counts: an unreviewed
     * signature must never be stamped onto a prescription.
     */
    public function approvedSignaturePath(): ?string
    {
        return $this->approvedDermatologistCredential()?->signature_path;
    }

    protected function approvedDermatologistCredential(): ?CredentialSubmission
    {
        return $this->credentialSubmissions()
            ->where('status', 'approved')
            ->orderByDesc('reviewed_at')
            ->first();
    }

    /**
     * Get the clinic owned by this user (for owners).
     */
    public function ownedClinic()
    {
        return $this->hasOne(Clinic::class, 'owner_id');
    }

    /**
     * Get the clinic this user was invited to.
     */
    public function invitedClinic()
    {
        return $this->belongsTo(Clinic::class, 'invited_by_clinic_id');
    }

    /**
     * Get the user who invited this user.
     */
    public function invitedBy()
    {
        return $this->belongsTo(User::class, 'invited_by_user_id');
    }

    /**
     * Get invitations sent by this user.
     */
    public function sentInvitations()
    {
        return $this->hasMany(ClinicInvitation::class, 'invited_by');
    }

    public function clinics()
    {
        return $this->belongsToMany(Clinic::class, 'clinic_users')
            ->withPivot('role_in_clinic', 'is_primary', 'joined_at', 'status');
    }

    public function consultationsAsPatient()
    {
        return $this->hasMany(Consultation::class, 'patient_id');
    }

    public function consultationsAsDermatologist()
    {
        return $this->hasMany(Consultation::class, 'dermatologist_id');
    }

    public function addresses()
    {
        return $this->hasMany(Address::class);
    }

    public function schedules()
    {
        return $this->hasMany(DermatologistSchedule::class, 'dermatologist_id');
    }

    public function blockedDates()
    {
        return $this->hasMany(DermatologistBlockedDate::class, 'dermatologist_id');
    }

    public function dermatologistProfile()
    {
        return $this->hasOne(DermatologistProfile::class);
    }

    /**
     * Get the HR employee record linked to this user.
     */
    public function hrEmployee()
    {
        return $this->hasOne(HrEmployee::class);
    }

    /**
     * Scopes
     */
    public function scopeApproved($query)
    {
        return $query->where('is_approved', true)->where('approval_status', 'approved');
    }

    public function scopePending($query)
    {
        return $query->where('approval_status', 'pending');
    }

    public function scopeActive($query)
    {
        return $query->where('status', 'active');
    }

    public function scopeByUserType($query, string $type)
    {
        return $query->where('user_type', $type);
    }

    /**
     * Helpers
     */
    public function isApproved(): bool
    {
        return $this->is_approved && $this->approval_status === 'approved';
    }

    public function needsApproval(): bool
    {
        return in_array($this->user_type, ['dermatologist', 'branch_manager', 'clinic_manager', 'clinic_admin']) && !$this->isApproved();
    }

    public function isSuperAdmin(): bool
    {
        return $this->user_type === 'platform_admin' || $this->user_type === 'super_admin';
    }

    public function isPlatformAdmin(): bool
    {
        return $this->user_type === 'platform_admin' || $this->user_type === 'super_admin';
    }

    /**
     * Check if user bypasses RBAC (access_level = 0)
     */
    public function bypassesRbac(): bool
    {
        return $this->access_level === 0;
    }

    /**
     * Check if user requires RBAC (access_level = 1)
     */
    public function requiresRbac(): bool
    {
        return $this->access_level === 1;
    }

    /**
     * Check if user belongs to a tenant.
     */
    public function hasTenant(): bool
    {
        return $this->tenant_id !== null;
    }

    /**
     * Check if user belongs to the given tenant.
     */
    public function belongsToTenant(int|Tenant $tenant): bool
    {
        $tenantId = $tenant instanceof Tenant ? $tenant->id : $tenant;
        return $this->tenant_id === $tenantId;
    }

    /**
     * Get all clinics this user can access within their tenant.
     */
    public function accessibleClinics()
    {
        if (!$this->tenant_id) {
            return collect();
        }

        // Owner can access all clinics in their tenant
        if ($this->isOwner()) {
            return Clinic::where('tenant_id', $this->tenant_id)->get();
        }

        // Staff can only access their invited clinic
        if ($this->invited_by_clinic_id) {
            return Clinic::where('id', $this->invited_by_clinic_id)->get();
        }

        return collect();
    }

    public function isPatient(): bool
    {
        return $this->user_type === 'patient';
    }

    public function isDermatologist(): bool
    {
        return $this->user_type === 'dermatologist'
            || $this->hasRole('dermatologist')
            || ($this->isOwner() && $this->is_also_dermatologist);
    }

    /**
     * May this user open patient consultations (medical records, chat, diagnosis)?
     * Non-medical owners and branch managers must not read patient medical data —
     * they get clinic oversight through dashboard and analytics aggregates instead.
     */
    public function isVerifiedMedicalStaff(): bool
    {
        if ($this->user_type === 'dermatologist' || $this->hasRole('dermatologist')) {
            return $this->isApproved();
        }

        if ($this->is_also_dermatologist) {
            return $this->dermatologist_status === 'approved';
        }

        return false;
    }

    public function isClinicAdmin(): bool
    {
        return $this->user_type === 'branch_manager' || $this->user_type === 'clinic_manager' || $this->user_type === 'clinic_admin'
            || $this->hasRole('branch_manager') || $this->hasRole('clinic_manager') || $this->hasRole('clinic_admin');
    }

    public function isBranchManager(): bool
    {
        return $this->isClinicAdmin();
    }

    public function isClinicManager(): bool
    {
        return $this->isBranchManager();
    }

    public function isOwner(): bool
    {
        return $this->user_type === 'owner';
    }

    public function isStaff(): bool
    {
        return $this->user_type === 'staff';
    }

    /**
     * Get the clinic this user belongs to (either owned or invited).
     * Supports multi-tenant architecture with clinic_user pivot table.
     */
    public function getClinicAttribute()
    {
        // Check if ownedClinic relationship is loaded
        if ($this->relationLoaded('ownedClinic') && $this->ownedClinic) {
            return $this->ownedClinic;
        }
        
        // Check if invitedClinic relationship is loaded
        if ($this->relationLoaded('invitedClinic') && $this->invitedClinic) {
            return $this->invitedClinic;
        }
        
        // Lazy load based on user type/data
        if ($this->isOwner()) {
            return $this->ownedClinic()->first();
        }
        
        if ($this->invited_by_clinic_id) {
            return $this->invitedClinic()->first();
        }
        
        // Multi-tenant: Check clinic_user pivot table for primary clinic
        if ($this->relationLoaded('clinics') && $this->clinics->isNotEmpty()) {
            // Get primary clinic first
            $primaryClinic = $this->clinics->where('pivot.is_primary', true)->first();
            if ($primaryClinic) {
                return $primaryClinic;
            }
            // Fallback to first clinic
            return $this->clinics->first();
        }
        
        // Lazy load from clinic_user pivot
        $primaryClinic = $this->clinics()->wherePivot('is_primary', true)->first();
        if ($primaryClinic) {
            return $primaryClinic;
        }
        
        // Fallback to first associated clinic
        return $this->clinics()->first();
    }

    /**
     * Check if owner can also act as dermatologist.
     */
    public function canActAsDermatologist(): bool
    {
        if ($this->user_type === 'dermatologist') {
            return $this->isApproved();
        }
        if ($this->isOwner() && $this->is_also_dermatologist) {
            return $this->dermatologist_status === 'approved';
        }
        return false;
    }

    /**
     * Send the email verification notification.
     */
    public function sendEmailVerificationNotification()
    {
        $this->notify(new VerifyEmailNotification);
    }
}
