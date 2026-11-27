<?php

namespace App\Notifications;

use App\Models\Product;
use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Notifications\Notification;

class LowStockNotification extends Notification implements ShouldQueue
{
    use Queueable;

    public function __construct(
        protected Product $product
    ) {}

    /**
     * Get the notification's delivery channels.
     */
    public function via(object $notifiable): array
    {
        return ['database'];
    }

    /**
     * Get the array representation of the notification.
     */
    public function toArray(object $notifiable): array
    {
        $isOut = $this->product->stock_quantity <= 0;

        return [
            'type' => 'low_stock',
            'product_id' => $this->product->id,
            'product_name' => $this->product->name,
            'sku' => $this->product->sku,
            'stock_quantity' => $this->product->stock_quantity,
            'low_stock_threshold' => $this->product->low_stock_threshold,
            'title' => $isOut ? 'Out of Stock' : 'Low Stock Alert',
            'message' => $isOut
                ? "{$this->product->name} is out of stock."
                : "{$this->product->name} is running low ({$this->product->stock_quantity} left, threshold {$this->product->low_stock_threshold}).",
        ];
    }
}
