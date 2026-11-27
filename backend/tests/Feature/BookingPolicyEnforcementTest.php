<?php

namespace Tests\Feature;

use App\Models\Appointment;
use App\Models\Consultation;
use App\Models\DermatologistSchedule;
use App\Models\Clinic;
use App\Models\Service;
use App\Models\ServiceSchedule;
use App\Models\Tenant;
use App\Models\User;
use Carbon\Carbon;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Artisan;
use Tests\TestCase;

class BookingPolicyEnforcementTest extends TestCase
{
    use RefreshDatabase;

    protected Tenant $tenant;
    protected Clinic $clinic;
    protected Service $service;
    protected User $patient;

    protected function setUp(): void
    {
        parent::setUp();

        Artisan::call('db:seed', ['--class' => 'RolePermissionSeeder']);

        // Sunday 2026-09-13, 09:00. Clinic opens 09:00-12:00 with 60-min slots,
        // so the raw slot list is 09:00, 10:00, 11:00.
        Carbon::setTestNow('2026-09-13 09:00:00');

        $this->tenant = Tenant::factory()->create();
        $this->clinic = Clinic::factory()->create(['tenant_id' => $this->tenant->id]);

        $this->service = Service::factory()->forClinic($this->clinic)->create([
            'duration_minutes' => 60,
        ]);

        ServiceSchedule::create([
            'service_id' => $this->service->id,
            'day_of_week' => 0, // Sunday
            'start_time' => '09:00',
            'end_time' => '12:00',
            'slot_duration_minutes' => 60,
            'max_appointments_per_slot' => 1,
            'is_active' => true,
        ]);

        $this->patient = User::factory()->create([
            'tenant_id' => $this->tenant->id,
            'user_type' => 'patient',
        ]);
        $this->patient->assignRole('patient');
    }

    protected function tearDown(): void
    {
        Carbon::setTestNow();
        parent::tearDown();
    }

    private function slotTimes(string $date): array
    {
        $response = $this->actingAs($this->patient)
            ->getJson("/api/services/{$this->service->id}/available-slots?date={$date}");

        $response->assertStatus(200);

        return array_column($response->json('data.slots') ?? [], 'start_time');
    }

    public function test_slot_list_hides_slots_inside_the_advance_window(): void
    {
        // now = 09:00, policy = 2h, so 09:00 and 10:00 are unreachable; 11:00 stands.
        $this->assertSame(['11:00'], $this->slotTimes('2026-09-13'));
    }

    public function test_slot_list_hides_slots_that_are_already_at_capacity(): void
    {
        Appointment::create([
            'appointment_number' => 'APT-TEST-0001',
            'patient_id' => $this->patient->id,
            'service_id' => $this->service->id,
            'clinic_id' => $this->clinic->id,
            'tenant_id' => $this->tenant->id,
            'appointment_date' => '2026-09-14',
            'appointment_time' => '10:00',
            'duration_minutes' => 60,
            'service_price' => 800,
            'total_amount' => 800,
            'status' => Appointment::STATUS_PENDING,
            'payment_status' => Appointment::PAYMENT_UNPAID,
        ]);

        // Monday has no schedule in setUp, so add one mirroring Sunday.
        ServiceSchedule::create([
            'service_id' => $this->service->id,
            'day_of_week' => 1,
            'start_time' => '09:00',
            'end_time' => '12:00',
            'slot_duration_minutes' => 60,
            'max_appointments_per_slot' => 1,
            'is_active' => true,
        ]);

        // Tomorrow clears the advance window entirely, so only capacity filters.
        $this->assertSame(['09:00', '11:00'], $this->slotTimes('2026-09-14'));
    }

