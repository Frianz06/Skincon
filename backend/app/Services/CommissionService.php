<?php

namespace App\Services;

use App\Models\PlatformCommission;
use App\Models\PlatformSetting;

class CommissionService
{
    /**
     * Calculate and record commission for a payment.
     *
     * @param int $tenantId
     * @param string $sourceType  order|consultation|appointment
     * @param int $sourceId
     * @param float $grossAmount  The total payment amount
     * @return PlatformCommission|null
     */
    public function calculateCommission(int $tenantId, string $sourceType, int $sourceId, float $grossAmount): ?PlatformCommission
    {
        // Check if commission is enabled
        if (!PlatformSetting::get('commission_enabled', true)) {
            return null;
        }

        // Get the commission rate for this source type
        $rateKey = match ($sourceType) {
            'order' => 'commission_rate_products',
            'consultation' => 'commission_rate_consultations',
            'appointment' => 'commission_rate_services',
            default => null,
        };

        if (!$rateKey) {
            return null;
        }

        $rate = (float) PlatformSetting::get($rateKey, 0);

        if ($rate <= 0) {
            return null;
        }

        $commissionAmount = round($grossAmount * ($rate / 100), 2);
        $netAmount = round($grossAmount - $commissionAmount, 2);

        return PlatformCommission::create([
            'tenant_id' => $tenantId,
            'source_type' => $sourceType,
            'source_id' => $sourceId,
            'gross_amount' => $grossAmount,
            'commission_rate' => $rate,
            'commission_amount' => $commissionAmount,
            'net_amount' => $netAmount,
            'status' => 'pending',
        ]);
    }

    /**
     * Mark a commission as settled.
     */
    public function settleCommission(PlatformCommission $commission): PlatformCommission
    {
        $commission->update([
            'status' => 'settled',
            'settled_at' => now(),
        ]);

        return $commission->fresh();
    }

    /**
     * Mark a commission as refunded.
     */
    public function refundCommission(PlatformCommission $commission): PlatformCommission
    {
        $commission->update([
            'status' => 'refunded',
        ]);

        return $commission->fresh();
    }
}
