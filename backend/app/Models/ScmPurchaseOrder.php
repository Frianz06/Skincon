<?php

namespace App\Models;

use App\Traits\Auditable;
use App\Traits\BelongsToTenant;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Database\Eloquent\SoftDeletes;

class ScmPurchaseOrder extends Model
{
    use HasFactory, SoftDeletes, BelongsToTenant, Auditable;

    const STATUS_DRAFT = 'draft';
    const STATUS_SUBMITTED = 'submitted';
    const STATUS_APPROVED = 'approved';
    const STATUS_PARTIALLY_RECEIVED = 'partially_received';
    const STATUS_RECEIVED = 'received';
    const STATUS_CANCELLED = 'cancelled';

    const TAX_NONE = 'none';
    const TAX_VAT_12 = 'vat_12';

    /** Philippine VAT rate applied when tax_type is vat_12. */
    const VAT_RATE = 0.12;

    protected $fillable = [
        'tenant_id',
        'po_number',
        'supplier_id',
        'clinic_id',
        'status',
        'current_approval_level',
        'order_date',
        'expected_delivery_date',
        'received_date',
        'subtotal',
        'tax_type',
        'tax_amount',
        'shipping_cost',
        'total_amount',
        'created_by',
        'approved_by',
        'approved_at',
        'rejection_reason',
        'notes',
    ];

    protected $casts = [
        'order_date' => 'date',
        'expected_delivery_date' => 'date',
        'received_date' => 'date',
        'approved_at' => 'datetime',
        'subtotal' => 'decimal:2',
        'tax_amount' => 'decimal:2',
        'shipping_cost' => 'decimal:2',
        'total_amount' => 'decimal:2',
    ];

    protected static function booted(): void
    {
        static::creating(function (ScmPurchaseOrder $po) {
            if (empty($po->po_number)) {
                $year = now()->format('Y');
                $lastPo = static::where('tenant_id', $po->tenant_id)
                    ->withTrashed()
                    ->where('po_number', 'like', "PO-{$year}-%")
                    ->orderByDesc('id')
                    ->value('po_number');

                $nextNum = 1;
                if ($lastPo && preg_match('/PO-\d{4}-(\d+)/', $lastPo, $m)) {
                    $nextNum = (int) $m[1] + 1;
                }

                $po->po_number = "PO-{$year}-" . str_pad($nextNum, 5, '0', STR_PAD_LEFT);
            }
        });
    }

    // ─── Relationships ────────────────────────────────────

    public function supplier(): BelongsTo
    {
        return $this->belongsTo(ScmSupplier::class, 'supplier_id');
    }

    public function clinic(): BelongsTo
    {
        return $this->belongsTo(Clinic::class);
    }

    public function items(): HasMany
    {
        return $this->hasMany(ScmPurchaseOrderItem::class, 'purchase_order_id');
    }

    public function creator(): BelongsTo
    {
        return $this->belongsTo(User::class, 'created_by');
    }

    public function approver(): BelongsTo
    {
        return $this->belongsTo(User::class, 'approved_by');
    }

    // ─── Scopes ───────────────────────────────────────────

    public function scopeByStatus($query, string $status)
    {
        return $query->where('status', $status);
    }

    public function scopeForSupplier($query, int $supplierId)
    {
        return $query->where('supplier_id', $supplierId);
    }

    // ─── State Methods ────────────────────────────────────

    public function submit(): void
    {
        if ($this->status !== self::STATUS_DRAFT) {
            throw new \RuntimeException('Only draft POs can be submitted.');
        }
        $this->update(['status' => self::STATUS_SUBMITTED]);
    }

    public function approve(User $user): void
    {
        if ($this->status !== self::STATUS_SUBMITTED) {
            throw new \RuntimeException('Only submitted POs can be approved.');
        }

        $chain = $this->approvalChain();

        // No chain configured — single approval closes the PO (legacy behaviour)
        if ($chain->isEmpty()) {
            $this->update([
                'status' => self::STATUS_APPROVED,
                'approved_by' => $user->id,
                'approved_at' => now(),
            ]);
            return;
        }

        $nextLevel = $this->current_approval_level + 1;
        $approversForLevel = $chain->where('level', $nextLevel);

        if ($approversForLevel->isEmpty()) {
            throw new \RuntimeException('No approver is configured for the next approval level.');
        }

        if (!$user->bypassesRbac() && !$approversForLevel->pluck('approver_id')->contains($user->id)) {
            throw new \RuntimeException('This purchase order is awaiting approval from a different approver.');
        }

        $isFinalLevel = $nextLevel >= $chain->max('level');

        $this->update([
            'current_approval_level' => $nextLevel,
            'status' => $isFinalLevel ? self::STATUS_APPROVED : self::STATUS_SUBMITTED,
            'approved_by' => $user->id,
            'approved_at' => $isFinalLevel ? now() : $this->approved_at,
        ]);
    }

    public function reject(User $user, string $reason): void
    {
        if ($this->status !== self::STATUS_SUBMITTED) {
            throw new \RuntimeException('Only submitted POs can be rejected.');
        }
        $this->update([
            'status' => self::STATUS_DRAFT,
            'current_approval_level' => 0,
            'approved_by' => $user->id,
            'approved_at' => now(),
            'rejection_reason' => $reason,
        ]);
    }

    /**
     * Configured approval chain for purchase orders in this tenant.
     * Finance sign-off is modelled as a level in this chain.
     */
    public function approvalChain()
    {
        return HrApprovalHierarchy::withoutGlobalScopes()
            ->where('tenant_id', $this->tenant_id)
            ->forType('purchase_order')
            ->active()
            ->ordered()
            ->with('approver:id,name')
            ->get();
    }

    /**
     * Who must act on this PO next, if a chain is configured.
     */
    public function pendingApprovers()
    {
        if ($this->status !== self::STATUS_SUBMITTED) {
            return collect();
        }

        return $this->approvalChain()->where('level', $this->current_approval_level + 1);
    }

    public function canBeApprovedBy(User $user): bool
    {
        if (!$this->canBeApproved()) {
            return false;
        }

        if ($user->bypassesRbac()) {
            return true;
        }

        $pending = $this->pendingApprovers();

        // No chain configured — fall back to the permission check alone
        return $pending->isEmpty() || $pending->pluck('approver_id')->contains($user->id);
    }

    public function canBeEdited(): bool
    {
        return $this->status === self::STATUS_DRAFT;
    }

    public function canBeApproved(): bool
    {
        return $this->status === self::STATUS_SUBMITTED;
    }

    public function canReceiveStock(): bool
    {
        return in_array($this->status, [self::STATUS_APPROVED, self::STATUS_PARTIALLY_RECEIVED]);
    }

    /**
     * Tax is always derived here, never accepted from the client, so a PO's
     * VAT cannot be set to an arbitrary figure by whoever posts the request.
     */
    public function recalculateTotals(): void
    {
        $subtotal = (float) $this->items()->sum('total_cost');
        $tax = $this->taxFor($subtotal);

        $this->update([
            'subtotal' => $subtotal,
            'tax_amount' => $tax,
            'total_amount' => $subtotal + $tax + (float) $this->shipping_cost,
        ]);
    }

    public function taxFor(float $subtotal): float
    {
        return $this->tax_type === self::TAX_VAT_12
            ? round($subtotal * self::VAT_RATE, 2)
            : 0.0;
    }
}
