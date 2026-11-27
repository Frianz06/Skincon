<?php

namespace App\Models;

use App\Traits\BelongsToTenant;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Database\Eloquent\SoftDeletes;

class HrJobPosting extends Model
{
    use HasFactory, BelongsToTenant, SoftDeletes;

    protected $table = 'hr_job_postings';

    protected $fillable = [
        'tenant_id',
        'clinic_id',
        'position_id',
        'title',
        'description',
        'requirements',
        'type',
        'status',
        'deadline',
        'slots',
        'published_at',
        'closed_at',
    ];

    protected function casts(): array
    {
        return [
            'deadline' => 'date',
            'published_at' => 'datetime',
            'closed_at' => 'datetime',
            'slots' => 'integer',
        ];
    }

    protected $appends = ['employment_type'];

    /**
     * Expose 'type' column as 'employment_type' for frontend compatibility.
     */
    public function getEmploymentTypeAttribute(): ?string
    {
        return $this->type;
    }

    // ─── Relationships ────────────────────────────────────────

    public function tenant(): BelongsTo
    {
        return $this->belongsTo(Tenant::class);
    }

    public function clinic(): BelongsTo
    {
        return $this->belongsTo(Clinic::class);
    }

    public function position(): BelongsTo
    {
        return $this->belongsTo(HrPosition::class, 'position_id');
    }

    public function applications(): HasMany
    {
        return $this->hasMany(HrApplication::class, 'job_posting_id');
    }

    // ─── Scopes ───────────────────────────────────────────────

    public function scopePublished($query)
    {
        return $query->where('status', 'published');
    }

    public function scopeActive($query)
    {
        return $query->where('status', 'published')
            ->where(function ($q) {
                $q->whereNull('deadline')
                  ->orWhere('deadline', '>=', now()->toDateString());
            });
    }
}
