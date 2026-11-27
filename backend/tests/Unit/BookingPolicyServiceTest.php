<?php

namespace Tests\Unit;

use App\Models\Clinic;
use App\Services\BookingPolicyService;
use Carbon\Carbon;
use Tests\TestCase;

class BookingPolicyServiceTest extends TestCase
{
    private BookingPolicyService $policy;

    protected function setUp(): void
    {
        parent::setUp();
        $this->policy = new BookingPolicyService();
        Carbon::setTestNow('2026-09-13 09:00:00');
    }

    protected function tearDown(): void
    {
        Carbon::setTestNow();
        parent::tearDown();
    }

    public function test_slot_inside_the_advance_window_is_not_bookable(): void
    {
        $clinic = new Clinic(['booking_policies' => null]); // defaults: 2h advance

        $this->assertFalse(
            $this->policy->isBookable($clinic, Carbon::parse('2026-09-13 10:00:00'))
        );
    }

    public function test_slot_outside_the_advance_window_is_bookable(): void
    {
        $clinic = new Clinic(['booking_policies' => null]);

        $this->assertTrue(
            $this->policy->isBookable($clinic, Carbon::parse('2026-09-13 11:30:00'))
        );
    }

    public function test_slot_already_in_the_past_is_not_bookable(): void
    {
        $clinic = new Clinic(['booking_policies' => null]);

        $this->assertFalse(
            $this->policy->isBookable($clinic, Carbon::parse('2026-09-13 08:00:00'))
        );
    }

    public function test_clinic_can_widen_the_advance_window(): void
    {
        $clinic = new Clinic(['booking_policies' => ['min_advance_booking_hours' => 48]]);

        $this->assertFalse(
            $this->policy->isBookable($clinic, Carbon::parse('2026-09-14 09:00:00'))
        );
    }

    public function test_clinic_can_opt_out_of_the_advance_window(): void
    {
        $clinic = new Clinic(['booking_policies' => ['min_advance_booking_hours' => 0]]);

        $this->assertTrue(
            $this->policy->isBookable($clinic, Carbon::parse('2026-09-13 09:30:00'))
        );
    }

    public function test_appointment_inside_the_cancellation_window_cannot_be_cancelled(): void
    {
        $clinic = new Clinic(['booking_policies' => null]); // defaults: 24h

        $this->assertFalse(
            $this->policy->isCancellable($clinic, Carbon::parse('2026-09-14 08:00:00'))
        );
    }

    public function test_appointment_outside_the_cancellation_window_can_be_cancelled(): void
    {
        $clinic = new Clinic(['booking_policies' => null]);

        $this->assertTrue(
            $this->policy->isCancellable($clinic, Carbon::parse('2026-09-15 09:00:00'))
        );
    }
}
