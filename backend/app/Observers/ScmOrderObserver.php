<?php

namespace App\Observers;

use App\Models\Order;
use App\Models\ScmStockMovement;
use App\Services\StockManagementService;
use Illuminate\Support\Facades\Log;

class ScmOrderObserver
{
    public function __construct(
        private readonly StockManagementService $stockService
    ) {}

    public function created(Order $order): void
    {
        try {
            // Check if stock movements already exist for this order (avoid double-counting)
            $exists = ScmStockMovement::where('reference_type', Order::class)
                ->where('reference_id', $order->id)
                ->where('movement_type', ScmStockMovement::TYPE_SOLD)
                ->exists();

            if ($exists) return;

            $order->loadMissing(['items.product', 'user']);

            foreach ($order->items as $item) {
                if (!$item->product) continue;

                $this->stockService->recordMovement(
                    $item->product,
                    ScmStockMovement::TYPE_SOLD,
                    -$item->quantity,
                    $order->user,
                    $order,
                    "Order {$order->order_number}"
                );
            }
        } catch (\Throwable $e) {
            Log::error('ScmOrderObserver::created failed', [
                'order_id' => $order->id,
                'error' => $e->getMessage(),
            ]);
        }
    }

    public function updated(Order $order): void
    {
        try {
            if ($order->wasChanged('status') && $order->status === 'cancelled') {
                // Check if return movements already exist
                $exists = ScmStockMovement::where('reference_type', Order::class)
                    ->where('reference_id', $order->id)
                    ->where('movement_type', ScmStockMovement::TYPE_RETURNED)
                    ->exists();

                if ($exists) return;

                $order->loadMissing(['items.product', 'user']);

                foreach ($order->items as $item) {
                    if (!$item->product) continue;

                    $this->stockService->recordMovement(
                        $item->product,
                        ScmStockMovement::TYPE_RETURNED,
                        $item->quantity,
                        $order->user,
                        $order,
                        "Order {$order->order_number} cancelled"
                    );
                }
            }
        } catch (\Throwable $e) {
            Log::error('ScmOrderObserver::updated failed', [
                'order_id' => $order->id,
                'error' => $e->getMessage(),
            ]);
        }
    }
}
