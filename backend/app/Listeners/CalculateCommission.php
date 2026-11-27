<?php

namespace App\Listeners;

use App\Events\PaymentCompleted;
use App\Services\CommissionService;
use Illuminate\Support\Facades\Log;

class CalculateCommission
{
    public function __construct(
        private readonly CommissionService $commissionService
    ) {}

    public function handle(PaymentCompleted $event): void
    {
        try {
            $commission = $this->commissionService->calculateCommission(
                $event->tenantId,
                $event->sourceType,
                $event->sourceId,
                $event->amount
            );

            if ($commission) {
                Log::info("Commission calculated: {$commission->commission_amount} ({$commission->commission_rate}%) on {$event->sourceType}#{$event->sourceId}");
            }
        } catch (\Throwable $e) {
            Log::error("Commission calculation failed for {$event->sourceType}#{$event->sourceId}: {$e->getMessage()}");
        }
    }
}
