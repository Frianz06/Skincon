<?php

namespace App\Observers;

use App\Models\Order;
use App\Services\CrmCustomerService;
use Illuminate\Support\Facades\Log;

class CrmOrderObserver
{
    public function __construct(
        private readonly CrmCustomerService $customerService
    ) {}

    public function created(Order $order): void
    {
        try {
            $order->loadMissing('user');
            if (!$order->user) return;

            $customer = $this->customerService->findOrCreateForUser($order->user, $order->tenant_id);
            $this->customerService->incrementOrderCount($customer, (float) $order->total_amount);
            $this->customerService->logAutoInteraction(
                $customer,
                'order',
                $order,
                "Order {$order->order_number} placed"
            );
        } catch (\Throwable $e) {
            Log::error('CrmOrderObserver::created failed', [
                'order_id' => $order->id,
                'error' => $e->getMessage(),
            ]);
        }
    }

    public function updated(Order $order): void
    {
        try {
            if ($order->wasChanged('status') && $order->status === 'completed') {
                $order->loadMissing('user');
                if (!$order->user) return;

                $customer = $this->customerService->findOrCreateForUser($order->user, $order->tenant_id);
                $this->customerService->updateLifetimeValue($customer);
            }
        } catch (\Throwable $e) {
            Log::error('CrmOrderObserver::updated failed', [
                'order_id' => $order->id,
                'error' => $e->getMessage(),
            ]);
        }
    }
}
