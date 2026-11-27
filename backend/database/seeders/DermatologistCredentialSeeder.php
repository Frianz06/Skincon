<?php

namespace Database\Seeders;

use App\Models\CredentialSubmission;
use App\Models\User;
use Illuminate\Database\Seeder;

/**
 * Gives every approved demo dermatologist an approved credential submission
 * carrying a PRC license number.
 *
 * Without this the demo data is internally inconsistent: dermatologists are
 * flagged approved, yet nothing records what was approved — so printed
 * prescriptions have no license number to show.
 */
class DermatologistCredentialSeeder extends Seeder
{
    use SkipsWhenDemoDataDisabled;

    public function run(): void
    {
        if ($this->demoDataDisabled()) {
            return;
        }

        $reviewer = User::where('email', 'admin@dermaapp.com')->first();

        $prescribers = User::withoutGlobalScope('tenant')
            ->where(function ($query) {
                $query->where('user_type', 'dermatologist')
                    ->orWhere('is_also_dermatologist', true);
            })
            ->get()
            ->filter(fn (User $user) => $user->isVerifiedMedicalStaff());

        $created = 0;

        foreach ($prescribers as $index => $prescriber) {
            $existing = CredentialSubmission::where('user_id', $prescriber->id)
                ->where('credential_type', 'dermatologist')
                ->first();

            // Already carries a verified license — leave real submissions alone.
            if ($existing && $existing->status === 'approved' && $existing->prc_license_number) {
                continue;
            }

            // PRC numbers are 7 digits; keep them distinct and obviously seeded.
            $licenseNumber = (string) (1000000 + (($index + 1) * 137) % 900000);

            $attributes = [
                'credential_type' => 'dermatologist',
                'prc_license_number' => $licenseNumber,
                'medical_license_number' => 'MD-' . $licenseNumber,
                'years_of_experience' => 5 + ($index % 15),
                'status' => 'approved',
                'submitted_at' => now()->subMonths(6),
                'reviewed_at' => now()->subMonths(6)->addDays(3),
                'reviewed_by' => $reviewer?->id,
                'admin_notes' => 'Seeded demo credential — verified for demonstration purposes.',
            ];

            if ($existing) {
                $existing->update($attributes);
            } else {
                CredentialSubmission::create($attributes + ['user_id' => $prescriber->id]);
            }

            $created++;
        }

        $this->command->info("  ✓ PRC credentials recorded for {$created} dermatologist(s)");
    }
}
