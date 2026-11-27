<?php

namespace App\Models;

use App\Traits\BelongsToTenant;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\SoftDeletes;
use Illuminate\Support\Str;

class Clinic extends Model
{
    use HasFactory, SoftDeletes, BelongsToTenant;

    protected $fillable = [
        'tenant_id',
        'name',
        'slug',
        'description',
        'logo_path',
        'email',
        'phone_number',
        'address',
        'city',
        'province',
        'postal_code',
        'latitude',
        'longitude',
        'landline_number',
        'operating_hours',
        'is_active',
        'booking_policies',
        'verified_at',
        'subscription_plan',
        'subscription_expires_at',
        'settings',
        'owner_id',
        'setup_status',
        'rejection_reason',
        'submitted_at',
        'approved_at',
        'approved_by',
    ];

    protected function casts(): array
    {
        return [
            'is_active' => 'boolean',
            'verified_at' => 'datetime',
            'subscription_expires_at' => 'datetime',
            'operating_hours' => 'array',
            'settings' => 'array',
            'booking_policies' => 'array',
            'latitude' => 'decimal:8',
            'longitude' => 'decimal:8',
            'submitted_at' => 'datetime',
            'approved_at' => 'datetime',
        ];
    }

    /**
     * Default booking policies, merged with clinic overrides.
     */
    public static function defaultBookingPolicies(): array
    {
        return [
            'downpayment_percentage' => 30,
            'min_advance_booking_hours' => 2,
            'cancellation_window_hours' => 24,
            'policy_notes' => null,
        ];
    }

    /**
     * Get a booking policy value with fallback to defaults.
     */
    public function bookingPolicy(string $key)
    {
        $policies = array_merge(static::defaultBookingPolicies(), $this->booking_policies ?? []);

        return $policies[$key] ?? null;
    }

    protected static function boot()
    {
        parent::boot();

        static::creating(function ($clinic) {
            if (empty($clinic->slug)) {
                $clinic->slug = Str::slug($clinic->name);
            }
        });
    }

    public function users()
    {
        return $this->belongsToMany(User::class, 'clinic_users')
            ->withPivot('role_in_clinic', 'is_primary', 'joined_at', 'status');
    }

    /**
     * Get the owner of this clinic.
     */
    public function ownerUser()
    {
        return $this->belongsTo(User::class, 'owner_id');
    }

    /**
     * Get the admin who approved this clinic.
     */
    public function approver()
    {
        return $this->belongsTo(User::class, 'approved_by');
    }

    /**
     * Get all invitations for this clinic.
     */
    public function invitations()
    {
        return $this->hasMany(ClinicInvitation::class);
    }

    /**
     * Get pending invitations for this clinic.
     */
    public function pendingInvitations()
    {
        return $this->invitations()->where('status', 'pending')->where('expires_at', '>', now());
    }

    /**
     * Get staff members (invited users) for this clinic.
     */
    public function staffMembers()
    {
        return $this->hasMany(User::class, 'invited_by_clinic_id');
    }

    /**
     * Get credential submission for this clinic.
     */
    public function credentialSubmission()
    {
        return $this->hasOne(CredentialSubmission::class)->where('credential_type', 'clinic');
    }

    public function owner()
    {
        return $this->users()->wherePivot('role_in_clinic', 'owner')->first();
    }

    public function dermatologists()
    {
        return $this->users()->wherePivot('role_in_clinic', 'dermatologist');
    }

    public function products()
    {
        return $this->hasMany(Product::class);
    }

    /**
     * Get the HR departments for this clinic.
     */
    public function hrDepartments()
    {
        return $this->hasMany(HrDepartment::class);
    }

    public function services()
    {
        return $this->hasMany(Service::class);
    }

    public function scopeActive($query)
    {
        return $query->where('is_active', true);
    }

    public function scopeVerified($query)
    {
        return $query->whereNotNull('verified_at');
    }

    public function scopeApproved($query)
    {
        return $query->where('setup_status', 'approved');
    }

    public function scopePendingReview($query)
    {
        return $query->where('setup_status', 'pending_review');
    }

    /**
     * Check if clinic is approved.
     */
    public function isApproved(): bool
    {
        return $this->setup_status === 'approved';
    }

    /**
     * Check if clinic is pending review.
     */
    public function isPendingReview(): bool
    {
        return $this->setup_status === 'pending_review';
    }

    /**
     * Check if clinic setup is in draft.
     */
    public function isDraft(): bool
    {
        return $this->setup_status === 'draft';
    }

    /**
     * Submit clinic for review.
     */
    public function submitForReview(): void
    {
        $this->update([
            'setup_status' => 'pending_review',
            'submitted_at' => now(),
        ]);
    }

    /**
     * Approve the clinic.
     */
    public function approve(int $approvedBy): void
    {
        $this->update([
            'setup_status' => 'approved',
            'is_active' => true,
            'verified_at' => now(),
            'approved_at' => now(),
            'approved_by' => $approvedBy,
        ]);
    }

    /**
     * Reject the clinic.
     */
    public function reject(string $reason): void
    {
        $this->update([
            'setup_status' => 'rejected',
            'rejection_reason' => $reason,
        ]);
    }
}
