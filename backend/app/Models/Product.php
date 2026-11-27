<?php

namespace App\Models;

use App\Traits\BelongsToTenant;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\SoftDeletes;
use Illuminate\Support\Str;

class Product extends Model
{
    use HasFactory, SoftDeletes, BelongsToTenant;

    protected $fillable = [
        'tenant_id',
        'clinic_id',
        'sku',
        'name',
        'slug',
        'description',
        'ingredients',
        'category',
        'brand',
        'prescription_required',
        'price',
        'discounted_price',
        'stock_quantity',
        'low_stock_threshold',
        'image_path',
        'additional_images',
        'usage_instructions',
        'warnings',
        'side_effects',
        'benefits',
        'drawbacks',
        'skin_type_suitability',
        'size_volume',
        'unit_of_measure',
        'is_active',
        'is_featured',
        'sort_order',
    ];

    protected $casts = [
        'prescription_required' => 'boolean',
        'price' => 'decimal:2',
        'discounted_price' => 'decimal:2',
        'stock_quantity' => 'integer',
        'low_stock_threshold' => 'integer',
        'additional_images' => 'array',
        'skin_type_suitability' => 'array',
        'benefits' => 'array',
        'drawbacks' => 'array',
        'is_active' => 'boolean',
        'is_featured' => 'boolean',
        'sort_order' => 'integer',
    ];

    protected $appends = [
        'effective_price',
        'image_url',
    ];

    protected static function boot()
    {
        parent::boot();

        static::creating(function ($product) {
            if (empty($product->slug)) {
                $baseSlug = Str::slug($product->name);
                $slug = $baseSlug;
                $counter = 1;
                while (static::withoutGlobalScopes()->where('slug', $slug)->exists()) {
                    $slug = $baseSlug . '-' . $counter++;
                }
                $product->slug = $slug;
            }
        });

        static::updating(function ($product) {
            if ($product->isDirty('name') && empty($product->slug)) {
                $product->slug = Str::slug($product->name);
            }
        });
    }

    /**
     * Get the clinic that owns the product.
     */
    public function clinic()
    {
        return $this->belongsTo(Clinic::class);
    }

    // TODO: Add recommendations() relationship when Recommendation model is created in Phase 2
    // public function recommendations()
    // {
    //     return $this->morphMany(Recommendation::class, 'recommendable');
    // }

    /**
     * Scope a query to only include active products.
     */
    public function scopeActive($query)
    {
        return $query->where('is_active', true);
    }

    /**
     * Scope a query to only include featured products.
     */
    public function scopeFeatured($query)
    {
        return $query->where('is_featured', true);
    }

    /**
     * Scope a query to only include in-stock products.
     */
    public function scopeInStock($query)
    {
        return $query->where('stock_quantity', '>', 0);
    }

    /**
     * Scope a query to only include low-stock products.
     */
    public function scopeLowStock($query)
    {
        return $query->whereColumn('stock_quantity', '<=', 'low_stock_threshold');
    }

    /**
     * Get the effective price (discounted or regular).
     */
    public function getEffectivePriceAttribute()
    {
        return $this->discounted_price ?? $this->price;
    }

    /**
     * Get the full URL for the product image.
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
     * Check if product is low on stock.
     */
    public function isLowStock()
    {
        return $this->stock_quantity <= $this->low_stock_threshold;
    }

    /**
     * Check if product is out of stock.
     */
    public function isOutOfStock()
    {
        return $this->stock_quantity <= 0;
    }

    public function stockMovements(): \Illuminate\Database\Eloquent\Relations\HasMany
    {
        return $this->hasMany(ScmStockMovement::class);
    }

    public function purchaseOrderItems(): \Illuminate\Database\Eloquent\Relations\HasMany
    {
        return $this->hasMany(ScmPurchaseOrderItem::class);
    }
}