    public function test_cancelled_appointments_do_not_consume_capacity(): void
    {
        Appointment::create([
            'appointment_number' => 'APT-TEST-0002',
            'patient_id' => $this->patient->id,
            'service_id' => $this->service->id,
            'clinic_id' => $this->clinic->id,
            'tenant_id' => $this->tenant->id,
            'appointment_date' => '2026-09-14',
            'appointment_time' => '10:00',
            'duration_minutes' => 60,
            'service_price' => 800,
            'total_amount' => 800,
            'status' => Appointment::STATUS_CANCELLED,
            'payment_status' => Appointment::PAYMENT_UNPAID,
        ]);

        ServiceSchedule::create([
            'service_id' => $this->service->id,
            'day_of_week' => 1,
            'start_time' => '09:00',
            'end_time' => '12:00',
            'slot_duration_minutes' => 60,
            'max_appointments_per_slot' => 1,
            'is_active' => true,
        ]);

        $this->assertSame(['09:00', '10:00', '11:00'], $this->slotTimes('2026-09-14'));
    }

    public function test_slot_list_explains_itself_when_every_slot_is_filtered_out(): void
    {
        // 11:30 leaves nothing reachable on a 09:00-12:00 day with a 2h window.
        Carbon::setTestNow('2026-09-13 11:30:00');

        $response = $this->actingAs($this->patient)
            ->getJson("/api/services/{$this->service->id}/available-slots?date=2026-09-13");

        $response->assertStatus(200)
            ->assertJsonPath('data.available', false)
            ->assertJsonPath('data.slots', [])
            ->assertJsonPath('data.message', 'No slots remaining for this date.');
    }

    public function test_clinic_that_opts_out_still_gets_its_remaining_slots(): void
    {
        $this->clinic->update(['booking_policies' => ['min_advance_booking_hours' => 0]]);

        $this->assertSame(['09:00', '10:00', '11:00'], $this->slotTimes('2026-09-13'));
    }

    private function assignedConsultation(User $dermatologist): Consultation
    {
        return Consultation::create([
            'tenant_id' => $this->tenant->id,
            'patient_id' => $this->patient->id,
            'dermatologist_id' => $dermatologist->id,
            'clinic_id' => $this->clinic->id,
            'type' => 'online_chat',
            'status' => 'assigned',
            'chief_complaint' => 'Persistent rash on forearm.',
            'scheduled_at' => '2026-09-20 10:00:00',
        ]);
    }

    private function dermatologistWithSundaySchedule(): User
    {
        $dermatologist = User::factory()->create([
            'tenant_id' => $this->tenant->id,
            'user_type' => 'dermatologist',
        ]);
        $dermatologist->assignRole('dermatologist');

        DermatologistSchedule::create([
            'dermatologist_id' => $dermatologist->id,
            'day_of_week' => 0, // Sunday
            'start_time' => '09:00:00',
            'end_time' => '17:00:00',
            'is_active' => true,
        ]);

        return $dermatologist;
    }

    public function test_consultation_cannot_be_rescheduled_inside_the_advance_window(): void
    {
        $dermatologist = $this->dermatologistWithSundaySchedule();
        $consultation = $this->assignedConsultation($dermatologist);

        // now = 09:00, policy = 2h. 10:00 today is inside the window.
        $response = $this->actingAs($dermatologist)
            ->postJson("/api/consultations/{$consultation->id}/reschedule", [
                'scheduled_at' => '2026-09-13 10:00:00',
            ]);

        $response->assertStatus(422)
            ->assertJsonPath('success', false);

        $this->assertSame(
            '2026-09-20 10:00:00',
            $consultation->fresh()->scheduled_at->format('Y-m-d H:i:s')
        );
    }

    public function test_consultation_can_be_rescheduled_outside_the_advance_window(): void
    {
        $dermatologist = $this->dermatologistWithSundaySchedule();
        $consultation = $this->assignedConsultation($dermatologist);

        $response = $this->actingAs($dermatologist)
            ->postJson("/api/consultations/{$consultation->id}/reschedule", [
                'scheduled_at' => '2026-09-13 14:00:00',
            ]);

        $response->assertStatus(200)
            ->assertJsonPath('success', true);
    }

