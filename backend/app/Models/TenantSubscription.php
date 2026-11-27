<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class TenantSubscription extends Model
{
    protected $fillable = [
        'tenant_id',
        'plan',
        'price_at_purchase',
        'starts_at',
        'ends_at',
        'status',
        'payment_reference',
        'auto_renew',
    ];

    protected function casts(): array
    {
        return [
            'price_at_purchase' => 'decimal:2',
            'starts_at' => 'datetime',
            'ends_at' => 'datetime',
            'auto_renew' => 'boolean',
        ];
    }

    // ===== RELATIONSHIPS =====

    public function tenant(): BelongsTo
    {
        return $this->belongsTo(Tenant::class);
    }

    // ===== HELPERS =====

    public function isActive(): bool
    {
        return $this->status === 'active' && $this->ends_at->isFuture();
    }

    public function daysRemaining(): int
    {
        if (!$this->ends_at || $this->ends_at->isPast()) {
            return 0;
        }

        return (int) now()->diffInDays($this->ends_at, false);
    }
}
