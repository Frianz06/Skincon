<?php

namespace App\Events;

use Illuminate\Foundation\Events\Dispatchable;
use Illuminate\Queue\SerializesModels;

class PaymentCompleted
{
    use Dispatchable, SerializesModels;

    /**
     * @param int $tenantId       The tenant that received the payment
     * @param string $sourceType  order|consultation|appointment
     * @param int $sourceId       ID of the payable record
     * @param float $amount       Total payment amount
     */
    public function __construct(
        public readonly int $tenantId,
        public readonly string $sourceType,
        public readonly int $sourceId,
        public readonly float $amount,
    ) {}
}
