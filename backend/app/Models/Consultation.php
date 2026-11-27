<?php

namespace App\Models;

use App\Traits\BelongsToTenant;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Database\Eloquent\Relations\HasOne;

class Consultation extends Model
{
    use HasFactory, BelongsToTenant;

    protected $fillable = [
        'tenant_id',
        'consultation_number',
        'patient_id',
        'dermatologist_id',
        'clinic_id',
        'type',
        'status',
        'priority',
        'chief_complaint',
        'symptoms',
        'duration_of_symptoms',
        'previous_treatments',
        'allergies',
        'medications',
        'requested_at',
        'scheduled_at',
        'assigned_at',
        'started_at',
        'completed_at',
        'cancelled_at',
        'cancellation_reason',
        'closed_by',
        'consultation_fee',
        'is_paid',
        'paid_at',
        'payment_reference',
        'payment_method',
        'rating',
        'review',
        'reviewed_at',
    ];

    protected $casts = [
        'requested_at' => 'datetime',
        'scheduled_at' => 'datetime',
        'assigned_at' => 'datetime',
        'started_at' => 'datetime',
        'completed_at' => 'datetime',
        'cancelled_at' => 'datetime',
        'paid_at' => 'datetime',
        'reviewed_at' => 'datetime',
        'is_paid' => 'boolean',
        'consultation_fee' => 'decimal:2',
        'rating' => 'integer',
    ];

    protected $appends = ['has_diagnosis', 'is_chat_open', 'is_scheduled_waiting'];

    /**
     * Boot the model.
     */
    protected static function boot()
    {
        parent::boot();

        static::creating(function ($consultation) {
            if (empty($consultation->consultation_number)) {
                $consultation->consultation_number = self::generateConsultationNumber();
            }
            if (empty($consultation->requested_at)) {
                $consultation->requested_at = now();
            }
        });
    }

    /**
     * Generate unique consultation number
     */
    public static function generateConsultationNumber(): string
    {
        $prefix = 'CONS';
        $date = now()->format('Ymd');
        $random = strtoupper(substr(md5(uniqid(mt_rand(), true)), 0, 6));

        return "{$prefix}-{$date}-{$random}";
    }

    /**
     * Relationships
     */
    public function patient(): BelongsTo
    {
        return $this->belongsTo(User::class, 'patient_id');
    }

    public function dermatologist(): BelongsTo
    {
        return $this->belongsTo(User::class, 'dermatologist_id');
    }

    public function clinic(): BelongsTo
    {
        return $this->belongsTo(Clinic::class);
    }

    public function images(): HasMany
    {
        return $this->hasMany(ConsultationImage::class)->orderBy('order');
    }

    public function messages(): HasMany
    {
        return $this->hasMany(ConsultationMessage::class)->orderBy('created_at', 'asc');
    }

    /**
     * Get the diagnosis for this consultation.
     */
    public function diagnosis(): HasOne
    {
        return $this->hasOne(Diagnosis::class);
    }

    /**
     * Check if consultation has a diagnosis (accessor for JSON).
     */
    public function getHasDiagnosisAttribute(): bool
    {
        return $this->diagnosis()->exists();
    }

    /**
     * Get unread messages count for a user
     */
    public function unreadMessagesCount(int $userId): int
    {
        return $this->messages()
            ->where('sender_id', '!=', $userId)
            ->where('is_read', false)
            ->count();
    }

    /**
     * Get last message
     */
    public function getLastMessageAttribute()
    {
        return $this->messages()->latest()->first();
    }

    /**
     * Check if chat is open (consultation is active, paid, and scheduled time has arrived)
     */
    public function getIsChatOpenAttribute(): bool
    {
        if ($this->status !== 'in_progress') {
            return false;
        }

        // No scheduled time = walk-in, chat opens immediately
        if (!$this->scheduled_at) {
            return true;
        }

        // Chat opens when scheduled time has arrived
        return $this->scheduled_at->isPast();
    }

    /**
     * Check if consultation is paid but waiting for scheduled time
     */
    public function getIsScheduledWaitingAttribute(): bool
    {
        return $this->status === 'in_progress'
            && $this->scheduled_at
            && $this->scheduled_at->isFuture();
    }

    /**
     * Check if consultation is scheduled for the future
     */
    public function getIsScheduledAttribute(): bool
    {
        return $this->scheduled_at && $this->scheduled_at->isFuture();
    }

