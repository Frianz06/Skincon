<?php

namespace Database\Seeders;

use App\Models\Clinic;
use App\Models\DermatologistProfile;
use App\Models\User;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;

class MultiRoleUserSeeder extends Seeder
{
    use SkipsWhenDemoDataDisabled;

    /**
     * Run the database seeds.
     *
     * Creates a user with multiple roles (branch_manager + dermatologist)
     * This demonstrates the multi-role capability of the system.
     */
    public function run(): void
    {
        if ($this->demoDataDisabled()) {
            return;
        }

        // Create or update multi-role user
        $email = 'clinic.derma@dermaapp.com';
        $existingUser = User::where('email', $email)->first();

        if ($existingUser) {
            $this->command->info("Multi-role user already exists: $email");
            // Ensure they have both roles
            $existingUser->syncRoles(['branch_manager', 'dermatologist']);
            $this->command->info('Roles synchronized: branch_manager, dermatologist');
            return;
        }

        // First, ensure we have a clinic
        $clinic = Clinic::firstOrCreate(
            ['email' => 'multirole.clinic@dermaapp.com'],
            [
                'name' => 'DermaCare Multi-Specialty Clinic',
                'address' => '789 Shaw Boulevard',
                'city' => 'Mandaluyong',
                'province' => 'Metro Manila',
                'postal_code' => '1550',
                'phone_number' => '+63 2 1234 5678',
                'is_active' => true,
                'description' => 'A comprehensive dermatology clinic offering consultations and treatments.',
            ]
        );

        // Create the user with dermatologist user_type (primary profession)
        $user = User::create([
            'name' => 'Dr. Carlos Reyes',
            'email' => $email,
            'password' => Hash::make('Password@123'),
            'user_type' => 'dermatologist',  // Primary role
            'phone_number' => '+639998887777',
            'email_verified_at' => now(),
            'is_approved' => true,
            'approval_status' => 'approved',
        ]);

        // Assign BOTH roles - this is the key for multi-role support
        $user->assignRole('branch_manager');
        $user->assignRole('dermatologist');

        // Create dermatologist profile
        DermatologistProfile::create([
            'user_id' => $user->id,
            'specialties' => ['General Dermatology', 'Cosmetic Dermatology', 'Dermatologic Surgery'],
            'years_of_experience' => 15,
            'consultation_fee' => 1800.00,
            'bio' => 'Experienced dermatologist and clinic owner. Board-certified with expertise in both medical and cosmetic dermatology.',
            'education' => [
                ['degree' => 'Doctor of Medicine', 'school' => 'Ateneo School of Medicine', 'year' => 2008],
                ['degree' => 'Dermatology Fellowship', 'school' => 'Johns Hopkins Hospital', 'year' => 2012],
            ],
            'certifications' => [
                ['name' => 'Philippine Dermatological Society', 'year' => 2012],
                ['name' => 'American Academy of Dermatology', 'year' => 2013],
            ],
            'average_rating' => 4.95,
            'total_reviews' => 200,
        ]);

        // Associate user with clinic as owner
        $clinic->users()->attach($user->id, [
            'role_in_clinic' => 'owner',
            'is_primary' => true,
            'joined_at' => now(),
            'status' => 'active',
        ]);

        $this->command->info('✅ Multi-role user created successfully!');
        $this->command->info("   Email: $email");
        $this->command->info('   Password: Password@123');
        $this->command->info('   Roles: branch_manager, dermatologist');
        $this->command->info("   Clinic: {$clinic->name}");
    }
}
