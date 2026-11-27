<?php

namespace App\Models;

use App\Traits\Auditable;
use App\Traits\BelongsToTenant;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Database\Eloquent\SoftDeletes;

class ScmSupplier extends Model
{
    use HasFactory, SoftDeletes, BelongsToTenant, Auditable;

    protected $fillable = [
        'tenant_id',
        'name',
        'code',
        'contact_person',
        'email',
        'phone',
        'address',
        'city',
        'province',
        'payment_terms',
        'is_vat_registered',
        'lead_time_days',
        'rating',
        'is_active',
        'notes',
    ];

    protected $casts = [
        'is_active' => 'boolean',
        'is_vat_registered' => 'boolean',
        'rating' => 'decimal:2',
        'lead_time_days' => 'integer',
    ];

    protected static function booted(): void
    {
        static::creating(function (ScmSupplier $supplier) {
            if (empty($supplier->code)) {
                $lastCode = static::where('tenant_id', $supplier->tenant_id)
                    ->withTrashed()
                    ->orderByDesc('id')
                    ->value('code');

                $nextNum = 1;
                if ($lastCode && preg_match('/SUP-(\d+)/', $lastCode, $m)) {
                    $nextNum = (int) $m[1] + 1;
                }

                $supplier->code = 'SUP-' . str_pad($nextNum, 3, '0', STR_PAD_LEFT);
            }
        });
    }

    public function purchaseOrders(): HasMany
    {
        return $this->hasMany(ScmPurchaseOrder::class, 'supplier_id');
    }

    public function scopeActive($query)
    {
        return $query->where('is_active', true);
    }

    public function scopeSearch($query, string $term)
    {
        return $query->where(function ($q) use ($term) {
            $q->where('name', 'like', "%{$term}%")
              ->orWhere('code', 'like', "%{$term}%")
              ->orWhere('contact_person', 'like', "%{$term}%")
              ->orWhere('email', 'like', "%{$term}%");
        });
    }
}
