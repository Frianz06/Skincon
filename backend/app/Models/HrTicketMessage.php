<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\SoftDeletes;

class HrTicketMessage extends Model
{
    use HasFactory, SoftDeletes;

    protected $fillable = [
        'hr_ticket_id',
        'sender_id',
        'sender_type',
        'message_type',
        'message',
        'image_path',
        'image_metadata',
        'is_read',
        'read_at',
    ];

    protected $casts = [
        'image_metadata' => 'array',
        'is_read' => 'boolean',
        'read_at' => 'datetime',
    ];

    // Message type constants
    public const TYPE_TEXT = 'text';
    public const TYPE_IMAGE = 'image';
    public const TYPE_SYSTEM = 'system';

    // Sender type constants
    public const SENDER_TENANT_USER = 'tenant_user';
    public const SENDER_SUPPORT_AGENT = 'support_agent';

    /**
     * Relationships
     */
    public function ticket(): BelongsTo
    {
        return $this->belongsTo(HrTicket::class, 'hr_ticket_id');
    }

    public function sender(): BelongsTo
    {
        return $this->belongsTo(User::class, 'sender_id');
    }

    /**
     * Accessors
     */
    public function getIsFromTenantUserAttribute(): bool
    {
        return $this->sender_type === self::SENDER_TENANT_USER;
    }

    public function getIsFromSupportAgentAttribute(): bool
    {
        return $this->sender_type === self::SENDER_SUPPORT_AGENT;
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

    public function scopeFromTenantUser($query)
    {
        return $query->where('sender_type', self::SENDER_TENANT_USER);
    }

    public function scopeFromSupportAgent($query)
    {
        return $query->where('sender_type', self::SENDER_SUPPORT_AGENT);
    }

    /**
     * Create system message
     */
    public static function createSystemMessage(int $ticketId, string $message, int $senderId): self
    {
        return self::create([
            'hr_ticket_id' => $ticketId,
            'sender_id' => $senderId,
            'sender_type' => self::SENDER_SUPPORT_AGENT,
            'message_type' => self::TYPE_SYSTEM,
            'message' => $message,
            'is_read' => false,
        ]);
    }
}
