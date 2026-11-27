<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\SoftDeletes;
use Illuminate\Support\Str;

class Tenant extends Model
{
    use HasFactory, SoftDeletes;

    /**
     * The attributes that are mass assignable.
     *
     * @var array<int, string>
     */
    protected $fillable = [
        'name',
        'slug',
        'billing_email',
        'subscription_plan',
        'subscription_expires_at',
        'trial_ends_at',
        'settings',
        'is_active',
    ];

    /**
     * The attributes that should be cast.
     *
     * @return array<string, string>
     */
    protected function casts(): array
    {
        return [
            'settings' => 'array',
            'subscription_expires_at' => 'datetime',
            'trial_ends_at' => 'datetime',
            'is_active' => 'boolean',
        ];
    }

    /**
     * Boot method to auto-generate slug.
     */
    protected static function boot()
    {
        parent::boot();

        static::creating(function ($tenant) {
            if (empty($tenant->slug)) {
                $tenant->slug = Str::slug($tenant->name);
            }
        });
    }

    /**
     * Check if tenant subscription is active.
     */
    public function isSubscriptionActive(): bool
    {
        if ($this->subscription_plan === 'free') {
            return true;
        }

        return $this->subscription_expires_at && $this->subscription_expires_at->isFuture();
    }

    /**
     * Check if tenant is on trial.
     */
    public function isOnTrial(): bool
    {
        return $this->trial_ends_at && $this->trial_ends_at->isFuture();
    }

    /**
     * Get the tenant's effective subscription status.
     */
    public function getSubscriptionStatus(): string
    {
        if ($this->isOnTrial()) {
            return 'trial';
        }

        if ($this->isSubscriptionActive()) {
            return 'active';
        }

        return 'expired';
    }

    /**
     * Check if tenant has a premium or enterprise subscription.
     */
    public function isPremium(): bool
    {
        return in_array($this->subscription_plan, ['premium', 'enterprise']) && $this->isSubscriptionActive();
    }

    /**
     * Get the featured item limit based on subscription plan.
     */
    public function getFeaturedLimit(): int
    {
        return match ($this->subscription_plan) {
            'enterprise' => PHP_INT_MAX,
            'premium' => (int) (PlatformSetting::get('premium_featured_limit', 10)),
            'basic', 'free' => 0,
            default => 0,
        };
    }

    /**
     * Check if tenant can feature more items of a given type.
     */
    public function canFeatureMore(string $type = 'product'): bool
    {
        if (!$this->id) return false;

        $limit = $this->getFeaturedLimit();
        if ($limit === 0) return false;
        if ($limit >= PHP_INT_MAX) return true;

        $currentCount = match ($type) {
            'product' => Product::withoutGlobalScope('tenant')->where('tenant_id', $this->id)->where('is_featured', true)->count(),
            'service' => Service::withoutGlobalScope('tenant')->where('tenant_id', $this->id)->where('is_featured', true)->count(),
            default => 0,
        };

        return $currentCount < $limit;
    }

    /**
     * Get the tenant's active subscription record.
     */
    public function activeSubscription()
    {
        return $this->subscriptions()
            ->where('status', 'active')
            ->where('ends_at', '>', now())
            ->latest('ends_at')
            ->first();
    }

    // ===== RELATIONSHIPS =====

    /**
     * Get all commissions for this tenant.
     */
    public function commissions()
    {
        return $this->hasMany(PlatformCommission::class);
    }

    /**
     * Get all subscriptions for this tenant.
     */
    public function subscriptions()
    {
        return $this->hasMany(TenantSubscription::class);
    }

    /**
     * Get all clinics belonging to this tenant.
     */
    public function clinics()
    {
        return $this->hasMany(Clinic::class);
    }

    /**
     * Get all users belonging to this tenant.
     */
    public function users()
    {
        return $this->hasMany(User::class);
    }

    /**
     * Get all products belonging to this tenant.
     */
    public function products()
    {
        return $this->hasMany(Product::class);
    }

    /**
     * Get all services belonging to this tenant.
     */
    public function services()
    {
        return $this->hasMany(Service::class);
    }

    /**
     * Get all orders belonging to this tenant.
     */
    public function orders()
    {
        return $this->hasMany(Order::class);
    }

    /**
     * Get all consultations belonging to this tenant.
     */
    public function consultations()
    {
        return $this->hasMany(Consultation::class);
    }

    /**
     * Get all appointments belonging to this tenant.
     */
    public function appointments()
    {
        return $this->hasMany(Appointment::class);
    }

    /**
     * Get the owner user of this tenant (the user who created/owns the business).
     */
    public function owner()
    {
        return $this->users()->where('user_type', 'owner')->first();
    }

    /**
     * Get all staff members (non-patients) of this tenant.
     */
    public function staff()
    {
        return $this->users()->whereIn('user_type', ['owner', 'branch_manager', 'clinic_manager', 'dermatologist', 'staff']);
    }
}
