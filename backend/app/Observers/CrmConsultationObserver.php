<?php

namespace App\Observers;

use App\Models\Consultation;
use App\Services\CrmCustomerService;
use Illuminate\Support\Facades\Log;

class CrmConsultationObserver
{
    public function __construct(
        private readonly CrmCustomerService $customerService
    ) {}

    public function created(Consultation $consultation): void
    {
        try {
            $consultation->loadMissing('patient');
            if (!$consultation->patient) return;

            $customer = $this->customerService->findOrCreateForUser(
                $consultation->patient,
                $consultation->tenant_id
            );
            $this->customerService->incrementConsultationCount($customer);
            $this->customerService->logAutoInteraction(
                $customer,
                'consultation',
                $consultation,
                "Consultation {$consultation->consultation_number} created"
            );
        } catch (\Throwable $e) {
            Log::error('CrmConsultationObserver::created failed', [
                'consultation_id' => $consultation->id,
                'error' => $e->getMessage(),
            ]);
        }
    }
}
