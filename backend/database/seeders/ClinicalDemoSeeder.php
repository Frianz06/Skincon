<?php

namespace Database\Seeders;

use App\Models\Appointment;
use App\Models\Clinic;
use App\Models\Consultation;
use App\Models\Diagnosis;
use App\Models\Prescription;
use Illuminate\Database\Seeder;

/**
 * Demo data for the clinical recommendations:
 *   - a diagnosis + prescription so the printable prescription has content
 *   - downpayment amounts on existing unpaid appointments so the
 *     "downpayment vs full payment" chooser appears
 *
 * Safe to re-run.
 */
class ClinicalDemoSeeder extends Seeder
{
    use SkipsWhenDemoDataDisabled;

    public function run(): void
    {
        if ($this->demoDataDisabled()) {
            return;
        }

        $this->seedPrescriptions();
        $this->backfillDownpayments();
    }

    private function seedPrescriptions(): void
    {
        $consultations = Consultation::withoutGlobalScopes()
            ->whereNotNull('dermatologist_id')
            ->orderByDesc('id')
            ->take(3)
            ->get();

        $created = 0;

        foreach ($consultations as $consultation) {
            $diagnosis = Diagnosis::withoutGlobalScopes()
                ->firstOrCreate(
                    ['consultation_id' => $consultation->id],
                    [
                        'dermatologist_id' => $consultation->dermatologist_id,
                        'condition_name' => 'Acne Vulgaris (moderate, inflammatory)',
                        'description' => 'Multiple inflammatory papules and pustules across the cheeks and jawline, '
                            . 'with mild post-inflammatory hyperpigmentation. No nodulocystic lesions noted.',
                        'severity' => 'moderate',
                        'recommendations' => 'Begin a gentle cleansing routine twice daily, apply the prescribed topical '
                            . 'treatment at night, and use broad-spectrum sunscreen every morning. Avoid picking lesions.',
                        'follow_up_date' => now()->addWeeks(6)->toDateString(),
                    ]
                );

            if ($diagnosis->prescription) {
                continue;
            }

            $prescription = Prescription::create([
                'diagnosis_id' => $diagnosis->id,
                'notes' => 'Take with food. Complete the full course even if the skin clears early. '
                    . 'Return sooner if severe dryness or irritation develops.',
                'valid_until' => now()->addMonths(3)->toDateString(),
            ]);

            $items = [
                ['medication_name' => 'Doxycycline 100mg', 'dosage' => '100 mg', 'frequency' => 'Once daily', 'duration' => '8 weeks', 'type' => 'oral',    'quantity' => 56, 'instructions' => 'Take after breakfast with a full glass of water. Avoid lying down for 30 minutes.'],
                ['medication_name' => 'Adapalene 0.1% Gel', 'dosage' => 'Pea-sized amount', 'frequency' => 'Every night', 'duration' => '12 weeks', 'type' => 'topical', 'quantity' => 1,  'instructions' => 'Apply to dry skin at bedtime. Expect mild peeling in the first weeks.'],
                ['medication_name' => 'Benzoyl Peroxide 2.5% Wash', 'dosage' => 'As needed', 'frequency' => 'Every morning', 'duration' => '12 weeks', 'type' => 'topical', 'quantity' => 1, 'instructions' => 'Leave on the skin for 60 seconds before rinsing. May bleach fabrics.'],
            ];

            foreach ($items as $index => $item) {
                $prescription->items()->create($item + ['order' => $index + 1]);
            }

            $created++;
            $this->command->info("  ✓ prescription for consultation #{$consultation->consultation_number} (3 medications)");
        }

        $this->command->info("Prescriptions created: {$created}");
    }

    private function backfillDownpayments(): void
    {
        $updated = 0;

        $appointments = Appointment::withoutGlobalScopes()
            ->whereNull('downpayment_amount')
            ->whereIn('payment_status', [Appointment::PAYMENT_UNPAID, Appointment::PAYMENT_PARTIAL])
            ->get();

        foreach ($appointments as $appointment) {
            $clinic = Clinic::withoutGlobalScopes()->find($appointment->clinic_id);
            $pct = $clinic ? (float) $clinic->bookingPolicy('downpayment_percentage') : 30;

            if ($pct <= 0) {
                continue;
            }

            $appointment->update([
                'downpayment_amount' => round(((float) $appointment->total_amount) * $pct / 100, 2),
            ]);
            $updated++;
        }

        $this->command->info("Appointments given a downpayment amount: {$updated}");
    }
}
