<?php

namespace Tests\Feature;

use App\Models\Clinic;
use App\Models\Consultation;
use App\Models\DermatologistProfile;
use App\Models\DermatologistSchedule;
use App\Models\Tenant;
use App\Models\User;
use Carbon\Carbon;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Artisan;
use Tests\TestCase;

class ConsultationDoubleBookingTest extends TestCase
{
    use RefreshDatabase;

    protected Tenant $tenant;
    protected Clinic $clinic;
    protected User $dermatologist;
    protected User $patient;
    protected User $otherPatient;

    /** The contested slot: a Monday, comfortably outside the advance window. */
    private const SLOT = '2026-09-21 10:00:00';

    protected function setUp(): void
    {
        parent::setUp();

        Artisan::call('db:seed', ['--class' => 'RolePermissionSeeder']);
        Carbon::setTestNow('2026-09-13 09:00:00');

        $this->tenant = Tenant::factory()->create();
        $this->clinic = Clinic::factory()->create(['tenant_id' => $this->tenant->id]);

        $this->dermatologist = User::factory()->create([
            'tenant_id' => $this->tenant->id,
            'user_type' => 'dermatologist',
        ]);
        $this->dermatologist->assignRole('dermatologist');

        $this->patient = User::factory()->create([
            'tenant_id' => $this->tenant->id,
            'user_type' => 'patient',
        ]);
        $this->patient->assignRole('patient');

        $this->otherPatient = User::factory()->create([
            'tenant_id' => $this->tenant->id,
            'user_type' => 'patient',
        ]);
        $this->otherPatient->assignRole('patient');
    }

    protected function tearDown(): void
    {
        Carbon::setTestNow();
        parent::tearDown();
    }

    private function existingBooking(array $overrides = []): Consultation
    {
        return Consultation::create(array_merge([
            'tenant_id' => $this->tenant->id,
            'patient_id' => $this->patient->id,
            'dermatologist_id' => $this->dermatologist->id,
            'clinic_id' => $this->clinic->id,
            'type' => 'online_chat',
            'status' => 'assigned',
            'chief_complaint' => 'Existing booking.',
            'scheduled_at' => self::SLOT,
        ], $overrides));
    }

    private function book(string $scheduledAt, ?User $dermatologist = null)
    {
        return $this->actingAs($this->otherPatient)->postJson('/api/consultations', [
            'dermatologist_id' => ($dermatologist ?? $this->dermatologist)->id,
            'clinic_id' => $this->clinic->id,
            'chief_complaint' => 'Second patient wants the same slot.',
            'scheduled_at' => $scheduledAt,
        ]);
    }

    public function test_two_patients_cannot_book_the_same_dermatologist_slot(): void
    {
        $this->existingBooking();

        $this->book(self::SLOT)->assertStatus(422);

        $this->assertSame(1, Consultation::withoutGlobalScopes()->count());
    }

    public function test_a_different_time_on_the_same_day_is_still_bookable(): void
    {
        $this->existingBooking();

        $this->book('2026-09-21 11:00:00')->assertStatus(201);
    }

    public function test_a_cancelled_booking_releases_its_slot(): void
    {
        $this->existingBooking(['status' => 'cancelled']);

        $this->book(self::SLOT)->assertStatus(201);
    }

    public function test_another_dermatologist_is_unaffected_by_the_taken_slot(): void
    {
        $this->existingBooking();

        $other = User::factory()->create([
            'tenant_id' => $this->tenant->id,
            'user_type' => 'dermatologist',
        ]);
        $other->assignRole('dermatologist');

        $this->book(self::SLOT, $other)->assertStatus(201);
    }

    public function test_booking_by_dermatologist_profile_id_still_resolves_and_is_blocked(): void
    {
        // The web frontend sends DermatologistProfile.id, not the user id.
        $profile = DermatologistProfile::create([
            'user_id' => $this->dermatologist->id,
            'consultation_fee' => 800,
            'is_accepting_patients' => true,
        ]);

        $this->existingBooking();

        $response = $this->actingAs($this->otherPatient)->postJson('/api/consultations', [
            'dermatologist_id' => $profile->id,
            'clinic_id' => $this->clinic->id,
            'chief_complaint' => 'Booking through the profile id path.',
            'scheduled_at' => self::SLOT,
        ]);

        $response->assertStatus(422);
    }

    public function test_a_slot_held_in_another_tenant_still_blocks_the_booking(): void
    {
        $otherTenant = Tenant::factory()->create();

        $this->existingBooking([
            'tenant_id' => $otherTenant->id,
            'clinic_id' => null,
        ]);

        $this->book(self::SLOT)->assertStatus(422);
    }

    public function test_reschedule_cannot_land_on_a_slot_held_in_another_tenant(): void
    {
        DermatologistSchedule::create([
            'dermatologist_id' => $this->dermatologist->id,
            'day_of_week' => 1, // Monday, matching SLOT
            'start_time' => '09:00:00',
            'end_time' => '17:00:00',
            'is_active' => true,
        ]);

        // The dermatologist is already booked at SLOT by a patient in another tenant.
        $otherTenant = Tenant::factory()->create();
        $this->existingBooking([
            'tenant_id' => $otherTenant->id,
            'clinic_id' => null,
        ]);

        // A consultation of their own, elsewhere on the calendar, to move.
        $mine = $this->existingBooking([
            'patient_id' => $this->otherPatient->id,
            'scheduled_at' => '2026-09-28 15:00:00',
        ]);

        $response = $this->actingAs($this->dermatologist)
            ->postJson("/api/consultations/{$mine->id}/reschedule", [
                'scheduled_at' => self::SLOT,
            ]);

        $response->assertStatus(422);
    }
}
