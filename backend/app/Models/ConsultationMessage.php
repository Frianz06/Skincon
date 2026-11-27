<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\SoftDeletes;

class ConsultationMessage extends Model
{
    use HasFactory, SoftDeletes;

    protected $fillable = [
        'consultation_id',
        'sender_id',
        'sender_type',
        'message_type',
        'is_auto_reply',
        'message',
        'image_path',
        'image_metadata',
        'product_id',
        'service_id',
        'recommendation_data',
        'is_read',
        'read_at',
    ];

    protected $casts = [
        'image_metadata' => 'array',
        'recommendation_data' => 'array',
        'is_auto_reply' => 'boolean',
        'is_read' => 'boolean',
        'read_at' => 'datetime',
    ];

    /**
     * Message types
     */
    public const TYPE_TEXT = 'text';
    public const TYPE_IMAGE = 'image';
    public const TYPE_SYSTEM = 'system';
    public const TYPE_RECOMMENDATION = 'recommendation';

    /**
     * Relationships
     */
    public function consultation(): BelongsTo
    {
        return $this->belongsTo(Consultation::class);
    }

    public function sender(): BelongsTo
    {
        return $this->belongsTo(User::class, 'sender_id');
    }

    public function product(): BelongsTo
    {
        return $this->belongsTo(Product::class);
    }

    public function service(): BelongsTo
    {
        return $this->belongsTo(Service::class);
    }

    /**
     * Check if message is from patient
     */
    public function getIsFromPatientAttribute(): bool
    {
        return $this->sender_type === 'patient';
    }

    /**
     * Check if message is from dermatologist
     */
    public function getIsFromDermatologistAttribute(): bool
    {
        return $this->sender_type === 'dermatologist';
    }

    /**
     * Get image URL
     */
    public function getImageUrlAttribute(): ?string
    {
        if ($this->image_path) {
            return asset('storage/' . $this->image_path);
        }
        return null;
    }

    /**
     * Mark as read
     */
    public function markAsRead(): void
    {
        if (!$this->is_read) {
            $this->update([
                'is_read' => true,
                'read_at' => now(),
            ]);
        }
    }

    /**
     * Scopes
     */
    public function scopeUnread($query)
    {
        return $query->where('is_read', false);
    }

    public function scopeFromPatient($query)
    {
        return $query->where('sender_type', 'patient');
    }

    public function scopeFromDermatologist($query)
    {
        return $query->where('sender_type', 'dermatologist');
    }

    /**
     * Create system message
     */
    public static function createSystemMessage(int $consultationId, string $message): self
    {
        $consultation = Consultation::findOrFail($consultationId);

        return self::create([
            'consultation_id' => $consultationId,
            'sender_id' => $consultation->dermatologist_id ?? $consultation->patient_id,
            'sender_type' => 'dermatologist',
            'message_type' => 'system',
            'message' => $message,
            'is_read' => false,
        ]);
    }

    /**
     * Create recommendation message
     */
    public static function createRecommendation(
        int $consultationId,
        int $senderId,
        ?int $productId = null,
        ?int $serviceId = null,
        ?string $message = null,
        ?array $additionalData = null
    ): self {
        return self::create([
            'consultation_id' => $consultationId,
            'sender_id' => $senderId,
            'sender_type' => 'dermatologist',
            'message_type' => self::TYPE_RECOMMENDATION,
            'message' => $message,
            'product_id' => $productId,
            'service_id' => $serviceId,
            'recommendation_data' => $additionalData,
            'is_read' => false,
        ]);
    }

    /**
     * Check if message is a recommendation
     */
    public function getIsRecommendationAttribute(): bool
    {
        return $this->message_type === self::TYPE_RECOMMENDATION;
    }

    /**
     * Get the recommended item (product or service)
     */
    public function getRecommendedItemAttribute()
    {
        if ($this->product_id) {
            return $this->product;
        }
        if ($this->service_id) {
            return $this->service;
        }
        return null;
    }
}
