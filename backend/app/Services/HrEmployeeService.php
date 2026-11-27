<?php

namespace App\Services;

use App\Models\HrEmployee;
use App\Models\User;
use Illuminate\Support\Facades\Log;

class HrEmployeeService
{
    /**
     * Auto-create an HR employee record for a user with sensible defaults.
     *
     * Guards: skips patients, super_admins, users without tenant_id.
     * Restores soft-deleted records instead of re-creating.
     */
    public static function createForUser(User $user, array $overrides = []): ?HrEmployee
    {
        try {
            $tenantId = $overrides['tenant_id'] ?? $user->tenant_id;

            // Guard: skip patients, platform_admins, and users without a tenant
            if (in_array($user->user_type, ['patient', 'platform_admin', 'super_admin']) || !$tenantId) {
                return null;
            }

            // Guard: check if user already has an HR record (including soft-deleted)
            $existing = HrEmployee::withTrashed()
                ->where('user_id', $user->id)
                ->first();

            if ($existing) {
                // Restore if soft-deleted, otherwise skip
                if ($existing->trashed()) {
                    $existing->restore();
                }
                return $existing;
            }

            return HrEmployee::create(array_merge([
                'tenant_id' => $tenantId,
                'user_id' => $user->id,
                'employment_type' => 'full_time',
                'employment_status' => 'active',
                'date_hired' => now()->toDateString(),
                'basic_salary' => 0,
                'pay_frequency' => 'semi_monthly',
            ], $overrides));
        } catch (\Throwable $e) {
            Log::error('Failed to auto-create HR employee record', [
                'user_id' => $user->id,
                'error' => $e->getMessage(),
            ]);

            return null;
        }
    }
}
