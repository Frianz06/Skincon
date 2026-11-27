<?php

namespace App\Services;

use App\Models\Product;
use App\Models\ScmPurchaseOrder;
use App\Models\ScmStockMovement;
use App\Models\User;
use App\Notifications\LowStockNotification;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Notification;

class StockManagementService
{
    public function recordMovement(
        Product $product,
        string $type,
        int $quantity,
        ?User $performer = null,
        ?Model $reference = null,
        ?string $reason = null
    ): ScmStockMovement {
        $movement = DB::transaction(function () use (&$product, $type, $quantity, $performer, $reference, $reason) {
            $product = Product::lockForUpdate()->find($product->id);

            $quantityBefore = $product->stock_quantity ?? 0;
            $quantityAfter = $quantityBefore + $quantity;

            $product->update(['stock_quantity' => $quantityAfter]);

            return ScmStockMovement::create([
                'tenant_id' => $product->tenant_id,
                'product_id' => $product->id,
                'clinic_id' => $product->clinic_id ?? null,
                'movement_type' => $type,
                'quantity' => $quantity,
                'quantity_before' => $quantityBefore,
                'quantity_after' => $quantityAfter,
                'reference_type' => $reference ? get_class($reference) : null,
                'reference_id' => $reference?->id,
                'reason' => $reason,
                'performed_by' => $performer?->id,
            ]);
        });

        $this->notifyIfLowStock($product, $movement->quantity_before);

        return $movement;
    }

    /**
     * Notify inventory managers when stock crosses the low-stock threshold.
     * Only fires on the crossing (before > threshold, after <= threshold) to avoid spam.
     */
    public function notifyIfLowStock(Product $product, int $quantityBefore): void
    {
        $product->refresh();
        $threshold = $product->low_stock_threshold ?? 0;

        if ($product->stock_quantity > $threshold || $quantityBefore <= $threshold) {
            return;
        }

        $recipients = User::where('tenant_id', $product->tenant_id)
            ->whereIn('user_type', ['owner', 'clinic_admin', 'branch_manager', 'clinic_manager'])
            ->get();

        if ($recipients->isNotEmpty()) {
            Notification::send($recipients, new LowStockNotification($product));
        }
    }

    public function receiveFromPurchaseOrder(ScmPurchaseOrder $po, array $receivedItems, User $performer): void
    {
        DB::transaction(function () use ($po, $receivedItems, $performer) {
            $allFullyReceived = true;

            foreach ($receivedItems as $itemData) {
                $poItem = $po->items()->findOrFail($itemData['item_id']);
                $qtyReceiving = (int) $itemData['quantity_received'];

                if ($qtyReceiving <= 0) continue;

                $newReceived = $poItem->quantity_received + $qtyReceiving;
                $updateData = ['quantity_received' => $newReceived];

                // Save discrepancy reason if partial delivery
                if (!empty($itemData['discrepancy_reason'])) {
                    $updateData['discrepancy_reason'] = $itemData['discrepancy_reason'];
                }

                $poItem->update($updateData);

                $this->recordMovement(
                    $poItem->product,
                    ScmStockMovement::TYPE_RECEIVED,
                    $qtyReceiving,
                    $performer,
                    $po,
                    "PO #{$po->po_number}"
                );

                if ($newReceived < $poItem->quantity_ordered) {
                    $allFullyReceived = false;
                }
            }

            // Check all items, not just the ones being received now
            if ($allFullyReceived) {
                $allFullyReceived = $po->items()->get()->every(fn ($item) =>
                    $item->quantity_received >= $item->quantity_ordered
                );
            }

            $po->update([
                'status' => $allFullyReceived
                    ? ScmPurchaseOrder::STATUS_RECEIVED
                    : ScmPurchaseOrder::STATUS_PARTIALLY_RECEIVED,
                'received_date' => $allFullyReceived ? now() : $po->received_date,
            ]);
        });
    }

    public function adjustStock(Product $product, int $quantity, User $performer, string $reason): ScmStockMovement
    {
        return $this->recordMovement($product, ScmStockMovement::TYPE_ADJUSTED, $quantity, $performer, null, $reason);
    }
}
