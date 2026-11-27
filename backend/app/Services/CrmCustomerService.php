<?php

namespace App\Services;

use App\Models\CrmCustomer;
use App\Models\CrmInteraction;
use App\Models\User;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\DB;

class CrmCustomerService
{
    public function findOrCreateForUser(User $user, int $tenantId): CrmCustomer
    {
        return CrmCustomer::firstOrCreate(
            ['tenant_id' => $tenantId, 'user_id' => $user->id],
            [
                'first_name' => explode(' ', $user->name)[0] ?? $user->name,
                'last_name' => implode(' ', array_slice(explode(' ', $user->name), 1)) ?: null,
                'email' => $user->email,
                'phone' => $user->phone ?? null,
                'source' => 'online',
                'status' => 'active',
                'segment' => 'new',
            ]
        );
    }

    public function updateLifetimeValue(CrmCustomer $customer): void
    {
        $total = DB::table('orders')
            ->where('user_id', $customer->user_id)
            ->where('tenant_id', $customer->tenant_id)
            ->whereIn('status', ['completed', 'delivered'])
            ->sum('total_amount');

        $customer->update(['lifetime_value' => $total]);
    }

    public function incrementOrderCount(CrmCustomer $customer, float $orderTotal): void
    {
        $customer->increment('total_orders');
        $customer->increment('lifetime_value', $orderTotal);
        $customer->update([
            'last_purchase_at' => now(),
            'last_interaction_at' => now(),
        ]);
        $this->autoUpdateSegment($customer->fresh());
    }

    public function incrementConsultationCount(CrmCustomer $customer): void
    {
        $customer->increment('total_consultations');
        $customer->update(['last_interaction_at' => now()]);
    }

    public function incrementAppointmentCount(CrmCustomer $customer): void
    {
        $customer->increment('total_appointments');
        $customer->update(['last_interaction_at' => now()]);
    }

    public function logAutoInteraction(CrmCustomer $customer, string $type, Model $related, string $subject): void
    {
        CrmInteraction::create([
            'tenant_id' => $customer->tenant_id,
            'customer_id' => $customer->id,
            'user_id' => $customer->user_id,
            'type' => $type,
            'subject' => $subject,
            'interaction_date' => now(),
            'related_type' => get_class($related),
            'related_id' => $related->id,
        ]);
    }

    public function importPatientsForTenant(int $tenantId): int
    {
        $imported = 0;

        // Find patients who have orders, consultations, or appointments with this tenant
        $patientIds = collect();

        // From orders
        $orderPatients = DB::table('orders')
            ->where('tenant_id', $tenantId)
            ->distinct()
            ->pluck('user_id');
        $patientIds = $patientIds->merge($orderPatients);

        // From consultations
        $consultPatients = DB::table('consultations')
            ->where('tenant_id', $tenantId)
            ->distinct()
            ->pluck('patient_id');
        $patientIds = $patientIds->merge($consultPatients);

        // From appointments
        if (DB::getSchemaBuilder()->hasTable('appointments')) {
            $apptPatients = DB::table('appointments')
                ->where('tenant_id', $tenantId)
                ->distinct()
                ->pluck('patient_id');
            $patientIds = $patientIds->merge($apptPatients);
        }

        $patientIds = $patientIds->unique()->filter();

        // Batch create CRM customers
        foreach ($patientIds->chunk(500) as $chunk) {
            $users = User::whereIn('id', $chunk)->get();
            foreach ($users as $user) {
                $existing = CrmCustomer::where('tenant_id', $tenantId)
                    ->where('user_id', $user->id)
                    ->exists();

                if (!$existing) {
                    $this->findOrCreateForUser($user, $tenantId);
                    $imported++;
                }
            }
        }

        return $imported;
    }

    protected function autoUpdateSegment(CrmCustomer $customer): void
    {
        $value = (float) $customer->lifetime_value;
        $segment = match (true) {
            $value >= 50000 => 'vip',
            $value >= 20000 => 'loyal',
            $value >= 5000 => 'regular',
            $value > 0 => 'new',
            default => $customer->segment,
        };

        if ($segment !== $customer->segment) {
            $customer->update(['segment' => $segment]);
        }
    }
}
