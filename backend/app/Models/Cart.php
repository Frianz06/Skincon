<?php

namespace App\Models;

use App\Traits\BelongsToTenant;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Cart extends Model
{
    use HasFactory, BelongsToTenant;

    protected $fillable = [
        'tenant_id',
        'user_id',
        'clinic_id',
        'status',
        'converted_at',
        'expires_at',
    ];

    protected $casts = [
        'converted_at' => 'datetime',
        'expires_at' => 'datetime',
    ];

    protected $appends = [
        'item_count',
        'subtotal',
    ];

    /**
     * Get the user that owns the cart.
     */
    public function user()
    {
        return $this->belongsTo(User::class);
    }

    /**
     * Get the clinic associated with the cart.
     */
    public function clinic()
    {
        return $this->belongsTo(Clinic::class);
    }

    /**
     * Get the items in the cart.
     */
    public function items()
    {
        return $this->hasMany(CartItem::class);
    }

    /**
     * Scope to get active carts.
     */
    public function scopeActive($query)
    {
        return $query->where('status', 'active');
    }

    /**
     * Get the total number of items in the cart.
     */
    public function getItemCountAttribute()
    {
        return $this->items->sum('quantity');
    }

    /**
     * Get the subtotal of the cart.
     */
    public function getSubtotalAttribute()
    {
        return $this->items->sum(function ($item) {
            return $item->unit_price * $item->quantity;
        });
    }

    /**
     * Get or create an active cart for a user.
     */
    public static function getOrCreateForUser(User $user)
    {
        $cart = static::where('user_id', $user->id)
            ->active()
            ->first();

        if (!$cart) {
            $cart = static::create([
                'user_id' => $user->id,
                'status' => 'active',
                'expires_at' => now()->addDays(7),
            ]);
        }

        return $cart;
    }

    /**
     * Clear all items from the cart.
     */
    public function clear()
    {
        $this->items()->delete();
        $this->update(['clinic_id' => null]);
    }

    /**
     * Mark cart as converted to order.
     */
    public function markAsConverted()
    {
        $this->update([
            'status' => 'converted',
            'converted_at' => now(),
        ]);
    }
}