    public function test_consultation_without_a_clinic_still_uses_the_platform_default_window(): void
    {
        $dermatologist = $this->dermatologistWithSundaySchedule();
        $consultation = $this->assignedConsultation($dermatologist);
        $consultation->update(['clinic_id' => null]);

        $response = $this->actingAs($dermatologist)
            ->postJson("/api/consultations/{$consultation->id}/reschedule", [
                'scheduled_at' => '2026-09-13 10:00:00',
            ]);

        $response->assertStatus(422);
    }

    private function pendingAppointment(string $date, string $time): Appointment
    {
        return Appointment::create([
            'appointment_number' => 'APT-TEST-' . uniqid(),
            'patient_id' => $this->patient->id,
            'service_id' => $this->service->id,
            'clinic_id' => $this->clinic->id,
            'tenant_id' => $this->tenant->id,
            'appointment_date' => $date,
            'appointment_time' => $time,
            'duration_minutes' => 60,
            'service_price' => 800,
            'total_amount' => 800,
            'status' => Appointment::STATUS_PENDING,
            'payment_status' => Appointment::PAYMENT_UNPAID,
        ]);
    }

    public function test_appointment_inside_the_cancellation_window_cannot_be_cancelled(): void
    {
        // now = 2026-09-13 09:00, window = 24h. Tomorrow 08:00 is inside it.
        $appointment = $this->pendingAppointment('2026-09-14', '08:00');

        $response = $this->actingAs($this->patient)
            ->postJson("/api/appointments/{$appointment->id}/cancel", [
                'cancellation_reason' => 'Change of plans.',
            ]);

        $response->assertStatus(422);
        $this->assertSame(Appointment::STATUS_PENDING, $appointment->fresh()->status);
    }

    public function test_appointment_outside_the_cancellation_window_can_be_cancelled(): void
    {
        $appointment = $this->pendingAppointment('2026-09-16', '10:00');

        $response = $this->actingAs($this->patient)
            ->postJson("/api/appointments/{$appointment->id}/cancel", [
                'cancellation_reason' => 'Change of plans.',
            ]);

        $response->assertStatus(200);
        $this->assertSame(Appointment::STATUS_CANCELLED, $appointment->fresh()->status);
    }

    public function test_booking_a_slot_inside_the_advance_window_is_still_rejected(): void
    {
        $response = $this->actingAs($this->patient)
            ->postJson('/api/appointments', [
                'service_id' => $this->service->id,
                'clinic_id' => $this->clinic->id,
                'appointment_date' => '2026-09-13',
                'appointment_time' => '10:00',
            ]);

        $response->assertStatus(422);
        $this->assertDatabaseCount('appointments', 0);
    }

    public function test_consultation_cannot_be_booked_inside_a_widened_advance_window(): void
    {
        // 48h window: tomorrow clears the request's own "after:today" rule but
        // must still be refused by the clinic policy.
        $this->clinic->update(['booking_policies' => ['min_advance_booking_hours' => 48]]);

        $dermatologist = $this->dermatologistWithSundaySchedule();

        $response = $this->actingAs($this->patient)
            ->postJson('/api/consultations', [
                'dermatologist_id' => $dermatologist->id,
                'clinic_id' => $this->clinic->id,
                'chief_complaint' => 'Persistent rash on forearm.',
                'scheduled_at' => '2026-09-14 10:00:00',
            ]);

        $response->assertStatus(422);
        $this->assertDatabaseCount('consultations', 0);
    }

    public function test_available_dates_drops_today_when_no_slot_is_still_reachable(): void
    {
        // 11:30 on a 09:00-12:00 Sunday: nothing left within the 2h window.
        Carbon::setTestNow('2026-09-13 11:30:00');

        $response = $this->actingAs($this->patient)
            ->getJson("/api/services/{$this->service->id}/available-dates");

        $response->assertStatus(200);

        $dates = array_column($response->json('data.available_dates') ?? [], 'date');
        $this->assertNotContains('2026-09-13', $dates);
        $this->assertContains('2026-09-20', $dates, 'Later Sundays should still be offered.');
    }
}
