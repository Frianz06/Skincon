<?php

namespace App\Observers;

use App\Models\Appointment;
use App\Services\CrmCustomerService;
use Illuminate\Support\Facades\Log;

class CrmAppointmentObserver
{
    public function __construct(
        private readonly CrmCustomerService $customerService
    ) {}

    public function created(Appointment $appointment): void
    {
        try {
            $appointment->loadMissing('patient');
            if (!$appointment->patient) return;

            $customer = $this->customerService->findOrCreateForUser(
                $appointment->patient,
                $appointment->tenant_id
            );
            $this->customerService->incrementAppointmentCount($customer);
            $this->customerService->logAutoInteraction(
                $customer,
                'appointment',
                $appointment,
                "Appointment {$appointment->appointment_number} booked"
            );
        } catch (\Throwable $e) {
            Log::error('CrmAppointmentObserver::created failed', [
                'appointment_id' => $appointment->id,
                'error' => $e->getMessage(),
            ]);
        }
    }
}
