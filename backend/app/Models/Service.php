<?php

namespace App\Models;

use App\Traits\BelongsToTenant;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\SoftDeletes;
use Illuminate\Support\Str;

class Service extends Model
{
    use HasFactory, SoftDeletes, BelongsToTenant;

    protected $fillable = [
        'tenant_id',
        'clinic_id',
        'name',
        'slug',
        'description',
        'category',
        'specialty',
        'price',
        'discounted_price',
        'duration_minutes',
        'preparation_instructions',
        'aftercare_instructions',
        'contraindications',
        'skin_type_suitability',
        'image_path',
        'is_active',
        'is_featured',
        'average_rating',
        'total_reviews',
        'requires_consultation',
        'max_daily_slots',
        'sort_order',
    ];

    protected $casts = [
        'price' => 'decimal:2',
        'discounted_price' => 'decimal:2',
        'duration_minutes' => 'integer',
        'is_active' => 'boolean',
        'is_featured' => 'boolean',
        'skin_type_suitability' => 'array',
        'average_rating' => 'decimal:2',
        'total_reviews' => 'integer',
        'requires_consultation' => 'boolean',
        'max_daily_slots' => 'integer',
        'sort_order' => 'integer',
    ];

    protected $appends = [
        'effective_price',
        'formatted_duration',
        'image_url',
    ];

    protected static function boot()
    {
        parent::boot();

        static::creating(function ($service) {
            if (empty($service->slug)) {
                $service->slug = Str::slug($service->name);
            }
        });

        static::updating(function ($service) {
            if ($service->isDirty('name') && empty($service->slug)) {
                $service->slug = Str::slug($service->name);
            }
        });
    }

    /**
     * Get the clinic that owns the service.
     */
    public function clinic()
    {
        return $this->belongsTo(Clinic::class);
    }

    /**
     * Get the schedules for the service.
     */
    public function schedules()
    {
        return $this->hasMany(ServiceSchedule::class);
    }

    /**
     * Get the blocked dates for the service.
     */
    public function blockedDates()
    {
        return $this->hasMany(ServiceBlockedDate::class);
    }

    // TODO: Add appointments() relationship when Appointment model is created in Phase 3 Week 7
    // public function appointments()
    // {
    //     return $this->hasMany(Appointment::class);
    // }

    // TODO: Add recommendations() relationship when Recommendation model is created in Phase 2
    // public function recommendations()
    // {
    //     return $this->morphMany(Recommendation::class, 'recommendable');
    // }

    /**
     * Scope a query to only include active services.
     */
    public function scopeActive($query)
    {
        return $query->where('is_active', true);
    }

    /**
     * Scope a query to only include featured services.
     */
    public function scopeFeatured($query)
    {
        return $query->where('is_featured', true);
    }

    /**
     * Get the effective price (discounted or regular).
     */
    public function getEffectivePriceAttribute()
    {
        return $this->discounted_price ?? $this->price;
    }

    /**
     * Get the full URL for the service image.
     */
    public function getImageUrlAttribute()
    {
        if (!$this->image_path) {
            return null;
        }

        // If it's already a full URL, return as is
        if (filter_var($this->image_path, FILTER_VALIDATE_URL)) {
            return $this->image_path;
        }

        // Otherwise, generate the full URL using Storage
        return url('storage/' . $this->image_path);
    }

    /**
     * Get duration in hours and minutes format.
     */
    public function getFormattedDurationAttribute()
    {
        $hours = floor($this->duration_minutes / 60);
        $minutes = $this->duration_minutes % 60;

        if ($hours > 0 && $minutes > 0) {
            return "{$hours}h {$minutes}m";
        } elseif ($hours > 0) {
            return "{$hours}h";
        } else {
            return "{$minutes}m";
        }
    }
}