    /**
     * Check if consultation time has arrived
     */
    public function getHasStartedAttribute(): bool
    {
        return $this->scheduled_at && $this->scheduled_at->isPast();
    }

    /**
     * Scopes
     */
    public function scopePending($query)
    {
        return $query->where('status', 'pending');
    }

    public function scopeAssigned($query)
    {
        return $query->where('status', 'assigned');
    }

    public function scopeInProgress($query)
    {
        return $query->where('status', 'in_progress');
    }

    public function scopeCompleted($query)
    {
        return $query->where('status', 'completed');
    }

    public function scopeForPatient($query, $patientId)
    {
        return $query->where('patient_id', $patientId);
    }

    public function scopeForDermatologist($query, $dermatologistId)
    {
        return $query->where('dermatologist_id', $dermatologistId);
    }

    /**
     * Helper methods
     */
    public function assignToDermatologist($dermatologistId): void
    {
        $this->update([
            'dermatologist_id' => $dermatologistId,
            'status' => 'assigned',
            'assigned_at' => now(),
        ]);
    }

    public function start(): void
    {
        $this->update([
            'status' => 'in_progress',
            'started_at' => now(),
        ]);
    }

    public function complete(): void
    {
        $this->update([
            'status' => 'completed',
            'completed_at' => now(),
        ]);
    }

    public function cancel($reason = null): void
    {
        $this->update([
            'status' => 'cancelled',
            'cancelled_at' => now(),
            'cancellation_reason' => $reason,
        ]);
    }

    public function isPending(): bool
    {
        return $this->status === 'pending';
    }

    public function isAssigned(): bool
    {
        return $this->status === 'assigned';
    }

    public function isInProgress(): bool
    {
        return $this->status === 'in_progress';
    }

    public function isCompleted(): bool
    {
        return $this->status === 'completed';
    }

    public function isCancelled(): bool
    {
        return $this->status === 'cancelled';
    }

    /**
     * Close consultation by a party
     */
    public function close(string $closedBy): void
    {
        $this->update([
            'status' => 'completed',
            'completed_at' => now(),
            'closed_by' => $closedBy,
        ]);

        // Create system message
        ConsultationMessage::createSystemMessage(
            $this->id,
            "Consultation was closed by {$closedBy}."
        );
    }

    /**
     * Mark as paid - transitions to in_progress (chat opens when scheduled time arrives)
     */
    public function markAsPaid(string $paymentReference, string $paymentMethod): void
    {
        $isPayLater = in_array($paymentMethod, ['pay_later', 'cash']);
        $isScheduledFuture = $this->scheduled_at && $this->scheduled_at->isFuture();

        $this->update([
            'is_paid' => !$isPayLater,
            'paid_at' => $isPayLater ? null : now(),
            'payment_reference' => $paymentReference,
            'payment_method' => $paymentMethod,
            'status' => 'in_progress',
            'started_at' => $isScheduledFuture ? null : now(),
        ]);
    }

    /**
     * Reschedule consultation to a new date/time
     */
    public function reschedule(\Carbon\Carbon $newScheduledAt, ?string $reason = null): void
    {
        $oldScheduledAt = $this->scheduled_at;

        $this->update([
            'scheduled_at' => $newScheduledAt,
            'started_at' => null,
        ]);

        $message = 'Consultation rescheduled from '
            . ($oldScheduledAt ? $oldScheduledAt->format('M j, Y g:i A') : 'unscheduled')
            . ' to ' . $newScheduledAt->format('M j, Y g:i A');

        if ($reason) {
            $message .= ". Reason: {$reason}";
        }

        ConsultationMessage::createSystemMessage($this->id, $message);
    }

    /**
     * Mark a pay-later consultation as actually paid (dermatologist collects payment).
     */
    public function collectPayment(?string $paymentReference = null): void
    {
        $this->update([
            'is_paid' => true,
            'paid_at' => now(),
            'payment_reference' => $paymentReference ?: $this->payment_reference,
        ]);
    }

    /**
     * Reopen a completed consultation
     */
    public function reopen(): void
    {
        $this->update([
            'status' => 'in_progress',
            'completed_at' => null,
            'closed_by' => null,
        ]);
    }

    /**
     * Check if scheduled date has passed
     */
    public function isScheduledDatePassed(): bool
    {
        if (!$this->scheduled_at) {
            return true; // No scheduled date means can close anytime
        }

        return $this->scheduled_at->endOfDay()->isPast();
    }
}
