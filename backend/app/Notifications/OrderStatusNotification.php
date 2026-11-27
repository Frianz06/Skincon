<?php

namespace App\Notifications;

use App\Models\Order;
use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Notifications\Messages\MailMessage;
use Illuminate\Notifications\Notification;

class OrderStatusNotification extends Notification implements ShouldQueue
{
    use Queueable;

    protected Order $order;
    protected string $status;
    protected ?string $message;

    /**
     * Create a new notification instance.
     */
    public function __construct(Order $order, string $status, ?string $message = null)
    {
        $this->order = $order;
        $this->status = $status;
        $this->message = $message;
    }

    /**
     * Get the notification's delivery channels.
     */
    public function via(object $notifiable): array
    {
        return ['mail', 'database'];
    }

    /**
     * Get the mail representation of the notification.
     */
    public function toMail(object $notifiable): MailMessage
    {
        $statusMessages = $this->getStatusMessages();

        return (new MailMessage)
            ->subject("Order {$this->order->order_number} - {$statusMessages['subject']}")
            ->greeting("Hello {$notifiable->name}!")
            ->line($statusMessages['line1'])
            ->line("**Order Number:** {$this->order->order_number}")
            ->line("**Total Amount:** ₱" . number_format($this->order->total_amount, 2))
            ->when($statusMessages['line2'], function ($message) use ($statusMessages) {
                return $message->line($statusMessages['line2']);
            })
            ->when($this->order->tracking_number && $this->status === 'shipped', function ($message) {
                return $message->line("**Tracking Number:** {$this->order->tracking_number}");
            })
            ->when($this->message, function ($message) {
                return $message->line("**Note:** {$this->message}");
            })
            ->line('Thank you for shopping with us!');
    }

    /**
     * Get the array representation of the notification.
     */
    public function toArray(object $notifiable): array
    {
        $statusMessages = $this->getStatusMessages();

        return [
            'type' => 'order_status',
            'order_id' => $this->order->id,
            'order_number' => $this->order->order_number,
            'status' => $this->status,
            'title' => $statusMessages['subject'],
            'message' => $statusMessages['line1'],
            'tracking_number' => $this->order->tracking_number,
            'total_amount' => $this->order->total_amount,
        ];
    }

    /**
     * Get status-specific messages
     */
    protected function getStatusMessages(): array
    {
        $orderNumber = $this->order->order_number;

        return match ($this->status) {
            'confirmed' => [
                'subject' => 'Order Confirmed',
                'line1' => "Great news! Your order #{$orderNumber} has been confirmed and is being prepared.",
                'line2' => 'We will notify you when your order is ready for shipping or pickup.',
            ],
            'processing' => [
                'subject' => 'Order Being Processed',
                'line1' => "Your order #{$orderNumber} is now being processed.",
                'line2' => 'Our team is preparing your items for shipment.',
            ],
            'shipped' => [
                'subject' => 'Order Shipped',
                'line1' => "Your order #{$orderNumber} has been shipped!",
                'line2' => 'You can track your package using the tracking number provided.',
            ],
            'delivered' => [
                'subject' => 'Order Delivered',
                'line1' => "Your order #{$orderNumber} has been delivered.",
                'line2' => 'We hope you enjoy your purchase!',
            ],
            'completed' => [
                'subject' => 'Order Completed',
                'line1' => "Your order #{$orderNumber} has been completed.",
                'line2' => 'Thank you for your purchase! We hope to see you again soon.',
            ],
            'cancelled' => [
                'subject' => 'Order Cancelled',
                'line1' => "Your order #{$orderNumber} has been cancelled.",
                'line2' => $this->message ? "Reason: {$this->message}" : 'If you did not request this, please contact support.',
            ],
            'rejected' => [
                'subject' => 'Order Rejected',
                'line1' => "Unfortunately, your order #{$orderNumber} could not be fulfilled.",
                'line2' => $this->message ? "Reason: {$this->message}" : 'Please contact us for more information.',
            ],
            default => [
                'subject' => 'Order Update',
                'line1' => "Your order #{$orderNumber} status has been updated to: " . ucfirst($this->status),
                'line2' => null,
            ],
        };
    }
}
