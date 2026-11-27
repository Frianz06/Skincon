<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\SoftDeletes;

class CrmMessage extends Model
{
    use HasFactory, SoftDeletes;

    protected $fillable = [
        'conversation_id',
        'sender_id',
        'sender_type',
        'message_type',
        'is_auto_reply',
        'message',
        'image_path',
        'image_metadata',
        'is_read',
        'read_at',
    ];

    protected $casts = [
        'image_metadata' => 'array',
        'is_auto_reply' => 'boolean',
        'is_read' => 'boolean',
        'read_at' => 'datetime',
    ];

    // Message type constants
    public const TYPE_TEXT = 'text';
    public const TYPE_IMAGE = 'image';
    public const TYPE_SYSTEM = 'system';

    // Sender type constants
    public const SENDER_PATIENT = 'patient';
    public const SENDER_STAFF = 'staff';

    /**
     * Relationships
     */
    public function conversation(): BelongsTo
    {
        return $this->belongsTo(CrmConversation::class, 'conversation_id');
    }

    public function sender(): BelongsTo
    {
        return $this->belongsTo(User::class, 'sender_id');
    }

    /**
     * Accessors
     */
    public function getIsFromPatientAttribute(): bool
    {
        return $this->sender_type === self::SENDER_PATIENT;
    }

    public function getIsFromStaffAttribute(): bool
    {
        return $this->sender_type === self::SENDER_STAFF;
    }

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
        return $query->where('sender_type', self::SENDER_PATIENT);
    }

    public function scopeFromStaff($query)
    {
        return $query->where('sender_type', self::SENDER_STAFF);
    }

    /**
     * Create system message
     */
    public static function createSystemMessage(int $conversationId, string $message, int $senderId): self
    {
        return self::create([
            'conversation_id' => $conversationId,
            'sender_id' => $senderId,
            'sender_type' => self::SENDER_STAFF,
            'message_type' => self::TYPE_SYSTEM,
            'message' => $message,
            'is_read' => false,
        ]);
    }
}
