<?php

namespace Database\Seeders;

use App\Models\Appointment;
use App\Models\Clinic;
use App\Models\Consultation;
use App\Models\DermatologistProfile;
use App\Models\DermatologistSchedule;
use App\Models\Order;
use App\Models\OrderItem;
use App\Models\Patient;
use App\Models\Product;
use App\Models\Service;
use App\Models\Tenant;
use App\Models\User;
use App\Support\CaviteCities;
use Carbon\Carbon;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Str;

class ComprehensiveDataSeeder extends Seeder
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

        // This seeder builds a whole demo dataset (users have unique emails), so it
        // cannot be layered on top of itself. Skip rather than crash on a re-run.
        if (Tenant::where('slug', 'dermacare-group')->exists()) {
            $this->command->warn('  ⊘ ComprehensiveDataSeeder skipped — demo data already present.');
            $this->command->warn('    Run `php artisan migrate:fresh --seed` to rebuild it from scratch.');

            return;
        }

        $this->command->info('Starting Comprehensive Data Seeder with Multi-Tenancy...');

        // Create Tenants with their Clinics
        $tenantsWithClinics = $this->createTenantsWithClinics();
        $this->command->info('✓ Created ' . count($tenantsWithClinics) . ' tenants with clinics');

        // Create Users (all types) for each tenant
        $allUsers = $this->createUsersForTenants($tenantsWithClinics);
        $this->command->info('✓ Created users for all tenants');

        // Create Products for each tenant
        $allProducts = $this->createProductsForTenants($tenantsWithClinics);
        $this->command->info('✓ Created products for all tenants');

        // Create Services for each tenant
        $allServices = $this->createServicesForTenants($tenantsWithClinics);
        $this->command->info('✓ Created services for all tenants');

        // Create Dermatologist Schedules
        $this->createDermatologistSchedules($allUsers);
        $this->command->info('✓ Created dermatologist schedules');

        // Create Consultations for each tenant
        $this->createConsultationsForTenants($tenantsWithClinics, $allUsers);
        $this->command->info('✓ Created consultations for all tenants');

        // Create Appointments for each tenant
        $this->createAppointmentsForTenants($tenantsWithClinics, $allUsers, $allServices);
        $this->command->info('✓ Created appointments for all tenants');

        // Create Orders for each tenant
        $this->createOrdersForTenants($tenantsWithClinics, $allUsers, $allProducts);
        $this->command->info('✓ Created orders for all tenants');

        $this->command->info('Comprehensive Multi-Tenant Data Seeder completed successfully!');
    }

    /**
     * Create tenants with their clinics
     * Returns array of ['tenant' => Tenant, 'clinics' => Clinic[]]
     */
    private function createTenantsWithClinics(): array
    {
        // The platform operates in Cavite only — every seeded clinic uses a real
        // Cavite city with its correct postal code so demo data matches the
        // city/province rules the application enforces on real submissions.
        $tenantsData = [
            [
                'name' => 'DermaCare Group',
                'plan' => 'premium',
                'clinics' => [
                    ['name' => 'DermaCare Dasmariñas', 'email' => 'dasmarinas@dermacare.ph', 'phone_number' => '09171234567', 'landline_number' => '0464161001', 'address' => '123 Aguinaldo Highway, Dasmariñas', 'city' => 'Dasmariñas'],
                    ['name' => 'DermaCare Bacoor', 'email' => 'bacoor@dermacare.ph', 'phone_number' => '09171234568', 'landline_number' => '0464161002', 'address' => '555 Molino Boulevard, Bacoor', 'city' => 'Bacoor'],
                ],
            ],
            [
                'name' => 'SkinHealth Corporation',
                'plan' => 'premium',
                'clinics' => [
                    ['name' => 'SkinHealth Imus', 'email' => 'imus@skinhealth.ph', 'phone_number' => '09181234567', 'landline_number' => '0464711003', 'address' => '456 Nueno Avenue, Imus', 'city' => 'Imus'],
                ],
            ],
            [
                'name' => 'Glow Dermatology Inc',
                'plan' => 'basic',
                'clinics' => [
                    ['name' => 'Glow Dermatology Tagaytay', 'email' => 'tagaytay@glowderma.ph', 'phone_number' => '09191234567', 'landline_number' => '0464131004', 'address' => '789 Tagaytay-Nasugbu Highway, Tagaytay', 'city' => 'Tagaytay'],
                ],
            ],
            [
                'name' => 'Clear Skin Enterprises',
                'plan' => 'basic',
                'clinics' => [
                    ['name' => 'Clear Skin General Trias', 'email' => 'gentri@clearskin.ph', 'phone_number' => '09201234567', 'landline_number' => '0464371005', 'address' => "321 Governor's Drive, General Trias", 'city' => 'General Trias'],
                ],
            ],
            [
                'name' => 'Radiant Skin Medical',
                'plan' => 'enterprise',
                'clinics' => [
                    ['name' => 'Radiant Skin Silang', 'email' => 'silang@radiantskin.ph', 'phone_number' => '09211234567', 'landline_number' => '0464141006', 'address' => '100 J.P. Rizal Street, Silang', 'city' => 'Silang'],
                    ['name' => 'Radiant Skin Trece Martires', 'email' => 'trece@radiantskin.ph', 'phone_number' => '09211234568', 'landline_number' => '0464191007', 'address' => '200 Trece-Indang Road, Trece Martires', 'city' => 'Trece Martires'],
                    ['name' => 'Radiant Skin Kawit', 'email' => 'kawit@radiantskin.ph', 'phone_number' => '09211234569', 'landline_number' => '0464341008', 'address' => '300 Tirona Highway, Kawit', 'city' => 'Kawit'],
                ],
            ],
        ];

        $result = [];

        foreach ($tenantsData as $tenantData) {
            // firstOrCreate keeps the seeder re-runnable on an already-seeded database
            $tenant = Tenant::firstOrCreate(
                ['slug' => Str::slug($tenantData['name'])],
                [
                    'name' => $tenantData['name'],
                    'billing_email' => Str::slug($tenantData['name']) . '@billing.dermaapp.com',
                    'subscription_plan' => $tenantData['plan'],
                    'subscription_expires_at' => now()->addYear(),
                    'settings' => ['timezone' => 'Asia/Manila', 'currency' => 'PHP'],
                    'is_active' => true,
                ]
            );

            $clinics = [];
            foreach ($tenantData['clinics'] as $clinicData) {
                $clinics[] = Clinic::withoutGlobalScopes()->firstOrCreate(
                    ['slug' => Str::slug($clinicData['name'])],
                    [
                        'tenant_id' => $tenant->id,
                        'name' => $clinicData['name'],
                        'description' => 'Leading dermatology clinic offering comprehensive skin care solutions.',
                        'email' => $clinicData['email'],
                        'phone_number' => $clinicData['phone_number'],
                        'landline_number' => $clinicData['landline_number'] ?? null,
                        'address' => $clinicData['address'],
                        'city' => $clinicData['city'],
                        'province' => CaviteCities::PROVINCE,
                        'postal_code' => CaviteCities::postalCodeFor($clinicData['city']),
                        'is_active' => true,
                        'setup_status' => 'approved',
                        'verified_at' => now(),
                        'approved_at' => now(),
                    ]
                );
            }

            // DatabaseSeeder runs with WithoutModelEvents, so TenantObserver never
            // fires here. Apply the same provisioning a real registration performs,
            // otherwise seeded tenants differ from tenants created through the app.
            $this->provisionTenant($tenant);

            $result[] = ['tenant' => $tenant, 'clinics' => $clinics];
        }

        return $result;
    }

    /**
     * Mirror TenantObserver for seeded tenants (all steps are idempotent).
     */
    private function provisionTenant(Tenant $tenant): void
    {
        try {
            (new \App\Observers\TenantObserver())->created($tenant);
        } catch (\Throwable $e) {
            $this->command->warn("  ! provisioning for {$tenant->name} failed: {$e->getMessage()}");
        }
    }

    /**
     * Create users for each tenant
     */
    private function createUsersForTenants(array $tenantsWithClinics): array
    {
        $allUsers = [];

        foreach ($tenantsWithClinics as $data) {
            $tenant = $data['tenant'];
            $clinics = $data['clinics'];

            $tenantUsers = ['owners' => [], 'branch_managers' => [], 'dermatologists' => [], 'patients' => []];

            // Create owner for first clinic
            $owner = User::create([
                'tenant_id' => $tenant->id,
                'name' => 'Owner of ' . $tenant->name,
                'email' => 'owner@' . Str::slug($tenant->name) . '.ph',
                'password' => Hash::make('Password@123'),
                'user_type' => 'owner',
                'phone_number' => '0991' . rand(1000000, 9999999),
                'email_verified_at' => now(),
                'is_approved' => true,
                'approval_status' => 'approved',
                'status' => 'active',
                'access_level' => 1,
            ]);
            $owner->syncRoles(['owner']);

            $firstClinic = $clinics[0];
            $firstClinic->update(['owner_id' => $owner->id]);
            $owner->clinics()->attach($firstClinic->id, ['role_in_clinic' => 'owner', 'is_primary' => true, 'status' => 'active']);
            $tenantUsers['owners'][] = $owner;

            // Create admins for other clinics
            foreach ($clinics as $index => $clinic) {
                if ($index === 0) continue;

                $admin = User::create([
                    'tenant_id' => $tenant->id,
                    'name' => 'Admin of ' . $clinic->name,
                    'email' => 'admin@' . Str::slug($clinic->name) . '.ph',
                    'password' => Hash::make('Password@123'),
                    'user_type' => 'branch_manager',
                    'phone_number' => '0991' . rand(1000000, 9999999),
                    'email_verified_at' => now(),
                    'is_approved' => true,
                    'approval_status' => 'approved',
                    'status' => 'active',
                    'access_level' => 1,
                ]);
                $admin->syncRoles(['branch_manager']);
                $clinic->update(['owner_id' => $admin->id]);
                $admin->clinics()->attach($clinic->id, ['role_in_clinic' => 'owner', 'is_primary' => true, 'status' => 'active']);
                $tenantUsers['branch_managers'][] = $admin;
            }

            // Create dermatologists for each clinic
            $specialties = ['Medical Dermatology', 'Cosmetic Dermatology', 'Pediatric Dermatology', 'Surgical Dermatology'];
            foreach ($clinics as $clinic) {
                for ($i = 0; $i < rand(2, 3); $i++) {
                    $specialty = $specialties[array_rand($specialties)];
                    $dermatologist = User::create([
                        'tenant_id' => $tenant->id,
                        'name' => 'Dr. ' . fake()->firstName() . ' ' . fake()->lastName(),
                        'email' => 'dr.' . Str::random(8) . '@dermaapp.com',
                        'password' => Hash::make('Password@123'),
                        'user_type' => 'dermatologist',
                        'phone_number' => '0992' . rand(1000000, 9999999),
                        'email_verified_at' => now(),
                        'is_approved' => true,
                        'approval_status' => 'approved',
                        'status' => 'active',
                        'access_level' => 1,
                    ]);
                    $dermatologist->syncRoles(['dermatologist']);

                    DermatologistProfile::create([
                        'user_id' => $dermatologist->id,
                        'specialties' => json_encode([$specialty]),
                        'years_of_experience' => rand(5, 25),
                        'bio' => 'Experienced dermatologist specializing in ' . $specialty,
                        'education' => 'MD - University of the Philippines Manila',
                        'certifications' => json_encode(['Philippine Dermatological Society - Diplomate']),
                        'consultation_fee' => rand(5, 15) * 100,
                        'is_accepting_patients' => true,
                        'average_rating' => rand(40, 50) / 10.0,
                        'total_reviews' => rand(10, 100),
                    ]);

                    $dermatologist->clinics()->attach($clinic->id, ['role_in_clinic' => 'dermatologist', 'is_primary' => true, 'status' => 'active']);
                    $tenantUsers['dermatologists'][] = $dermatologist;
                }
            }

            // Create patients
            for ($i = 0; $i < rand(8, 15); $i++) {
                $patient = User::create([
                    'tenant_id' => $tenant->id,
                    'name' => fake()->name(),
                    'email' => fake()->unique()->safeEmail(),
                    'password' => Hash::make('Patient@123'),
                    'user_type' => 'patient',
                    'phone_number' => '0993' . rand(1000000, 9999999),
                    'date_of_birth' => fake()->date('Y-m-d', '-18 years'),
                    'gender' => fake()->randomElement(['male', 'female']),
                    'email_verified_at' => now(),
                    'is_approved' => true,
                    'approval_status' => 'approved',
                    'status' => 'active',
                    'access_level' => 1,
                ]);
                $patient->syncRoles(['patient']);

                Patient::create([
                    'user_id' => $patient->id,
                    'blood_type' => ['A+', 'A-', 'B+', 'B-', 'O+', 'O-', 'AB+', 'AB-'][rand(0, 7)],
                    'allergies' => rand(0, 1) ? 'None known' : 'Penicillin',
                    'emergency_contact_name' => fake()->name(),
                    'emergency_contact_phone' => '0991' . rand(1000000, 9999999),
                ]);

                $tenantUsers['patients'][] = $patient;
            }

            $allUsers[$tenant->id] = $tenantUsers;
        }

        return $allUsers;
    }

    /**
     * Create products for each tenant
     */
    private function createProductsForTenants(array $tenantsWithClinics): array
    {
        $productsData = [
            ['name' => 'Gentle Foaming Cleanser', 'category' => 'cleanser', 'brand' => 'DermaCare', 'price' => 450],
            ['name' => 'Salicylic Acid Cleanser', 'category' => 'cleanser', 'brand' => 'SkinHealth', 'price' => 550],
            ['name' => 'Hyaluronic Acid Moisturizer', 'category' => 'moisturizer', 'brand' => 'DermaCare', 'price' => 850],
            ['name' => 'Ceramide Barrier Cream', 'category' => 'moisturizer', 'brand' => 'SkinHealth', 'price' => 950],
            ['name' => 'SPF 50 Daily Sunscreen', 'category' => 'sunscreen', 'brand' => 'DermaCare', 'price' => 650],
            ['name' => 'Tinted Mineral Sunscreen SPF 45', 'category' => 'sunscreen', 'brand' => 'SkinHealth', 'price' => 750],
            ['name' => 'Vitamin C Brightening Serum', 'category' => 'serum', 'brand' => 'DermaCare', 'price' => 1500],
            ['name' => 'Niacinamide 10% Serum', 'category' => 'serum', 'brand' => 'SkinHealth', 'price' => 1200],
            ['name' => 'Retinol 0.5% Anti-Aging Serum', 'category' => 'serum', 'brand' => 'GlowDerm', 'price' => 1800],
            ['name' => 'Benzoyl Peroxide 2.5% Gel', 'category' => 'treatment', 'brand' => 'SkinHealth', 'price' => 380],
        ];

        $allProducts = [];

        foreach ($tenantsWithClinics as $data) {
            $tenant = $data['tenant'];
            $clinics = $data['clinics'];
            $tenantProducts = [];

            foreach ($clinics as $clinic) {
                $count = rand(5, 8);
                $indices = array_rand($productsData, min($count, count($productsData)));
                if (!is_array($indices)) $indices = [$indices];

                foreach ($indices as $idx) {
                    $p = $productsData[$idx];
                    $details = $this->productDetails($p['name']);
                    $tenantProducts[] = Product::create([
                        'tenant_id' => $tenant->id,
                        'clinic_id' => $clinic->id,
                        'name' => $p['name'],
                        'slug' => Str::slug($p['name']) . '-' . Str::random(5),
                        'description' => $details['description'],
                        'category' => $p['category'],
                        'brand' => $p['brand'],
                        'price' => $p['price'],
                        'sku' => 'SKU-' . strtoupper(Str::random(8)),
                        'stock_quantity' => rand(10, 200),
                        'low_stock_threshold' => 10,
                        'unit_of_measure' => $details['unit_of_measure'],
                        'side_effects' => $details['side_effects'],
                        'benefits' => $details['benefits'],
                        'drawbacks' => $details['drawbacks'],
                        'is_active' => true,
                        'is_featured' => rand(0, 1) ? true : false,
                    ]);
                }
            }
            $allProducts[$tenant->id] = $tenantProducts;
        }

        return $allProducts;
    }

    /**
     * Product descriptions with side effects, pros and cons — the panel asked for
     * proper product information rather than a generic one-liner.
     */
    private function productDetails(string $name): array
    {
        $catalogue = [
            'Retinol 0.5% Anti-Aging Serum' => [
                'description' => 'A night-time retinol serum that speeds up cell turnover to soften fine lines and refine skin texture.',
                'unit_of_measure' => 'bottle',
                'side_effects' => 'Mild peeling, dryness and redness are common during the first 2-4 weeks of use (retinization). Increased sun sensitivity. Discontinue and consult your dermatologist if severe irritation, swelling or persistent burning occurs.',
                'benefits' => ['Reduces fine lines and wrinkles', 'Improves skin texture and tone', 'Helps unclog pores and prevent breakouts', 'Boosts collagen production over time'],
                'drawbacks' => ['Not safe during pregnancy or breastfeeding', 'Requires daily sunscreen use', 'Can irritate sensitive skin', 'Results take 8-12 weeks to appear'],
            ],
            'Salicylic Acid Cleanser' => [
                'description' => 'A gentle foaming cleanser with 2% salicylic acid that clears pores and controls excess oil.',
                'unit_of_measure' => 'bottle',
                'side_effects' => 'May cause dryness, mild stinging or flaking, especially with twice-daily use. Rare allergic reactions may present as rash or swelling.',
                'benefits' => ['Clears clogged pores and blackheads', 'Reduces acne breakouts', 'Controls excess oil'],
                'drawbacks' => ['Can over-dry the skin if overused', 'Not recommended with other strong exfoliants', 'Avoid if allergic to aspirin'],
            ],
            'Vitamin C Brightening Serum' => [
                'description' => 'An antioxidant serum that brightens dull skin and fades post-acne marks over time.',
                'unit_of_measure' => 'bottle',
                'side_effects' => 'Occasional tingling on application. May cause irritation on very sensitive skin or when combined with strong exfoliating acids.',
                'benefits' => ['Brightens dull skin', 'Fades dark spots and post-acne marks', 'Antioxidant protection against pollution'],
                'drawbacks' => ['Oxidises if not stored away from light', 'Can pill under some sunscreens'],
            ],
            'SPF 50 Daily Sunscreen' => [
                'description' => 'A lightweight broad-spectrum SPF 50 sunscreen for daily use under make-up.',
                'unit_of_measure' => 'tube',
                'side_effects' => 'May cause stinging around the eyes or clogged pores on very oily skin. Discontinue if a rash develops.',
                'benefits' => ['Broad-spectrum UVA/UVB protection', 'Prevents dark spots from worsening', 'Non-greasy, sits well under make-up'],
                'drawbacks' => ['Needs reapplication every 2 hours outdoors', 'May leave a slight white cast'],
            ],
            'Ceramide Barrier Cream' => [
                'description' => 'A rich moisturiser with ceramides that repairs a compromised skin barrier.',
                'unit_of_measure' => 'jar',
                'side_effects' => 'Generally well tolerated. Very oily skin may find it too heavy for daytime use.',
                'benefits' => ['Restores the skin barrier', 'Relieves dryness and tightness', 'Soothes irritation from actives'],
                'drawbacks' => ['Texture may feel heavy in humid weather', 'Not a substitute for prescription treatment'],
            ],
        ];

        return $catalogue[$name] ?? [
            'description' => 'Dermatologist-recommended skincare formulated for daily use.',
            'unit_of_measure' => 'piece',
            'side_effects' => 'Discontinue use and consult your dermatologist if irritation, redness or itching develops.',
            'benefits' => ['Suitable for daily use', 'Dermatologist recommended'],
            'drawbacks' => ['Patch test before first use', 'Results vary between skin types'],
        ];
    }

    /**
     * Create services for each tenant
     */
    private function createServicesForTenants(array $tenantsWithClinics): array
    {
        $servicesData = [
            ['name' => 'General Dermatology Consultation', 'category' => 'consultation', 'price' => 800, 'duration' => 30],
            ['name' => 'Acne Consultation & Treatment Plan', 'category' => 'consultation', 'price' => 1000, 'duration' => 45],
            ['name' => 'Hydrafacial Treatment', 'category' => 'facial', 'price' => 3500, 'duration' => 60],
            ['name' => 'Chemical Peel - Light', 'category' => 'facial', 'price' => 2500, 'duration' => 45],
            ['name' => 'Laser Hair Removal - Small Area', 'category' => 'laser', 'price' => 1500, 'duration' => 30],
            ['name' => 'Microneedling', 'category' => 'scar', 'price' => 4000, 'duration' => 60],
            ['name' => 'Botox - Forehead', 'category' => 'injectable', 'price' => 8000, 'duration' => 30],
            ['name' => 'Mole Removal - Small', 'category' => 'removal', 'price' => 1500, 'duration' => 20],
        ];

        $allServices = [];

        foreach ($tenantsWithClinics as $data) {
            $tenant = $data['tenant'];
            $clinics = $data['clinics'];
            $tenantServices = [];

            foreach ($clinics as $clinic) {
                $count = rand(4, 6);
                $indices = array_rand($servicesData, min($count, count($servicesData)));
                if (!is_array($indices)) $indices = [$indices];

                foreach ($indices as $idx) {
                    $s = $servicesData[$idx];
                    $tenantServices[] = Service::create([
                        'tenant_id' => $tenant->id,
                        'clinic_id' => $clinic->id,
                        'name' => $s['name'],
                        'slug' => Str::slug($s['name']) . '-' . Str::random(5),
                        'description' => 'Professional dermatology service.',
                        'category' => $s['category'],
                        'price' => $s['price'],
                        'duration_minutes' => $s['duration'],
                        'is_active' => true,
                        'is_featured' => rand(0, 3) === 0,
                        'requires_consultation' => in_array($s['category'], ['laser', 'injectable']),
                        'max_daily_slots' => rand(5, 15),
                    ]);
                }
            }
            $allServices[$tenant->id] = $tenantServices;
        }

        return $allServices;
    }

    /**
     * Create dermatologist schedules
     */
    private function createDermatologistSchedules(array $allUsers): void
    {
        foreach ($allUsers as $tenantId => $users) {
            foreach ($users['dermatologists'] as $dermatologist) {
                for ($day = 1; $day <= 5; $day++) {
                    DermatologistSchedule::firstOrCreate(
                        ['dermatologist_id' => $dermatologist->id, 'day_of_week' => $day],
                        ['start_time' => '09:00:00', 'end_time' => '17:00:00', 'slot_duration_minutes' => 30, 'max_consultations_per_slot' => 1, 'is_active' => true]
                    );
                }
                if (rand(0, 1)) {
                    DermatologistSchedule::firstOrCreate(
                        ['dermatologist_id' => $dermatologist->id, 'day_of_week' => 6],
                        ['start_time' => '09:00:00', 'end_time' => '12:00:00', 'slot_duration_minutes' => 30, 'max_consultations_per_slot' => 1, 'is_active' => true]
                    );
                }
            }
        }
    }

    /**
     * Create consultations for each tenant
     */
    private function createConsultationsForTenants(array $tenantsWithClinics, array $allUsers): void
    {
        $chiefComplaints = ['Persistent acne breakouts', 'Dry, itchy patches', 'Suspicious mole', 'Dark spots and uneven skin tone', 'Hair loss and thinning', 'Eczema flare-up', 'Psoriasis patches'];

        foreach ($tenantsWithClinics as $data) {
            $tenant = $data['tenant'];
            $clinics = $data['clinics'];
            $users = $allUsers[$tenant->id] ?? null;

            if (!$users || empty($users['patients']) || empty($users['dermatologists'])) continue;

            for ($i = 0; $i < rand(5, 15); $i++) {
                $patient = $users['patients'][array_rand($users['patients'])];
                $dermatologist = $users['dermatologists'][array_rand($users['dermatologists'])];
                $clinic = $clinics[array_rand($clinics)];
                $statuses = ['pending', 'assigned', 'in_progress', 'completed'];
                $status = $statuses[array_rand($statuses)];

                Consultation::create([
                    'tenant_id' => $tenant->id,
                    'clinic_id' => $clinic->id,
                    'patient_id' => $patient->id,
                    'dermatologist_id' => $status !== 'pending' ? $dermatologist->id : null,
                    'consultation_number' => Consultation::generateConsultationNumber(),
                    'chief_complaint' => $chiefComplaints[array_rand($chiefComplaints)],
                    'symptoms' => 'Patient reports skin concerns.',
                    'status' => $status,
                    'type' => ['online_chat', 'online_video', 'in_person'][rand(0, 2)],
                    'scheduled_at' => $status === 'completed' ? now()->subDays(rand(1, 30)) : now()->addDays(rand(1, 14)),
                ]);
            }
        }
    }

    /**
     * Create appointments for each tenant
     */
    private function createAppointmentsForTenants(array $tenantsWithClinics, array $allUsers, array $allServices): void
    {
        foreach ($tenantsWithClinics as $data) {
            $tenant = $data['tenant'];
            $users = $allUsers[$tenant->id] ?? null;
            $services = $allServices[$tenant->id] ?? [];

            if (!$users || empty($users['patients']) || empty($services)) continue;

            for ($i = 0; $i < rand(3, 10); $i++) {
                $patient = $users['patients'][array_rand($users['patients'])];
                $service = $services[array_rand($services)];
                $statuses = ['pending', 'confirmed', 'completed', 'cancelled'];
                $status = $statuses[rand(0, 3)];
                $appointmentTime = ['09:00', '10:00', '11:00', '14:00', '15:00', '16:00'][rand(0, 5)];

                Appointment::create([
                    'tenant_id' => $tenant->id,
                    'clinic_id' => $service->clinic_id,
                    'patient_id' => $patient->id,
                    'service_id' => $service->id,
                    'appointment_number' => 'APT-' . now()->format('Ymd') . '-' . strtoupper(Str::random(4)),
                    'appointment_date' => $status === 'completed' ? now()->subDays(rand(1, 30))->format('Y-m-d') : now()->addDays(rand(1, 30))->format('Y-m-d'),
                    'appointment_time' => $appointmentTime,
                    'duration_minutes' => $service->duration_minutes ?? 30,
                    'service_price' => $service->price,
                    'total_amount' => $service->price,
                    'status' => $status,
                    'payment_status' => $status === 'completed' ? 'paid' : 'unpaid',
                    'patient_notes' => 'Appointment booked online.',
                ]);
            }
        }
    }

    /**
     * Create orders for each tenant
     */
    private function createOrdersForTenants(array $tenantsWithClinics, array $allUsers, array $allProducts): void
    {
        foreach ($tenantsWithClinics as $data) {
            $tenant = $data['tenant'];
            $users = $allUsers[$tenant->id] ?? null;
            $products = $allProducts[$tenant->id] ?? [];

            if (!$users || empty($users['patients']) || empty($products)) continue;

            for ($i = 0; $i < rand(3, 8); $i++) {
                $patient = $users['patients'][array_rand($users['patients'])];
                $product = $products[array_rand($products)];
                $statuses = ['pending', 'confirmed', 'shipped', 'delivered', 'cancelled'];
                $status = $statuses[rand(0, 4)];

                $quantity = rand(1, 3);
                $subtotal = $product->price * $quantity;

                $order = Order::create([
                    'tenant_id' => $tenant->id,
                    'clinic_id' => $product->clinic_id,
                    'user_id' => $patient->id,
                    'order_number' => 'ORD-' . strtoupper(Str::random(10)),
                    'subtotal' => $subtotal,
                    'shipping_fee' => 150,
                    'total_amount' => $subtotal + 150,
                    'status' => $status,
                    'payment_status' => in_array($status, ['delivered', 'completed']) ? 'paid' : 'unpaid',
                    'payment_method' => ['cash', 'gcash', 'card'][rand(0, 2)],
                    'shipping_address' => $patient->address ?? '123 Sample Street, Manila',
                ]);

                OrderItem::create([
                    'order_id' => $order->id,
                    'product_id' => $product->id,
                    'product_name' => $product->name,
                    'product_sku' => $product->sku ?? 'SKU-' . strtoupper(Str::random(6)),
                    'quantity' => $quantity,
                    'unit_price' => $product->price,
                    'total_price' => $subtotal,
                ]);
            }
        }
    }
}
