<?php

namespace App\Models;

use App\Traits\BelongsToTenant;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Appointment extends Model
{
    use HasFactory, BelongsToTenant;

    protected $fillable = [
        'tenant_id',
        'appointment_number',
        'patient_id',
        'service_id',
        'clinic_id',
        'dermatologist_id',
        'consultation_id',
        'appointment_date',
        'appointment_time',
        'duration_minutes',
        'status',
        'service_price',
        'total_amount',
        'downpayment_amount',
        'amount_paid',
        'payment_status',
        'payment_method',
        'payment_reference',
        'paid_at',
        'patient_notes',
        'clinic_notes',
        'cancellation_reason',
        'cancelled_at',
        'cancelled_by',
        'started_at',
        'completed_at',
        'rating',
        'review',
        'reviewed_at',
    ];

    protected $casts = [
        'appointment_date' => 'date',
        'appointment_time' => 'datetime:H:i:s',
        'paid_at' => 'datetime',
        'cancelled_at' => 'datetime',
        'started_at' => 'datetime',
        'completed_at' => 'datetime',
        'rating' => 'integer',
        'reviewed_at' => 'datetime',
        'service_price' => 'decimal:2',
        'total_amount' => 'decimal:2',
        'downpayment_amount' => 'decimal:2',
        'amount_paid' => 'decimal:2',
    ];

    // Status constants
    const STATUS_PENDING = 'pending';
    const STATUS_CONFIRMED = 'confirmed';
    const STATUS_IN_PROGRESS = 'in_progress';
    const STATUS_COMPLETED = 'completed';
    const STATUS_CANCELLED = 'cancelled';
    const STATUS_NO_SHOW = 'no_show';

    // Payment status constants
    const PAYMENT_UNPAID = 'unpaid';
    const PAYMENT_PARTIAL = 'partially_paid';
    const PAYMENT_PAID = 'paid';
    const PAYMENT_REFUNDED = 'refunded';

    /**
     * Remaining balance after payments made so far.
     */
    public function balanceDue(): float
    {
        return max(0, (float) $this->total_amount - (float) $this->amount_paid);
    }

    /**
     * Generate a unique appointment number
     */
    public static function generateAppointmentNumber(): string
    {
        $date = now()->format('Ymd');
        $lastAppointment = self::where('appointment_number', 'like', "APT-{$date}-%")
            ->orderBy('appointment_number', 'desc')
            ->lockForUpdate()
            ->first();

        if ($lastAppointment) {
            $lastNumber = (int) substr($lastAppointment->appointment_number, -4);
            $newNumber = str_pad($lastNumber + 1, 4, '0', STR_PAD_LEFT);
        } else {
            $newNumber = '0001';
        }

        return "APT-{$date}-{$newNumber}";
    }

    // Relationships
    public function patient()
    {
        return $this->belongsTo(User::class, 'patient_id');
    }

    public function service()
    {
        return $this->belongsTo(Service::class);
    }

    public function clinic()
    {
        return $this->belongsTo(Clinic::class);
    }

    public function dermatologist()
    {
        return $this->belongsTo(User::class, 'dermatologist_id');
    }

    public function consultation()
    {
        return $this->belongsTo(Consultation::class);
    }

    public function cancelledByUser()
    {
        return $this->belongsTo(User::class, 'cancelled_by');
    }

    // Scopes
    public function scopeUpcoming($query)
    {
        return $query->where('appointment_date', '>=', now()->toDateString())
            ->whereNotIn('status', [self::STATUS_CANCELLED, self::STATUS_COMPLETED, self::STATUS_NO_SHOW]);
    }

    public function scopePast($query)
    {
        return $query->where(function ($q) {
            $q->where('appointment_date', '<', now()->toDateString())
                ->orWhereIn('status', [self::STATUS_COMPLETED, self::STATUS_CANCELLED, self::STATUS_NO_SHOW]);
        });
    }

    public function scopeForPatient($query, $patientId)
    {
        return $query->where('patient_id', $patientId);
    }

    public function scopeForClinic($query, $clinicId)
    {
        return $query->where('clinic_id', $clinicId);
    }

    public function scopeForDermatologist($query, $dermatologistId)
    {
        return $query->where('dermatologist_id', $dermatologistId);
    }

    public function scopeOnDate($query, $date)
    {
        return $query->whereDate('appointment_date', $date);
    }

    // Status helpers
    public function isPending(): bool
    {
        return $this->status === self::STATUS_PENDING;
    }

    public function isConfirmed(): bool
    {
        return $this->status === self::STATUS_CONFIRMED;
    }

    public function isInProgress(): bool
    {
        return $this->status === self::STATUS_IN_PROGRESS;
    }

    public function isCompleted(): bool
    {
        return $this->status === self::STATUS_COMPLETED;
    }

    public function isCancelled(): bool
    {
        return $this->status === self::STATUS_CANCELLED;
    }

    public function canBeCancelled(): bool
    {
        return in_array($this->status, [self::STATUS_PENDING, self::STATUS_CONFIRMED]);
    }

    // Formatted accessors
    public function getFormattedDateAttribute(): string
    {
        return $this->appointment_date->format('F j, Y');
    }

    public function getFormattedTimeAttribute(): string
    {
        return \Carbon\Carbon::parse($this->appointment_time)->format('g:i A');
    }

    public function getFormattedDateTimeAttribute(): string
    {
        return $this->formatted_date . ' at ' . $this->formatted_time;
    }
}
