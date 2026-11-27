<?php

namespace Database\Seeders;

use App\Models\Clinic;
use App\Models\DermatologistProfile;
use App\Models\User;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;

class DermatologistProfileSeeder extends Seeder
{
    use SkipsWhenDemoDataDisabled;

    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        if ($this->demoDataDisabled()) {
            return;
        }

        // Sample dermatologist profiles with realistic data
        $dermatologists = [
            [
                'user' => [
                    'name' => 'Dr. Maria Santos',
                    'email' => 'maria.santos@dermaapp.com',
                    'password' => Hash::make('password123'),
                    'user_type' => 'dermatologist',
                    'is_approved' => true,
                    'approval_status' => 'approved',
                    'email_verified_at' => now(),
                ],
                'profile' => [
                    'specialties' => ['Acne', 'Anti-aging', 'Cosmetic Dermatology'],
                    'years_of_experience' => 8,
                    'consultation_fee' => 1200.00,
                    'bio' => 'Board-certified dermatologist specializing in acne treatment and anti-aging procedures. Passionate about helping patients achieve healthy, glowing skin.',
                    'education' => [
                        ['degree' => 'Doctor of Medicine', 'school' => 'University of the Philippines Manila', 'year' => 2014],
                        ['degree' => 'Dermatology Residency', 'school' => 'Philippine General Hospital', 'year' => 2018],
                    ],
                    'certifications' => [
                        ['name' => 'Philippine Board of Dermatology', 'year' => 2018],
                        ['name' => 'Aesthetic Medicine Certification', 'year' => 2020],
                    ],
                    'average_rating' => 4.8,
                    'total_reviews' => 120,
                ],
                'clinic' => [
                    'name' => 'Santos Derma Clinic',
                    'address' => '123 Tomas Morato Avenue',
                    'city' => 'Quezon City',
                    'province' => 'Metro Manila',
                ],
            ],
            [
                'user' => [
                    'name' => 'Dr. Juan Dela Cruz',
                    'email' => 'juan.delacruz@dermaapp.com',
                    'password' => Hash::make('password123'),
                    'user_type' => 'dermatologist',
                    'is_approved' => true,
                    'approval_status' => 'approved',
                    'email_verified_at' => now(),
                ],
                'profile' => [
                    'specialties' => ['Eczema', 'Psoriasis', 'Hair Disorders'],
                    'years_of_experience' => 12,
                    'consultation_fee' => 1500.00,
                    'bio' => 'Expert in treating chronic skin conditions and hair disorders. Over 10 years of clinical experience helping patients manage eczema and psoriasis.',
                    'education' => [
                        ['degree' => 'Doctor of Medicine', 'school' => 'University of Santo Tomas', 'year' => 2010],
                        ['degree' => 'Dermatology Residency', 'school' => 'St. Lukes Medical Center', 'year' => 2014],
                    ],
                    'certifications' => [
                        ['name' => 'Philippine Board of Dermatology', 'year' => 2014],
                        ['name' => 'International Society of Hair Restoration Surgery', 'year' => 2016],
                    ],
                    'average_rating' => 4.9,
                    'total_reviews' => 95,
                ],
                'clinic' => [
                    'name' => 'Dela Cruz Skin & Hair Clinic',
                    'address' => '456 Jupiter Street, Makati',
                    'city' => 'Makati',
                    'province' => 'Metro Manila',
                ],
            ],
            [
                'user' => [
                    'name' => 'Dr. Lisa Reyes',
                    'email' => 'lisa.reyes@dermaapp.com',
                    'password' => Hash::make('password123'),
                    'user_type' => 'dermatologist',
                    'is_approved' => true,
                    'approval_status' => 'approved',
                    'email_verified_at' => now(),
                ],
                'profile' => [
                    'specialties' => ['Pediatric Dermatology', 'Eczema', 'Skin Cancer'],
                    'years_of_experience' => 6,
                    'consultation_fee' => 1000.00,
                    'bio' => 'Pediatric dermatologist with a gentle approach to treating children and adolescents. Specialized in managing sensitive skin conditions.',
                    'education' => [
                        ['degree' => 'Doctor of Medicine', 'school' => 'Ateneo School of Medicine', 'year' => 2016],
                        ['degree' => 'Dermatology Residency', 'school' => 'Manila Doctors Hospital', 'year' => 2020],
                    ],
                    'certifications' => [
                        ['name' => 'Philippine Board of Dermatology', 'year' => 2020],
                        ['name' => 'Pediatric Dermatology Certification', 'year' => 2021],
                    ],
                    'average_rating' => 4.7,
                    'total_reviews' => 78,
                ],
                'clinic' => [
                    'name' => 'Kids & Teens Derma Clinic',
                    'address' => '789 Ortigas Avenue',
                    'city' => 'Pasig',
                    'province' => 'Metro Manila',
                ],
            ],
            [
                'user' => [
                    'name' => 'Dr. Carlos Mendoza',
                    'email' => 'carlos.mendoza@dermaapp.com',
                    'password' => Hash::make('password123'),
                    'user_type' => 'dermatologist',
                    'is_approved' => true,
                    'approval_status' => 'approved',
                    'email_verified_at' => now(),
                ],
                'profile' => [
                    'specialties' => ['Melanoma', 'Skin Cancer', 'Dermatologic Surgery'],
                    'years_of_experience' => 15,
                    'consultation_fee' => 2000.00,
                    'bio' => 'Renowned dermatologic surgeon specializing in skin cancer detection and treatment. Fellow of the American Academy of Dermatology.',
                    'education' => [
                        ['degree' => 'Doctor of Medicine', 'school' => 'University of the Philippines Manila', 'year' => 2007],
                        ['degree' => 'Dermatology Residency', 'school' => 'Philippine General Hospital', 'year' => 2011],
                        ['degree' => 'Fellowship in Dermatologic Surgery', 'school' => 'Memorial Sloan Kettering Cancer Center, USA', 'year' => 2013],
                    ],
                    'certifications' => [
                        ['name' => 'Philippine Board of Dermatology', 'year' => 2011],
                        ['name' => 'American Academy of Dermatology Fellow', 'year' => 2014],
                    ],
                    'average_rating' => 5.0,
                    'total_reviews' => 150,
                ],
                'clinic' => [
                    'name' => 'Mendoza Dermatologic Surgery Center',
                    'address' => '321 Ayala Avenue',
                    'city' => 'Makati',
                    'province' => 'Metro Manila',
                ],
            ],
            [
                'user' => [
                    'name' => 'Dr. Anna Garcia',
                    'email' => 'anna.garcia@dermaapp.com',
                    'password' => Hash::make('password123'),
                    'user_type' => 'dermatologist',
                    'is_approved' => true,
                    'approval_status' => 'approved',
                    'email_verified_at' => now(),
                ],
                'profile' => [
                    'specialties' => ['Rosacea', 'Vitiligo', 'Anti-aging'],
                    'years_of_experience' => 7,
                    'consultation_fee' => 1100.00,
                    'bio' => 'Experienced in treating complex pigmentation disorders and rosacea. Advocate for holistic skin health and personalized treatment plans.',
                    'education' => [
                        ['degree' => 'Doctor of Medicine', 'school' => 'Far Eastern University', 'year' => 2015],
                        ['degree' => 'Dermatology Residency', 'school' => 'Asian Hospital', 'year' => 2019],
                    ],
                    'certifications' => [
                        ['name' => 'Philippine Board of Dermatology', 'year' => 2019],
                        ['name' => 'Laser and Light Therapy Certification', 'year' => 2020],
                    ],
                    'average_rating' => 4.6,
                    'total_reviews' => 62,
                ],
                'clinic' => [
                    'name' => 'Garcia Skin Health Center',
                    'address' => '555 Shaw Boulevard',
                    'city' => 'Mandaluyong',
                    'province' => 'Metro Manila',
                ],
            ],
        ];

        foreach ($dermatologists as $data) {
            // Skip if user already exists
            if (User::where('email', $data['user']['email'])->exists()) {
                continue;
            }

            // Create user
            $user = User::create($data['user']);

            // Assign dermatologist role
            $user->assignRole('dermatologist');

            // Create dermatologist profile
            $profile = DermatologistProfile::create(array_merge(
                ['user_id' => $user->id],
                $data['profile']
            ));

            // Create clinic
            $clinic = Clinic::create(array_merge(
                $data['clinic'],
                [
                    'phone_number' => '+639171234567',
                    'email' => $user->email,
                    'description' => 'Professional dermatology clinic providing quality skin care services.',
                    'is_active' => true,
                ]
            ));

            // Attach user to clinic as owner
            $clinic->users()->attach($user->id, ['role_in_clinic' => 'owner']);
        }
    }
}
