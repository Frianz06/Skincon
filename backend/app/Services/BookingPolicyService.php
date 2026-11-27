<?php

namespace App\Services;

use App\Models\Clinic;
use Carbon\Carbon;

/**
 * Single source of truth for clinic booking window policies.
 *
 * Both the slot list and the booking endpoints must answer "is this
 * bookable?" identically — when they disagreed, patients were offered
 * slots that store() then rejected with a 422.
 */
class BookingPolicyService
{
    public function minAdvanceHours(?Clinic $clinic): int
    {
        return $this->resolve($clinic, 'min_advance_booking_hours');
    }

    public function isBookable(?Clinic $clinic, Carbon $slotAt): bool
    {
        return !$slotAt->lt($this->earliestBookableAt($clinic));
    }

    public function earliestBookableAt(?Clinic $clinic): Carbon
    {
        return Carbon::now()->addHours($this->minAdvanceHours($clinic));
    }

    public function cancellationWindowHours(?Clinic $clinic): int
    {
        return $this->resolve($clinic, 'cancellation_window_hours');
    }

    /**
     * A record with no clinic (e.g. a direct-to-dermatologist consultation)
     * still falls back to the platform defaults rather than going unpoliced.
     */
    private function resolve(?Clinic $clinic, string $key): int
    {
        if ($clinic) {
            return (int) $clinic->bookingPolicy($key);
        }

        return (int) (Clinic::defaultBookingPolicies()[$key] ?? 0);
    }

    public function isCancellable(?Clinic $clinic, Carbon $appointmentAt): bool
    {
        $window = $this->cancellationWindowHours($clinic);

        if ($window <= 0) {
            return true;
        }

        return !$appointmentAt->lt(Carbon::now()->addHours($window));
    }
}
