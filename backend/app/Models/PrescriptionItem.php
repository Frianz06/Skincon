<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class PrescriptionItem extends Model
{
    protected $fillable = [
        'prescription_id',
        'medication_name',
        'dosage',
        'frequency',
        'duration',
        'instructions',
        'type',
        'product_id',
        'quantity',
        'order',
    ];

    protected $casts = [
        'quantity' => 'integer',
        'order' => 'integer',
    ];

    /**
     * Medication types
     */
    public const TYPE_ORAL = 'oral';
    public const TYPE_TOPICAL = 'topical';
    public const TYPE_INJECTABLE = 'injectable';
    public const TYPE_OTHER = 'other';

    public static function typeOptions(): array
    {
        return [
            self::TYPE_ORAL => 'Oral',
            self::TYPE_TOPICAL => 'Topical',
            self::TYPE_INJECTABLE => 'Injectable',
            self::TYPE_OTHER => 'Other',
        ];
    }

    /**
     * Get the prescription this item belongs to.
     */
    public function prescription(): BelongsTo
    {
        return $this->belongsTo(Prescription::class);
    }

    /**
     * Get the linked product (if any).
     */
    public function product(): BelongsTo
    {
        return $this->belongsTo(Product::class);
    }

    /**
     * Check if this item is linked to a purchasable product.
     */
    public function hasProduct(): bool
    {
        return !is_null($this->product_id);
    }

    /**
     * Get formatted usage instructions.
     */
    public function getFormattedUsageAttribute(): string
    {
        $parts = [];

        if ($this->dosage) {
            $parts[] = $this->dosage;
        }

        if ($this->frequency) {
            $parts[] = $this->frequency;
        }

        if ($this->duration) {
            $parts[] = "for {$this->duration}";
        }

        return implode(', ', $parts);
    }
}
