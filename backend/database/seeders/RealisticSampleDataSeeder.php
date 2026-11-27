<?php

namespace Database\Seeders;

use App\Models\Appointment;
use App\Models\Address;
use App\Models\Clinic;
use App\Models\ClinicInvitation;
use App\Models\Consultation;
use App\Models\ConsultationImage;
use App\Models\ConsultationMessage;
use App\Models\CrmConversation;
use App\Models\CrmCustomer;
use App\Models\CrmInteraction;
use App\Models\CrmMessage;
use App\Models\CrmTag;
use App\Models\CrmTask;
use App\Models\DermatologistProfile;
use App\Models\DermatologistSchedule;
use App\Models\Diagnosis;
use App\Models\HrDepartment;
use App\Models\HrEmployee;
use App\Models\HrLeaveBalance;
use App\Models\HrLeaveRequest;
use App\Models\HrLeaveType;
use App\Models\HrPayrollItem;
use App\Models\HrPayrollRun;
use App\Models\HrPayslip;
use App\Models\HrPosition;
use App\Models\HrSalaryComponent;
use App\Models\HrTicket;
use App\Models\HrTicketMessage;
use App\Models\HrTimeEntry;
use App\Models\Order;
use App\Models\OrderItem;
use App\Models\Patient;
use App\Models\PlatformCommission;
use App\Models\Prescription;
use App\Models\PrescriptionItem;
use App\Models\Product;
use App\Models\ScmPurchaseOrder;
use App\Models\ScmPurchaseOrderItem;
use App\Models\ScmStockMovement;
use App\Models\ScmSupplier;
use App\Models\Service;
use App\Models\ServiceSchedule;
use App\Models\Tenant;
use App\Models\TenantSubscription;
use App\Models\User;
use Carbon\Carbon;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Str;

class RealisticSampleDataSeeder extends Seeder
{
    use SkipsWhenDemoDataDisabled;

    /**
     * All passwords: Password@123 (staff) / Patient@123 (patients)
     *
     * Run: php artisan db:seed --class=RealisticSampleDataSeeder
     */
    public function run(): void
    {
        if ($this->demoDataDisabled()) {
            return;
        }

        $this->command->info('');
        $this->command->info('=== Realistic Sample Data Seeder ===');
        $this->command->info('');

        // ── 1. SUPER ADMINS ──────────────────────────────────────
        $superAdmins = $this->createSuperAdmins();
        $this->command->info('✅ Created ' . count($superAdmins) . ' super admins');

        // ── 2. TENANTS & CLINICS ─────────────────────────────────
        $tenants = $this->createTenantsWithClinics();
        $this->command->info('✅ Created ' . count($tenants) . ' tenants with clinics');

        // ── 3. OWNERS ────────────────────────────────────────────
        $owners = $this->createOwners($tenants);
        $this->command->info('✅ Created ' . count($owners) . ' owners');

        // ── 4. CLINIC ADMINS ─────────────────────────────────────
        $clinicAdmins = $this->createClinicAdmins($tenants);
        $this->command->info('✅ Created ' . count($clinicAdmins) . ' clinic admins');

        // ── 5. STAFF ─────────────────────────────────────────────
        $staffMembers = $this->createStaff($tenants);
        $this->command->info('✅ Created ' . count($staffMembers) . ' staff members');

        // ── 6. DERMATOLOGISTS ────────────────────────────────────
        $dermatologists = $this->createDermatologists($tenants);
        $this->command->info('✅ Created ' . count($dermatologists) . ' dermatologists');

        // ── 7. PATIENTS ──────────────────────────────────────────
        $patients = $this->createPatients($tenants);
        $this->command->info('✅ Created ' . count($patients) . ' patients');

        // ── 8. PRODUCTS & SERVICES ───────────────────────────────
        $products = $this->createProducts($tenants);
        $services = $this->createServices($tenants);
        $this->command->info('✅ Created products and services');

        // ── 9. DERMATOLOGIST SCHEDULES ───────────────────────────
        $this->createSchedules($dermatologists);
        $this->command->info('✅ Created dermatologist schedules');

        // ── 10. CONSULTATIONS WITH DIAGNOSES ─────────────────────
        $this->createConsultations($tenants, $patients, $dermatologists);
        $this->command->info('✅ Created consultations with diagnoses');

        // ── 11. APPOINTMENTS ─────────────────────────────────────
        $this->createAppointments($tenants, $patients, $services);
        $this->command->info('✅ Created appointments');

        // ── 12. ORDERS ───────────────────────────────────────────
        $this->createOrders($tenants, $patients, $products);
        $this->command->info('✅ Created orders');

        // ── 13. CRM DATA ─────────────────────────────────────────
        $this->createCrmData($tenants, $patients, $owners, $clinicAdmins);
        $this->command->info('✅ Created CRM customers, tags, interactions, tasks, conversations');

        // ── 14. SCM DATA ─────────────────────────────────────────
        $this->createScmData($tenants, $products, $owners, $clinicAdmins);
        $this->command->info('✅ Created SCM suppliers and purchase orders');

        // ── 15. HR EMPLOYEES & PAYROLL ───────────────────────────
        $this->createHrData($tenants, $owners, $clinicAdmins, $staffMembers, $dermatologists);
        $this->command->info('✅ Created HR employees, attendance, leaves, payroll');

        // ── 16. HR HELPDESK TICKETS ──────────────────────────────
        $this->createHrTickets($tenants, $owners, $clinicAdmins, $staffMembers, $dermatologists);
        $this->command->info('✅ Created HR helpdesk tickets');

        // ── 17. SUBSCRIPTIONS & COMMISSIONS ──────────────────────
        $this->createSubscriptionsAndCommissions($tenants);
        $this->command->info('✅ Created subscriptions and commissions');

        $this->command->info('');
        $this->command->info('=== Realistic Sample Data Complete! ===');
        $this->command->info('');
        $this->printLoginCredentials($superAdmins, $owners, $clinicAdmins, $staffMembers, $dermatologists, $patients);
    }

    // ─────────────────────────────────────────────────────────────
    // 1. SUPER ADMINS
    // ─────────────────────────────────────────────────────────────
    private function createSuperAdmins(): array
    {
        $admins = [
            ['name' => 'Jade Reyes', 'email' => 'jade@dermaapp.com', 'gender' => 'male'],
            ['name' => 'Sofia Martinez', 'email' => 'sofia@dermaapp.com', 'gender' => 'female'],
        ];

        $created = [];
        foreach ($admins as $a) {
            $user = User::firstOrCreate(['email' => $a['email']], [
                'name' => $a['name'],
                'password' => Hash::make('Password@123'),
                'user_type' => 'platform_admin',
                'access_level' => 0,
                'tenant_id' => null,
                'gender' => $a['gender'],
                'phone_number' => '+6391' . rand(10000000, 99999999),
                'email_verified_at' => now(),
                'is_approved' => true,
                'approval_status' => 'approved',
                'status' => 'active',
            ]);
            $user->syncRoles(['platform_admin']);
            $created[] = $user;
        }
        return $created;
    }

    // ─────────────────────────────────────────────────────────────
    // 2. TENANTS & CLINICS
    // ─────────────────────────────────────────────────────────────
    private function createTenantsWithClinics(): array
    {
        $data = [
            [
                'tenant' => ['name' => 'SkinFirst Medical Group', 'plan' => 'enterprise'],
                'clinics' => [
                    ['name' => 'SkinFirst Makati', 'email' => 'makati@skinfirst.ph', 'phone' => '+63 2 8111 2233', 'address' => '88 Ayala Avenue, Makati City', 'city' => 'Makati', 'province' => 'Metro Manila'],
                    ['name' => 'SkinFirst BGC', 'email' => 'bgc@skinfirst.ph', 'phone' => '+63 2 8222 3344', 'address' => '32nd Street, BGC, Taguig City', 'city' => 'Taguig', 'province' => 'Metro Manila'],
                    ['name' => 'SkinFirst Cebu', 'email' => 'cebu@skinfirst.ph', 'phone' => '+63 32 444 5566', 'address' => 'IT Park, Cebu City', 'city' => 'Cebu City', 'province' => 'Cebu'],
                ],
            ],
            [
                'tenant' => ['name' => 'DermaPlus Clinic Corp', 'plan' => 'premium'],
                'clinics' => [
                    ['name' => 'DermaPlus Ortigas', 'email' => 'ortigas@dermaplus.ph', 'phone' => '+63 2 8333 4455', 'address' => 'Ortigas Center, Pasig City', 'city' => 'Pasig', 'province' => 'Metro Manila'],
                    ['name' => 'DermaPlus Alabang', 'email' => 'alabang@dermaplus.ph', 'phone' => '+63 2 8444 5566', 'address' => 'Filinvest City, Muntinlupa', 'city' => 'Muntinlupa', 'province' => 'Metro Manila'],
                ],
            ],
            [
                'tenant' => ['name' => 'Glow & Grace Dermatology', 'plan' => 'premium'],
                'clinics' => [
                    ['name' => 'Glow & Grace QC', 'email' => 'qc@glowgrace.ph', 'phone' => '+63 2 8555 6677', 'address' => 'Timog Avenue, Quezon City', 'city' => 'Quezon City', 'province' => 'Metro Manila'],
                ],
            ],
            [
                'tenant' => ['name' => 'Luminosa Skin Care Center', 'plan' => 'basic'],
                'clinics' => [
                    ['name' => 'Luminosa Davao', 'email' => 'davao@luminosa.ph', 'phone' => '+63 82 333 4455', 'address' => 'J.P. Laurel Avenue, Davao City', 'city' => 'Davao City', 'province' => 'Davao del Sur'],
                ],
            ],
            [
                'tenant' => ['name' => 'PureSkin Wellness Inc', 'plan' => 'basic'],
                'clinics' => [
                    ['name' => 'PureSkin Iloilo', 'email' => 'iloilo@pureskin.ph', 'phone' => '+63 33 555 6677', 'address' => 'Diversion Road, Iloilo City', 'city' => 'Iloilo City', 'province' => 'Iloilo'],
                ],
            ],
        ];

        $result = [];
        foreach ($data as $d) {
            $tenant = Tenant::create([
                'name' => $d['tenant']['name'],
                'slug' => Str::slug($d['tenant']['name']),
                'billing_email' => Str::slug($d['tenant']['name']) . '@billing.ph',
                'subscription_plan' => $d['tenant']['plan'],
                'subscription_expires_at' => now()->addYear(),
                'settings' => ['timezone' => 'Asia/Manila', 'currency' => 'PHP'],
                'is_active' => true,
            ]);

            $clinics = [];
            foreach ($d['clinics'] as $c) {
                $clinics[] = Clinic::create([
                    'tenant_id' => $tenant->id,
                    'name' => $c['name'],
                    'slug' => Str::slug($c['name']),
                    'description' => 'Professional dermatology clinic providing world-class skin care.',
                    'email' => $c['email'],
                    'phone_number' => $c['phone'],
                    'address' => $c['address'],
                    'city' => $c['city'],
                    'province' => $c['province'],
                    'postal_code' => (string) rand(1000, 9999),
                    'is_active' => true,
                    'setup_status' => 'approved',
                    'verified_at' => now(),
                    'approved_at' => now(),
                ]);
            }

            $result[] = ['tenant' => $tenant, 'clinics' => $clinics];
        }

        return $result;
    }

    // ─────────────────────────────────────────────────────────────
    // 3. OWNERS
    // ─────────────────────────────────────────────────────────────
    private function createOwners(array $tenants): array
    {
        $ownerNames = [
            ['name' => 'Ricardo Villanueva', 'email' => 'ricardo@skinfirst.ph', 'gender' => 'male'],
            ['name' => 'Patricia Lim', 'email' => 'patricia@dermaplus.ph', 'gender' => 'female'],
            ['name' => 'Carmela Tan', 'email' => 'carmela@glowgrace.ph', 'gender' => 'female'],
            ['name' => 'Eduardo Santos', 'email' => 'eduardo@luminosa.ph', 'gender' => 'male'],
            ['name' => 'Maricel Ramos', 'email' => 'maricel@pureskin.ph', 'gender' => 'female'],
        ];

        $created = [];
        foreach ($tenants as $idx => $td) {
            $o = $ownerNames[$idx];
            $tenant = $td['tenant'];
            $clinic = $td['clinics'][0];

            $user = User::create([
                'tenant_id' => $tenant->id,
                'name' => $o['name'],
                'email' => $o['email'],
                'password' => Hash::make('Password@123'),
                'user_type' => 'owner',
                'gender' => $o['gender'],
                'phone_number' => '+6391' . rand(10000000, 99999999),
                'email_verified_at' => now(),
                'is_approved' => true,
                'approval_status' => 'approved',
                'status' => 'active',
                'access_level' => 1,
            ]);
            $user->syncRoles(['owner']);
            $clinic->update(['owner_id' => $user->id]);
            $user->clinics()->attach($clinic->id, ['role_in_clinic' => 'owner', 'is_primary' => true, 'status' => 'active']);
            $created[$tenant->id] = $user;
        }
        return $created;
    }

    // ─────────────────────────────────────────────────────────────
    // 4. CLINIC ADMINS
    // ─────────────────────────────────────────────────────────────
    private function createClinicAdmins(array $tenants): array
    {
        $adminNames = [
            // SkinFirst - 2 additional admins for BGC + Cebu
            ['tenant_idx' => 0, 'clinic_idx' => 1, 'name' => 'Angela Cruz', 'email' => 'angela@skinfirst.ph', 'gender' => 'female'],
            ['tenant_idx' => 0, 'clinic_idx' => 2, 'name' => 'Marco Fernandez', 'email' => 'marco@skinfirst.ph', 'gender' => 'male'],
            // DermaPlus - 1 admin for Alabang
            ['tenant_idx' => 1, 'clinic_idx' => 1, 'name' => 'Jasmine Mendoza', 'email' => 'jasmine@dermaplus.ph', 'gender' => 'female'],
        ];

        $created = [];
        foreach ($adminNames as $a) {
            $td = $tenants[$a['tenant_idx']];
            $tenant = $td['tenant'];
            $clinic = $td['clinics'][$a['clinic_idx']];

            $user = User::create([
                'tenant_id' => $tenant->id,
                'name' => $a['name'],
                'email' => $a['email'],
                'password' => Hash::make('Password@123'),
                'user_type' => 'branch_manager',
                'gender' => $a['gender'],
                'phone_number' => '+6391' . rand(10000000, 99999999),
                'email_verified_at' => now(),
                'is_approved' => true,
                'approval_status' => 'approved',
                'status' => 'active',
                'access_level' => 1,
            ]);
            $user->syncRoles(['branch_manager']);
            $clinic->update(['owner_id' => $user->id]);
            $user->clinics()->attach($clinic->id, ['role_in_clinic' => 'owner', 'is_primary' => true, 'status' => 'active']);
            $created[] = $user;
        }
        return $created;
    }

    // ─────────────────────────────────────────────────────────────
    // 5. STAFF MEMBERS
    // ─────────────────────────────────────────────────────────────
    private function createStaff(array $tenants): array
    {
        $staffData = [
            // SkinFirst
            ['tenant_idx' => 0, 'clinic_idx' => 0, 'name' => 'Carla Diaz', 'email' => 'carla@skinfirst.ph', 'gender' => 'female'],
            ['tenant_idx' => 0, 'clinic_idx' => 0, 'name' => 'Miguel Torres', 'email' => 'miguel@skinfirst.ph', 'gender' => 'male'],
            ['tenant_idx' => 0, 'clinic_idx' => 1, 'name' => 'Kimberly Reyes', 'email' => 'kimberly@skinfirst.ph', 'gender' => 'female'],
            ['tenant_idx' => 0, 'clinic_idx' => 2, 'name' => 'Jerome Aquino', 'email' => 'jerome@skinfirst.ph', 'gender' => 'male'],
            // DermaPlus
            ['tenant_idx' => 1, 'clinic_idx' => 0, 'name' => 'Bianca Garcia', 'email' => 'bianca@dermaplus.ph', 'gender' => 'female'],
            ['tenant_idx' => 1, 'clinic_idx' => 1, 'name' => 'Rafael Castillo', 'email' => 'rafael@dermaplus.ph', 'gender' => 'male'],
            // Glow & Grace
            ['tenant_idx' => 2, 'clinic_idx' => 0, 'name' => 'Denise Navarro', 'email' => 'denise@glowgrace.ph', 'gender' => 'female'],
            // Luminosa
            ['tenant_idx' => 3, 'clinic_idx' => 0, 'name' => 'Paolo Dela Rosa', 'email' => 'paolo@luminosa.ph', 'gender' => 'male'],
            // PureSkin
            ['tenant_idx' => 4, 'clinic_idx' => 0, 'name' => 'Nina Santos', 'email' => 'nina@pureskin.ph', 'gender' => 'female'],
        ];

        $created = [];
        foreach ($staffData as $s) {
            $td = $tenants[$s['tenant_idx']];
            $tenant = $td['tenant'];
            $clinic = $td['clinics'][$s['clinic_idx']];

            $user = User::create([
                'tenant_id' => $tenant->id,
                'name' => $s['name'],
                'email' => $s['email'],
                'password' => Hash::make('Password@123'),
                'user_type' => 'staff',
                'gender' => $s['gender'],
                'phone_number' => '+6393' . rand(10000000, 99999999),
                'email_verified_at' => now(),
                'is_approved' => true,
                'approval_status' => 'approved',
                'status' => 'active',
                'access_level' => 1,
                'invited_by_clinic_id' => $clinic->id,
            ]);
            $user->syncRoles(['staff']);
            $user->clinics()->attach($clinic->id, ['role_in_clinic' => 'staff', 'is_primary' => true, 'status' => 'active']);
            $created[] = $user;
        }
        return $created;
    }

    // ─────────────────────────────────────────────────────────────
    // 6. DERMATOLOGISTS
    // ─────────────────────────────────────────────────────────────
    private function createDermatologists(array $tenants): array
    {
        $dermaData = [
            // SkinFirst (3 clinics × 2 each = 6)
            ['tenant_idx' => 0, 'clinic_idx' => 0, 'name' => 'Dr. Maria Santos', 'email' => 'maria.santos@skinfirst.ph', 'gender' => 'female', 'specialty' => 'Cosmetic Dermatology', 'years' => 15, 'fee' => 1500],
            ['tenant_idx' => 0, 'clinic_idx' => 0, 'name' => 'Dr. Gabriel Reyes', 'email' => 'gabriel.reyes@skinfirst.ph', 'gender' => 'male', 'specialty' => 'Medical Dermatology', 'years' => 12, 'fee' => 1200],
            ['tenant_idx' => 0, 'clinic_idx' => 1, 'name' => 'Dr. Isabella Lopez', 'email' => 'isabella.lopez@skinfirst.ph', 'gender' => 'female', 'specialty' => 'Pediatric Dermatology', 'years' => 8, 'fee' => 1000],
            ['tenant_idx' => 0, 'clinic_idx' => 1, 'name' => 'Dr. Antonio Dela Cruz', 'email' => 'antonio.delacruz@skinfirst.ph', 'gender' => 'male', 'specialty' => 'Surgical Dermatology', 'years' => 20, 'fee' => 2000],
            ['tenant_idx' => 0, 'clinic_idx' => 2, 'name' => 'Dr. Camille Tan', 'email' => 'camille.tan@skinfirst.ph', 'gender' => 'female', 'specialty' => 'Cosmetic Dermatology', 'years' => 10, 'fee' => 1300],
            ['tenant_idx' => 0, 'clinic_idx' => 2, 'name' => 'Dr. Luis Bautista', 'email' => 'luis.bautista@skinfirst.ph', 'gender' => 'male', 'specialty' => 'Dermatopathology', 'years' => 18, 'fee' => 1800],
            // DermaPlus (2 clinics × 2 each = 4)
            ['tenant_idx' => 1, 'clinic_idx' => 0, 'name' => 'Dr. Anna Villegas', 'email' => 'anna.villegas@dermaplus.ph', 'gender' => 'female', 'specialty' => 'Medical Dermatology', 'years' => 14, 'fee' => 1400],
            ['tenant_idx' => 1, 'clinic_idx' => 0, 'name' => 'Dr. Carlos Soriano', 'email' => 'carlos.soriano@dermaplus.ph', 'gender' => 'male', 'specialty' => 'Cosmetic Dermatology', 'years' => 9, 'fee' => 1100],
            ['tenant_idx' => 1, 'clinic_idx' => 1, 'name' => 'Dr. Diana Pascual', 'email' => 'diana.pascual@dermaplus.ph', 'gender' => 'female', 'specialty' => 'Surgical Dermatology', 'years' => 16, 'fee' => 1600],
            ['tenant_idx' => 1, 'clinic_idx' => 1, 'name' => 'Dr. Enrique Agustin', 'email' => 'enrique.agustin@dermaplus.ph', 'gender' => 'male', 'specialty' => 'Pediatric Dermatology', 'years' => 7, 'fee' => 900],
            // Glow & Grace (1 clinic × 2 = 2)
            ['tenant_idx' => 2, 'clinic_idx' => 0, 'name' => 'Dr. Florence Go', 'email' => 'florence.go@glowgrace.ph', 'gender' => 'female', 'specialty' => 'Cosmetic Dermatology', 'years' => 11, 'fee' => 1200],
            ['tenant_idx' => 2, 'clinic_idx' => 0, 'name' => 'Dr. Joaquin Chua', 'email' => 'joaquin.chua@glowgrace.ph', 'gender' => 'male', 'specialty' => 'Medical Dermatology', 'years' => 13, 'fee' => 1300],
            // Luminosa (1 clinic × 2 = 2)
            ['tenant_idx' => 3, 'clinic_idx' => 0, 'name' => 'Dr. Katherine Abad', 'email' => 'katherine.abad@luminosa.ph', 'gender' => 'female', 'specialty' => 'Medical Dermatology', 'years' => 6, 'fee' => 800],
            ['tenant_idx' => 3, 'clinic_idx' => 0, 'name' => 'Dr. Manuel Rivera', 'email' => 'manuel.rivera@luminosa.ph', 'gender' => 'male', 'specialty' => 'Surgical Dermatology', 'years' => 22, 'fee' => 2000],
            // PureSkin (1 clinic × 2 = 2)
            ['tenant_idx' => 4, 'clinic_idx' => 0, 'name' => 'Dr. Rachel Ocampo', 'email' => 'rachel.ocampo@pureskin.ph', 'gender' => 'female', 'specialty' => 'Cosmetic Dermatology', 'years' => 8, 'fee' => 1000],
            ['tenant_idx' => 4, 'clinic_idx' => 0, 'name' => 'Dr. Vincent Cruz', 'email' => 'vincent.cruz@pureskin.ph', 'gender' => 'male', 'specialty' => 'Medical Dermatology', 'years' => 10, 'fee' => 1100],
        ];

        $created = [];
        foreach ($dermaData as $d) {
            $td = $tenants[$d['tenant_idx']];
            $tenant = $td['tenant'];
            $clinic = $td['clinics'][$d['clinic_idx']];

            $user = User::create([
                'tenant_id' => $tenant->id,
                'name' => $d['name'],
                'email' => $d['email'],
                'password' => Hash::make('Password@123'),
                'user_type' => 'dermatologist',
                'gender' => $d['gender'],
                'phone_number' => '+6392' . rand(10000000, 99999999),
                'email_verified_at' => now(),
                'is_approved' => true,
                'approval_status' => 'approved',
                'status' => 'active',
                'access_level' => 1,
            ]);
            $user->syncRoles(['dermatologist']);
            $user->clinics()->attach($clinic->id, ['role_in_clinic' => 'dermatologist', 'is_primary' => true, 'status' => 'active']);

            DermatologistProfile::create([
                'user_id' => $user->id,
                'specialties' => json_encode([$d['specialty']]),
                'years_of_experience' => $d['years'],
                'consultation_fee' => $d['fee'],
                'bio' => "Board-certified dermatologist specializing in {$d['specialty']} with {$d['years']} years of experience.",
                'education' => 'MD - University of the Philippines Manila, Residency - PGH',
                'certifications' => json_encode(['Philippine Dermatological Society - Diplomate', 'PRC License']),
                'is_accepting_patients' => true,
            ]);

            $created[] = $user;
        }

        return $created;
    }

    // ─────────────────────────────────────────────────────────────
    // 7. PATIENTS
    // ─────────────────────────────────────────────────────────────
    private function createPatients(array $tenants): array
    {
        $patientNames = [
            // SkinFirst patients (12)
            ['tenant_idx' => 0, 'name' => 'Juan Dela Cruz', 'email' => 'juan.delacruz@email.com', 'gender' => 'male', 'dob' => '1990-05-15', 'blood' => 'O+', 'skin' => 'oily', 'allergies' => 'None known'],
            ['tenant_idx' => 0, 'name' => 'Maria Clara Ibarra', 'email' => 'maria.ibarra@email.com', 'gender' => 'female', 'dob' => '1985-03-22', 'blood' => 'A+', 'skin' => 'combination', 'allergies' => 'Penicillin'],
            ['tenant_idx' => 0, 'name' => 'Jose Rizal Jr.', 'email' => 'jose.rizal@email.com', 'gender' => 'male', 'dob' => '1988-06-19', 'blood' => 'B+', 'skin' => 'dry', 'allergies' => 'None known'],
            ['tenant_idx' => 0, 'name' => 'Gabriela Silang', 'email' => 'gabriela.silang@email.com', 'gender' => 'female', 'dob' => '1995-01-08', 'blood' => 'AB+', 'skin' => 'sensitive', 'allergies' => 'Sulfa drugs'],
            ['tenant_idx' => 0, 'name' => 'Andres Bonifacio III', 'email' => 'andres.b@email.com', 'gender' => 'male', 'dob' => '1992-11-30', 'blood' => 'O-', 'skin' => 'normal', 'allergies' => 'None known'],
            ['tenant_idx' => 0, 'name' => 'Lea Salonga', 'email' => 'lea.salonga@email.com', 'gender' => 'female', 'dob' => '1998-07-14', 'blood' => 'A-', 'skin' => 'oily', 'allergies' => 'Aspirin'],
            ['tenant_idx' => 0, 'name' => 'Fernando Poe', 'email' => 'fernando.poe@email.com', 'gender' => 'male', 'dob' => '1975-08-20', 'blood' => 'B-', 'skin' => 'combination', 'allergies' => 'None known'],
            ['tenant_idx' => 0, 'name' => 'Corazon Aquino', 'email' => 'corazon.a@email.com', 'gender' => 'female', 'dob' => '1980-01-25', 'blood' => 'O+', 'skin' => 'dry', 'allergies' => 'Latex'],
            ['tenant_idx' => 0, 'name' => 'Manny Pacquiao Jr.', 'email' => 'manny.p@email.com', 'gender' => 'male', 'dob' => '2000-12-17', 'blood' => 'A+', 'skin' => 'oily', 'allergies' => 'None known'],
            ['tenant_idx' => 0, 'name' => 'Sarah Geronimo', 'email' => 'sarah.g@email.com', 'gender' => 'female', 'dob' => '1996-09-03', 'blood' => 'AB-', 'skin' => 'combination', 'allergies' => 'Shellfish'],
            ['tenant_idx' => 0, 'name' => 'Daniel Padilla', 'email' => 'daniel.p@email.com', 'gender' => 'male', 'dob' => '1999-04-26', 'blood' => 'B+', 'skin' => 'oily', 'allergies' => 'None known'],
            ['tenant_idx' => 0, 'name' => 'Kathryn Bernardo', 'email' => 'kathryn.b@email.com', 'gender' => 'female', 'dob' => '1996-03-26', 'blood' => 'O+', 'skin' => 'sensitive', 'allergies' => 'None known'],
            // DermaPlus patients (8)
            ['tenant_idx' => 1, 'name' => 'Ramon Magsaysay', 'email' => 'ramon.m@email.com', 'gender' => 'male', 'dob' => '1982-08-31', 'blood' => 'A+', 'skin' => 'normal', 'allergies' => 'None known'],
            ['tenant_idx' => 1, 'name' => 'Imelda Santos', 'email' => 'imelda.santos@email.com', 'gender' => 'female', 'dob' => '1987-02-14', 'blood' => 'B+', 'skin' => 'dry', 'allergies' => 'Penicillin'],
            ['tenant_idx' => 1, 'name' => 'Rodrigo Duterte Jr.', 'email' => 'rodrigo.d@email.com', 'gender' => 'male', 'dob' => '1993-03-28', 'blood' => 'O+', 'skin' => 'oily', 'allergies' => 'None known'],
            ['tenant_idx' => 1, 'name' => 'Liza Soberano', 'email' => 'liza.s@email.com', 'gender' => 'female', 'dob' => '1998-01-04', 'blood' => 'AB+', 'skin' => 'combination', 'allergies' => 'None known'],
            ['tenant_idx' => 1, 'name' => 'James Reid', 'email' => 'james.reid@email.com', 'gender' => 'male', 'dob' => '1997-05-11', 'blood' => 'A-', 'skin' => 'sensitive', 'allergies' => 'Ibuprofen'],
            ['tenant_idx' => 1, 'name' => 'Nadine Lustre', 'email' => 'nadine.l@email.com', 'gender' => 'female', 'dob' => '1996-10-31', 'blood' => 'B-', 'skin' => 'normal', 'allergies' => 'None known'],
            ['tenant_idx' => 1, 'name' => 'Enrique Gil', 'email' => 'enrique.g@email.com', 'gender' => 'male', 'dob' => '1994-03-30', 'blood' => 'O+', 'skin' => 'oily', 'allergies' => 'None known'],
            ['tenant_idx' => 1, 'name' => 'Julia Barretto', 'email' => 'julia.b@email.com', 'gender' => 'female', 'dob' => '1997-03-10', 'blood' => 'A+', 'skin' => 'combination', 'allergies' => 'Dust'],
            // Glow & Grace patients (6)
            ['tenant_idx' => 2, 'name' => 'Mark Bautista', 'email' => 'mark.bautista@email.com', 'gender' => 'male', 'dob' => '1988-11-05', 'blood' => 'O+', 'skin' => 'normal', 'allergies' => 'None known'],
            ['tenant_idx' => 2, 'name' => 'Anne Curtis', 'email' => 'anne.c@email.com', 'gender' => 'female', 'dob' => '1995-02-17', 'blood' => 'A+', 'skin' => 'oily', 'allergies' => 'Seafood'],
            ['tenant_idx' => 2, 'name' => 'Alden Richards', 'email' => 'alden.r@email.com', 'gender' => 'male', 'dob' => '1992-01-02', 'blood' => 'B+', 'skin' => 'combination', 'allergies' => 'None known'],
            ['tenant_idx' => 2, 'name' => 'Maine Mendoza', 'email' => 'maine.m@email.com', 'gender' => 'female', 'dob' => '1995-03-03', 'blood' => 'AB+', 'skin' => 'dry', 'allergies' => 'None known'],
            ['tenant_idx' => 2, 'name' => 'Coco Martin', 'email' => 'coco.martin@email.com', 'gender' => 'male', 'dob' => '1981-11-01', 'blood' => 'O-', 'skin' => 'oily', 'allergies' => 'Erythromycin'],
            ['tenant_idx' => 2, 'name' => 'Angel Locsin', 'email' => 'angel.l@email.com', 'gender' => 'female', 'dob' => '1985-04-23', 'blood' => 'A+', 'skin' => 'sensitive', 'allergies' => 'None known'],
            // Luminosa patients (5)
            ['tenant_idx' => 3, 'name' => 'Piolo Pascual', 'email' => 'piolo.p@email.com', 'gender' => 'male', 'dob' => '1977-01-12', 'blood' => 'B+', 'skin' => 'normal', 'allergies' => 'None known'],
            ['tenant_idx' => 3, 'name' => 'Toni Gonzaga', 'email' => 'toni.g@email.com', 'gender' => 'female', 'dob' => '1984-01-20', 'blood' => 'O+', 'skin' => 'combination', 'allergies' => 'None known'],
            ['tenant_idx' => 3, 'name' => 'John Lloyd Cruz', 'email' => 'johnlloyd.c@email.com', 'gender' => 'male', 'dob' => '1983-06-24', 'blood' => 'A+', 'skin' => 'oily', 'allergies' => 'Sulfa'],
            ['tenant_idx' => 3, 'name' => 'Bea Alonzo', 'email' => 'bea.a@email.com', 'gender' => 'female', 'dob' => '1987-10-17', 'blood' => 'AB-', 'skin' => 'dry', 'allergies' => 'None known'],
            ['tenant_idx' => 3, 'name' => 'Dingdong Dantes', 'email' => 'dingdong.d@email.com', 'gender' => 'male', 'dob' => '1980-08-02', 'blood' => 'O+', 'skin' => 'normal', 'allergies' => 'None known'],
            // PureSkin patients (5)
            ['tenant_idx' => 4, 'name' => 'Kim Chiu', 'email' => 'kim.chiu@email.com', 'gender' => 'female', 'dob' => '1990-04-19', 'blood' => 'A+', 'skin' => 'combination', 'allergies' => 'None known'],
            ['tenant_idx' => 4, 'name' => 'Gerald Anderson', 'email' => 'gerald.a@email.com', 'gender' => 'male', 'dob' => '1989-03-07', 'blood' => 'B-', 'skin' => 'oily', 'allergies' => 'None known'],
            ['tenant_idx' => 4, 'name' => 'Maja Salvador', 'email' => 'maja.s@email.com', 'gender' => 'female', 'dob' => '1988-10-05', 'blood' => 'O+', 'skin' => 'sensitive', 'allergies' => 'Latex'],
            ['tenant_idx' => 4, 'name' => 'Joshua Garcia', 'email' => 'joshua.g@email.com', 'gender' => 'male', 'dob' => '1997-11-22', 'blood' => 'AB+', 'skin' => 'normal', 'allergies' => 'None known'],
            ['tenant_idx' => 4, 'name' => 'Janella Salvador', 'email' => 'janella.s@email.com', 'gender' => 'female', 'dob' => '1998-03-30', 'blood' => 'A-', 'skin' => 'dry', 'allergies' => 'Pollen'],
        ];

        $created = [];
        foreach ($patientNames as $p) {
            $td = $tenants[$p['tenant_idx']];
            $tenant = $td['tenant'];

            $user = User::create([
                'tenant_id' => $tenant->id,
                'name' => $p['name'],
                'email' => $p['email'],
                'password' => Hash::make('Patient@123'),
                'user_type' => 'patient',
                'gender' => $p['gender'],
                'date_of_birth' => $p['dob'],
                'phone_number' => '+6393' . rand(10000000, 99999999),
                'email_verified_at' => now(),
                'is_approved' => true,
                'approval_status' => 'approved',
                'status' => 'active',
                'access_level' => 1,
            ]);
            $user->syncRoles(['patient']);

            Patient::create([
                'user_id' => $user->id,
                'blood_type' => $p['blood'],
                'skin_type' => ['type_1', 'type_2', 'type_3', 'type_4', 'type_5', 'type_6'][array_rand(['type_1', 'type_2', 'type_3', 'type_4', 'type_5', 'type_6'])],
                'allergies' => $p['allergies'],
                'emergency_contact_name' => fake()->name(),
                'emergency_contact_phone' => '+6391' . rand(10000000, 99999999),
            ]);

            Address::create([
                'user_id' => $user->id,
                'label' => 'Home',
                'recipient_name' => $p['name'],
                'phone' => $user->phone_number,
                'address_line' => fake()->streetAddress(),
                'city' => ['Makati', 'Quezon City', 'Manila', 'Pasig', 'Taguig', 'Cebu City', 'Davao City'][rand(0, 6)],
                'province' => 'Metro Manila',
                'postal_code' => (string) rand(1000, 9999),
                'country' => 'PH',
                'is_default' => true,
            ]);

            $created[] = $user;
        }

        return $created;
    }

    // ─────────────────────────────────────────────────────────────
    // 8. PRODUCTS
    // ─────────────────────────────────────────────────────────────
    private function createProducts(array $tenants): array
    {
        $productPool = [
            ['name' => 'Gentle Foaming Cleanser', 'cat' => 'cleanser', 'brand' => 'DermaCare', 'price' => 450, 'desc' => 'pH-balanced foaming cleanser for daily use. Removes impurities without stripping moisture.'],
            ['name' => 'Salicylic Acid Cleanser 2%', 'cat' => 'cleanser', 'brand' => 'AcneClear', 'price' => 580, 'desc' => 'BHA cleanser targeting acne-prone skin. Unclogs pores and reduces breakouts.'],
            ['name' => 'Hyaluronic Acid Moisturizer', 'cat' => 'moisturizer', 'brand' => 'HydraGlow', 'price' => 890, 'desc' => 'Multi-weight hyaluronic acid for deep hydration. Plumps and smooths fine lines.'],
            ['name' => 'Ceramide Barrier Repair Cream', 'cat' => 'moisturizer', 'brand' => 'SkinShield', 'price' => 1050, 'desc' => 'Triple ceramide complex to rebuild and strengthen the skin barrier.'],
            ['name' => 'SPF 50+ PA++++ Daily Sunscreen', 'cat' => 'sunscreen', 'brand' => 'SunGuard', 'price' => 680, 'desc' => 'Broad spectrum UVA/UVB protection with lightweight finish. No white cast.'],
            ['name' => 'Tinted Mineral Sunscreen SPF 45', 'cat' => 'sunscreen', 'brand' => 'SunGuard', 'price' => 780, 'desc' => 'Zinc oxide tinted sunscreen. Perfect for everyday wear with natural coverage.'],
            ['name' => 'Vitamin C 15% Brightening Serum', 'cat' => 'serum', 'brand' => 'BrightSkin', 'price' => 1580, 'desc' => 'L-ascorbic acid serum for hyperpigmentation. Brightens and evens skin tone.'],
            ['name' => 'Niacinamide 10% + Zinc Serum', 'cat' => 'serum', 'brand' => 'PoreRefine', 'price' => 1250, 'desc' => 'Oil-control serum that minimizes pores and regulates sebum production.'],
            ['name' => 'Retinol 0.5% Night Serum', 'cat' => 'serum', 'brand' => 'AgeLess', 'price' => 1890, 'desc' => 'Anti-aging retinol serum for wrinkles and fine lines. Start slow, build up.'],
            ['name' => 'Azelaic Acid 15% Cream', 'cat' => 'treatment', 'brand' => 'AcneClear', 'price' => 720, 'desc' => 'Treats acne, rosacea, and hyperpigmentation. Gentle yet effective.'],
            ['name' => 'Benzoyl Peroxide 2.5% Gel', 'cat' => 'treatment', 'brand' => 'AcneClear', 'price' => 380, 'desc' => 'Spot treatment for inflammatory acne. Low concentration minimizes irritation.'],
            ['name' => 'Centella Asiatica Recovery Gel', 'cat' => 'treatment', 'brand' => 'SkinShield', 'price' => 620, 'desc' => 'Soothing gel for post-procedure recovery. Accelerates healing and reduces redness.'],
        ];

        $all = [];
        foreach ($tenants as $td) {
            $tenant = $td['tenant'];
            foreach ($td['clinics'] as $clinic) {
                $count = rand(6, 10);
                $indices = array_rand($productPool, min($count, count($productPool)));
                if (!is_array($indices)) $indices = [$indices];

                foreach ($indices as $idx) {
                    $p = $productPool[$idx];
                    $all[] = Product::create([
                        'tenant_id' => $tenant->id,
                        'clinic_id' => $clinic->id,
                        'name' => $p['name'],
                        'slug' => Str::slug($p['name']) . '-' . Str::random(5),
                        'description' => $p['desc'],
                        'category' => $p['cat'],
                        'brand' => $p['brand'],
                        'price' => $p['price'],
                        'sku' => 'SKU-' . strtoupper(Str::random(8)),
                        'stock_quantity' => rand(15, 300),
                        'low_stock_threshold' => 10,
                        'is_active' => true,
                        'is_featured' => rand(0, 3) === 0,
                    ]);
                }
            }
        }
        return $all;
    }

    // ─────────────────────────────────────────────────────────────
    // 8b. SERVICES
    // ─────────────────────────────────────────────────────────────
    private function createServices(array $tenants): array
    {
        $servicePool = [
            ['name' => 'General Dermatology Consultation', 'cat' => 'consultation', 'price' => 800, 'dur' => 30],
            ['name' => 'Acne Treatment Program', 'cat' => 'consultation', 'price' => 1200, 'dur' => 45],
            ['name' => 'Diamond Peel Facial', 'cat' => 'facial', 'price' => 2000, 'dur' => 45],
            ['name' => 'Hydrafacial Classic', 'cat' => 'facial', 'price' => 3500, 'dur' => 60],
            ['name' => 'Chemical Peel - Glycolic', 'cat' => 'facial', 'price' => 2800, 'dur' => 45],
            ['name' => 'Laser Hair Removal - Small Area', 'cat' => 'laser', 'price' => 1500, 'dur' => 30],
            ['name' => 'Laser Hair Removal - Full Legs', 'cat' => 'laser', 'price' => 8000, 'dur' => 90],
            ['name' => 'IPL Photofacial', 'cat' => 'laser', 'price' => 5000, 'dur' => 45],
            ['name' => 'Microneedling with PRP', 'cat' => 'scar', 'price' => 6000, 'dur' => 75],
            ['name' => 'Botox - Forehead Lines', 'cat' => 'injectable', 'price' => 8000, 'dur' => 30],
            ['name' => 'Dermal Filler - Lips', 'cat' => 'injectable', 'price' => 15000, 'dur' => 45],
            ['name' => 'Mole/Wart Removal', 'cat' => 'removal', 'price' => 1500, 'dur' => 20],
        ];

        $all = [];
        foreach ($tenants as $td) {
            $tenant = $td['tenant'];
            foreach ($td['clinics'] as $clinic) {
                $count = rand(5, 8);
                $indices = array_rand($servicePool, min($count, count($servicePool)));
                if (!is_array($indices)) $indices = [$indices];

                foreach ($indices as $idx) {
                    $s = $servicePool[$idx];
                    $service = Service::create([
                        'tenant_id' => $tenant->id,
                        'clinic_id' => $clinic->id,
                        'name' => $s['name'],
                        'slug' => Str::slug($s['name']) . '-' . Str::random(5),
                        'description' => 'Professional dermatology service performed by certified specialists.',
                        'category' => $s['cat'],
                        'price' => $s['price'],
                        'duration_minutes' => $s['dur'],
                        'is_active' => true,
                        'is_featured' => rand(0, 4) === 0,
                        'requires_consultation' => in_array($s['cat'], ['laser', 'injectable', 'scar']),
                        'max_daily_slots' => rand(5, 15),
                    ]);

                    // Add service schedules (Mon-Sat)
                    for ($day = 1; $day <= 6; $day++) {
                        ServiceSchedule::create([
                            'service_id' => $service->id,
                            'day_of_week' => $day,
                            'start_time' => '08:00:00',
                            'end_time' => $day === 6 ? '12:00:00' : '17:00:00',
                            'slot_duration_minutes' => $s['dur'],
                            'max_appointments_per_slot' => 1,
                            'is_active' => true,
                        ]);
                    }

                    $all[] = $service;
                }
            }
        }
        return $all;
    }

    // ─────────────────────────────────────────────────────────────
    // 9. DERMATOLOGIST SCHEDULES
    // ─────────────────────────────────────────────────────────────
    private function createSchedules(array $dermatologists): void
    {
        foreach ($dermatologists as $derma) {
            for ($day = 1; $day <= 5; $day++) {
                DermatologistSchedule::firstOrCreate(
                    ['dermatologist_id' => $derma->id, 'day_of_week' => $day],
                    ['start_time' => '09:00:00', 'end_time' => '17:00:00', 'slot_duration_minutes' => 30, 'max_consultations_per_slot' => 1, 'is_active' => true]
                );
            }
            if (rand(0, 1)) {
                DermatologistSchedule::firstOrCreate(
                    ['dermatologist_id' => $derma->id, 'day_of_week' => 6],
                    ['start_time' => '09:00:00', 'end_time' => '12:00:00', 'slot_duration_minutes' => 30, 'max_consultations_per_slot' => 1, 'is_active' => true]
                );
            }
        }
    }

    // ─────────────────────────────────────────────────────────────
    // 10. CONSULTATIONS WITH DIAGNOSES
    // ─────────────────────────────────────────────────────────────
    private function createConsultations(array $tenants, array $patients, array $dermatologists): void
    {
        $complaints = [
            'Persistent acne breakouts on cheeks and forehead',
            'Dry, itchy red patches on elbows and knees',
            'Suspicious mole that changed color recently',
            'Dark spots and melasma on both cheeks',
            'Significant hair loss and thinning at the crown',
            'Severe eczema flare-up on hands',
            'Psoriasis plaques spreading to new areas',
            'Rosacea with persistent facial redness',
            'Fungal infection between toes',
            'Contact dermatitis after using new skincare product',
            'White patches on arms (possible vitiligo)',
            'Cystic acne along jawline and chin',
        ];

        $conditions = [
            ['name' => 'Acne Vulgaris', 'severity' => 'moderate', 'rec' => 'Topical retinoid + benzoyl peroxide. Follow up in 6 weeks.'],
            ['name' => 'Atopic Dermatitis', 'severity' => 'mild', 'rec' => 'Emollients twice daily. Topical corticosteroid for flares.'],
            ['name' => 'Melanocytic Nevus', 'severity' => 'mild', 'rec' => 'Monitoring recommended. Return if changes observed.'],
            ['name' => 'Melasma', 'severity' => 'moderate', 'rec' => 'Sunscreen SPF 50 daily. Hydroquinone 4% cream. Avoid sun exposure.'],
            ['name' => 'Androgenetic Alopecia', 'severity' => 'moderate', 'rec' => 'Minoxidil 5% topical solution. Consider finasteride.'],
            ['name' => 'Psoriasis', 'severity' => 'severe', 'rec' => 'Topical corticosteroid + vitamin D analog. Consider phototherapy.'],
            ['name' => 'Rosacea', 'severity' => 'moderate', 'rec' => 'Metronidazole gel. Avoid triggers (alcohol, spicy food, sun).'],
            ['name' => 'Tinea Pedis', 'severity' => 'mild', 'rec' => 'Antifungal cream for 4 weeks. Keep feet dry.'],
        ];

        foreach ($tenants as $td) {
            $tenant = $td['tenant'];
            $clinics = $td['clinics'];
            $tenantPatients = array_filter($patients, fn($p) => $p->tenant_id === $tenant->id);
            $tenantDermas = array_filter($dermatologists, fn($d) => $d->tenant_id === $tenant->id);

            if (empty($tenantPatients) || empty($tenantDermas)) continue;
            $tenantPatients = array_values($tenantPatients);
            $tenantDermas = array_values($tenantDermas);

            for ($i = 0; $i < rand(8, 20); $i++) {
                $patient = $tenantPatients[array_rand($tenantPatients)];
                $derma = $tenantDermas[array_rand($tenantDermas)];
                $clinic = $clinics[array_rand($clinics)];
                $statuses = ['pending', 'assigned', 'in_progress', 'completed', 'completed', 'completed'];
                $status = $statuses[array_rand($statuses)];
                $complaint = $complaints[array_rand($complaints)];

                $consultation = Consultation::create([
                    'tenant_id' => $tenant->id,
                    'clinic_id' => $clinic->id,
                    'patient_id' => $patient->id,
                    'dermatologist_id' => $status !== 'pending' ? $derma->id : null,
                    'consultation_number' => Consultation::generateConsultationNumber(),
                    'chief_complaint' => $complaint,
                    'symptoms' => $complaint,
                    'status' => $status,
                    'type' => ['online_chat', 'online_video', 'in_person'][rand(0, 2)],
                    'scheduled_at' => $status === 'completed' ? now()->subDays(rand(1, 60)) : now()->addDays(rand(1, 14)),
                    'consultation_fee' => $derma->dermatologistProfile->consultation_fee ?? 1000,
                    'is_paid' => $status === 'completed',
                    'paid_at' => $status === 'completed' ? now()->subDays(rand(1, 60)) : null,
                    'payment_method' => $status === 'completed' ? ['gcash', 'card', 'cash'][rand(0, 2)] : null,
                ]);

                // Add consultation messages for active/completed consultations
                if (in_array($status, ['in_progress', 'completed'])) {
                    ConsultationMessage::create([
                        'consultation_id' => $consultation->id,
                        'sender_id' => $patient->id,
                        'sender_type' => 'patient',
                        'message_type' => 'text',
                        'message' => "Hello Doctor, I've been experiencing {$complaint} for about 2 weeks now.",
                        'is_read' => true,
                        'read_at' => now()->subDays(rand(1, 30)),
                    ]);
                    ConsultationMessage::create([
                        'consultation_id' => $consultation->id,
                        'sender_id' => $derma->id,
                        'sender_type' => 'dermatologist',
                        'message_type' => 'text',
                        'message' => "Thank you for reaching out. I'll review your case carefully. Could you also share photos of the affected area?",
                        'is_read' => $status === 'completed',
                        'read_at' => $status === 'completed' ? now()->subDays(rand(1, 28)) : null,
                    ]);
                }

                // Add diagnosis for completed consultations
                if ($status === 'completed') {
                    $cond = $conditions[array_rand($conditions)];
                    $diagnosis = Diagnosis::create([
                        'consultation_id' => $consultation->id,
                        'dermatologist_id' => $derma->id,
                        'condition_name' => $cond['name'],
                        'severity' => $cond['severity'],
                        'description' => "Patient presents with symptoms consistent with {$cond['name']}.",
                        'recommendations' => $cond['rec'],
                        'follow_up_date' => now()->addWeeks(rand(2, 8))->format('Y-m-d'),
                    ]);

                    // Add prescription for some
                    if (rand(0, 1)) {
                        $prescription = Prescription::create([
                            'diagnosis_id' => $diagnosis->id,
                            'notes' => 'Follow dosage instructions. Return if symptoms worsen.',
                            'valid_until' => now()->addMonths(3),
                        ]);
                        PrescriptionItem::create([
                            'prescription_id' => $prescription->id,
                            'medication_name' => ['Tretinoin 0.025% Cream', 'Clindamycin 1% Gel', 'Hydrocortisone 1% Cream', 'Ketoconazole 2% Shampoo', 'Metronidazole 0.75% Gel'][rand(0, 4)],
                            'dosage' => ['Apply thin layer', 'Apply to affected area', 'Use as directed'][rand(0, 2)],
                            'frequency' => ['Once daily at bedtime', 'Twice daily', 'Every 8 hours'][rand(0, 2)],
                            'duration' => ['4 weeks', '6 weeks', '8 weeks', '3 months'][rand(0, 3)],
                            'instructions' => 'Apply after cleansing. Avoid sun exposure. Use sunscreen.',
                            'type' => 'topical',
                            'quantity' => rand(1, 3),
                            'order' => 1,
                        ]);
                    }

                    // Add rating for some completed
                    if (rand(0, 1)) {
                        $consultation->update([
                            'rating' => rand(3, 5),
                            'review' => ['Excellent doctor! Very thorough.', 'Great consultation experience.', 'Very professional and knowledgeable.', 'Helped me understand my condition well.', 'Highly recommend!'][rand(0, 4)],
                            'reviewed_at' => now()->subDays(rand(1, 30)),
                        ]);
                    }
                }
            }
        }
    }

    // ─────────────────────────────────────────────────────────────
    // 11. APPOINTMENTS
    // ─────────────────────────────────────────────────────────────
    private function createAppointments(array $tenants, array $patients, array $services): void
    {
        foreach ($tenants as $td) {
            $tenant = $td['tenant'];
            $tenantPatients = array_values(array_filter($patients, fn($p) => $p->tenant_id === $tenant->id));
            $tenantServices = array_values(array_filter($services, fn($s) => $s->tenant_id === $tenant->id));
            if (empty($tenantPatients) || empty($tenantServices)) continue;

            for ($i = 0; $i < rand(5, 15); $i++) {
                $patient = $tenantPatients[array_rand($tenantPatients)];
                $service = $tenantServices[array_rand($tenantServices)];
                $statuses = ['pending', 'confirmed', 'confirmed', 'completed', 'completed', 'cancelled'];
                $status = $statuses[array_rand($statuses)];
                $time = ['08:00', '09:00', '10:00', '11:00', '13:00', '14:00', '15:00', '16:00'][rand(0, 7)];

                Appointment::create([
                    'tenant_id' => $tenant->id,
                    'clinic_id' => $service->clinic_id,
                    'patient_id' => $patient->id,
                    'service_id' => $service->id,
                    'appointment_number' => 'APT-' . now()->format('Ymd') . '-' . strtoupper(Str::random(4)),
                    'appointment_date' => $status === 'completed' ? now()->subDays(rand(1, 45))->format('Y-m-d') : now()->addDays(rand(1, 30))->format('Y-m-d'),
                    'appointment_time' => $time,
                    'duration_minutes' => $service->duration_minutes,
                    'service_price' => $service->price,
                    'total_amount' => $service->price,
                    'status' => $status,
                    'payment_status' => $status === 'completed' ? 'paid' : ($status === 'confirmed' ? ['paid', 'unpaid'][rand(0, 1)] : 'unpaid'),
                    'payment_method' => $status === 'completed' ? ['gcash', 'card', 'cash'][rand(0, 2)] : null,
                    'patient_notes' => rand(0, 1) ? 'First time trying this service.' : null,
                    'cancellation_reason' => $status === 'cancelled' ? ['Schedule conflict', 'Feeling unwell', 'Personal reasons'][rand(0, 2)] : null,
                    'cancelled_at' => $status === 'cancelled' ? now()->subDays(rand(1, 10)) : null,
                ]);
            }
        }
    }

    // ─────────────────────────────────────────────────────────────
    // 12. ORDERS
    // ─────────────────────────────────────────────────────────────
    private function createOrders(array $tenants, array $patients, array $products): void
    {
        foreach ($tenants as $td) {
            $tenant = $td['tenant'];
            $tenantPatients = array_values(array_filter($patients, fn($p) => $p->tenant_id === $tenant->id));
            $tenantProducts = array_values(array_filter($products, fn($p) => $p->tenant_id === $tenant->id));
            if (empty($tenantPatients) || empty($tenantProducts)) continue;

            for ($i = 0; $i < rand(5, 12); $i++) {
                $patient = $tenantPatients[array_rand($tenantPatients)];
                $product = $tenantProducts[array_rand($tenantProducts)];
                $statuses = ['pending', 'confirmed', 'processing', 'shipped', 'delivered', 'delivered', 'cancelled'];
                $status = $statuses[array_rand($statuses)];
                $qty = rand(1, 4);
                $subtotal = $product->price * $qty;

                $order = Order::create([
                    'tenant_id' => $tenant->id,
                    'clinic_id' => $product->clinic_id,
                    'user_id' => $patient->id,
                    'order_number' => 'ORD-' . strtoupper(Str::random(10)),
                    'subtotal' => $subtotal,
                    'shipping_fee' => 150,
                    'total_amount' => $subtotal + 150,
                    'status' => $status,
                    'payment_status' => in_array($status, ['delivered', 'completed', 'shipped']) ? 'paid' : ($status === 'cancelled' ? 'refunded' : 'unpaid'),
                    'payment_method' => ['gcash', 'card', 'cash', 'bank_transfer'][rand(0, 3)],
                    'shipping_address' => fake()->streetAddress(),
                    'shipping_city' => ['Makati', 'Quezon City', 'Manila', 'Pasig'][rand(0, 3)],
                    'shipping_province' => 'Metro Manila',
                    'shipping_postal_code' => (string) rand(1000, 1999),
                    'shipping_phone' => $patient->phone_number,
                    'tracking_number' => in_array($status, ['shipped', 'delivered']) ? 'TRK' . strtoupper(Str::random(12)) : null,
                    'cancellation_reason' => $status === 'cancelled' ? 'Changed my mind about the order' : null,
                ]);

                OrderItem::create([
                    'order_id' => $order->id,
                    'product_id' => $product->id,
                    'product_name' => $product->name,
                    'product_sku' => $product->sku,
                    'quantity' => $qty,
                    'unit_price' => $product->price,
                    'total_price' => $subtotal,
                ]);

                // Add second item sometimes
                if (rand(0, 2) === 0 && count($tenantProducts) > 1) {
                    $product2 = $tenantProducts[array_rand($tenantProducts)];
                    if ($product2->id !== $product->id) {
                        $qty2 = rand(1, 2);
                        OrderItem::create([
                            'order_id' => $order->id,
                            'product_id' => $product2->id,
                            'product_name' => $product2->name,
                            'product_sku' => $product2->sku,
                            'quantity' => $qty2,
                            'unit_price' => $product2->price,
                            'total_price' => $product2->price * $qty2,
                        ]);
                        $order->update([
                            'subtotal' => $subtotal + ($product2->price * $qty2),
                            'total_amount' => $subtotal + ($product2->price * $qty2) + 150,
                        ]);
                    }
                }
            }
        }
    }

    // ─────────────────────────────────────────────────────────────
    // 13. CRM DATA
    // ─────────────────────────────────────────────────────────────
    private function createCrmData(array $tenants, array $patients, array $owners, array $clinicAdmins): void
    {
        $tagPool = [
            ['name' => 'VIP', 'color' => '#FFD700'],
            ['name' => 'Loyal Customer', 'color' => '#4CAF50'],
            ['name' => 'New Patient', 'color' => '#2196F3'],
            ['name' => 'Acne Prone', 'color' => '#FF5722'],
            ['name' => 'Anti-Aging', 'color' => '#9C27B0'],
            ['name' => 'Sensitive Skin', 'color' => '#FF9800'],
            ['name' => 'Follow-Up Required', 'color' => '#F44336'],
            ['name' => 'Product Buyer', 'color' => '#00BCD4'],
        ];

        foreach ($tenants as $td) {
            $tenant = $td['tenant'];
            $tenantPatients = array_values(array_filter($patients, fn($p) => $p->tenant_id === $tenant->id));
            if (empty($tenantPatients)) continue;

            $owner = $owners[$tenant->id] ?? null;

            // Create tags
            $tags = [];
            foreach ($tagPool as $t) {
                $tags[] = CrmTag::create([
                    'tenant_id' => $tenant->id,
                    'name' => $t['name'],
                    'color' => $t['color'],
                ]);
            }

            // Create CRM customers from patients
            foreach ($tenantPatients as $idx => $pat) {
                $nameParts = explode(' ', $pat->name);
                $customer = CrmCustomer::firstOrCreate(
                    ['tenant_id' => $tenant->id, 'user_id' => $pat->id],
                    [
                    'first_name' => $nameParts[0],
                    'last_name' => end($nameParts),
                    'email' => $pat->email,
                    'phone' => $pat->phone_number,
                    'source' => ['walk_in', 'online', 'referral', 'social_media'][rand(0, 3)],
                    'status' => 'active',
                    'segment' => $idx < 2 ? 'vip' : ($idx < 5 ? 'regular' : 'new'),
                    'lifetime_value' => rand(500, 50000),
                    'total_orders' => rand(0, 10),
                    'total_consultations' => rand(1, 8),
                    'total_appointments' => rand(0, 6),
                    'last_interaction_at' => now()->subDays(rand(1, 60)),
                ]);

                // Attach random tags
                $customer->tags()->attach(collect($tags)->random(rand(1, 3))->pluck('id'));

                // CRM interactions
                for ($j = 0; $j < rand(1, 4); $j++) {
                    CrmInteraction::create([
                        'tenant_id' => $tenant->id,
                        'customer_id' => $customer->id,
                        'user_id' => $owner ? $owner->id : $pat->id,
                        'type' => ['call', 'email', 'order', 'appointment', 'consultation', 'note'][rand(0, 5)],
                        'subject' => ['Follow-up call', 'Product inquiry', 'Appointment reminder', 'Treatment update', 'Satisfaction check'][rand(0, 4)],
                        'notes' => 'Interaction logged by staff.',
                        'interaction_date' => now()->subDays(rand(1, 90)),
                    ]);
                }
            }

            // CRM tasks
            if ($owner) {
                $customers = CrmCustomer::where('tenant_id', $tenant->id)->take(5)->get();
                foreach ($customers as $customer) {
                    if (rand(0, 1)) {
                        CrmTask::create([
                            'tenant_id' => $tenant->id,
                            'customer_id' => $customer->id,
                            'assigned_to' => $owner->id,
                            'title' => ['Call for follow-up', 'Send treatment plan', 'Schedule next appointment', 'Product recommendation', 'Check satisfaction'][rand(0, 4)],
                            'description' => 'Automated CRM follow-up task.',
                            'due_date' => now()->addDays(rand(1, 14)),
                            'priority' => ['low', 'medium', 'high'][rand(0, 2)],
                            'status' => ['pending', 'in_progress', 'completed'][rand(0, 2)],
                            'completed_at' => rand(0, 1) ? now()->subDays(rand(1, 5)) : null,
                        ]);
                    }
                }
            }

            // CRM Conversations (support chats)
            $subjects = ['Order not received yet', 'Question about product ingredients', 'Need to reschedule appointment', 'Skin reacting to prescribed cream', 'Refund request for cancelled order', 'How to use prescribed medication'];
            foreach (array_slice($tenantPatients, 0, min(4, count($tenantPatients))) as $pat) {
                $subject = $subjects[array_rand($subjects)];
                $convStatus = ['open', 'awaiting_staff', 'awaiting_patient', 'resolved', 'closed'][rand(0, 4)];

                $conversation = CrmConversation::create([
                    'tenant_id' => $tenant->id,
                    'user_id' => $pat->id,
                    'assigned_to' => $owner ? $owner->id : null,
                    'subject' => $subject,
                    'category' => ['general', 'order', 'consultation', 'product', 'billing'][rand(0, 4)],
                    'status' => $convStatus,
                    'priority' => ['low', 'normal', 'high'][rand(0, 2)],
                    'last_message_at' => now()->subHours(rand(1, 72)),
                ]);

                CrmMessage::create([
                    'conversation_id' => $conversation->id,
                    'sender_id' => $pat->id,
                    'sender_type' => 'patient',
                    'message_type' => 'text',
                    'message' => "Hi, I need help with: {$subject}",
                    'is_read' => true,
                    'read_at' => now()->subHours(rand(1, 48)),
                ]);

                if ($owner && in_array($convStatus, ['awaiting_patient', 'resolved', 'closed'])) {
                    CrmMessage::create([
                        'conversation_id' => $conversation->id,
                        'sender_id' => $owner->id,
                        'sender_type' => 'staff',
                        'message_type' => 'text',
                        'message' => "Hello! Thank you for reaching out. Let me help you with that. I'll look into this right away.",
                        'is_read' => $convStatus !== 'awaiting_patient',
                    ]);
                }
            }
        }
    }

    // ─────────────────────────────────────────────────────────────
    // 14. SCM DATA
    // ─────────────────────────────────────────────────────────────
    private function createScmData(array $tenants, array $products, array $owners, array $clinicAdmins): void
    {
        $supplierPool = [
            ['name' => 'PharmaDerma Supply Co.', 'contact' => 'Carlos Reyes', 'email' => 'sales@pharmaderma.ph', 'terms' => 'Net 30', 'lead' => 7],
            ['name' => 'SkinCare Distributors Inc.', 'contact' => 'Maria Lim', 'email' => 'orders@skincaredist.ph', 'terms' => 'Net 15', 'lead' => 5],
            ['name' => 'Metro Beauty Supplies', 'contact' => 'John Santos', 'email' => 'supply@metrobeauty.ph', 'terms' => 'COD', 'lead' => 3],
            ['name' => 'Derma Equipment PH', 'contact' => 'Angela Torres', 'email' => 'sales@dermaequip.ph', 'terms' => 'Net 60', 'lead' => 14],
            ['name' => 'Asia Pacific Cosmeceuticals', 'contact' => 'Kenneth Go', 'email' => 'apac@cosmeceuticals.ph', 'terms' => 'Net 30', 'lead' => 10],
        ];

        foreach ($tenants as $td) {
            $tenant = $td['tenant'];
            $owner = $owners[$tenant->id] ?? null;
            $tenantProducts = array_values(array_filter($products, fn($p) => $p->tenant_id === $tenant->id));
            if (empty($tenantProducts) || !$owner) continue;

            // Create suppliers
            $suppliers = [];
            $count = rand(2, 4);
            foreach (array_slice($supplierPool, 0, $count) as $s) {
                $suppliers[] = ScmSupplier::create([
                    'tenant_id' => $tenant->id,
                    'name' => $s['name'],
                    'code' => 'SUP-' . strtoupper(Str::random(4)),
                    'contact_person' => $s['contact'],
                    'email' => $s['email'],
                    'phone' => '+632' . rand(10000000, 99999999),
                    'address' => fake()->streetAddress(),
                    'city' => 'Makati',
                    'province' => 'Metro Manila',
                    'payment_terms' => $s['terms'],
                    'lead_time_days' => $s['lead'],
                    'rating' => rand(30, 50) / 10.0,
                    'is_active' => true,
                ]);
            }

            // Create purchase orders
            for ($i = 0; $i < rand(3, 6); $i++) {
                $supplier = $suppliers[array_rand($suppliers)];
                $clinic = $td['clinics'][array_rand($td['clinics'])];
                $poStatuses = ['draft', 'submitted', 'approved', 'received', 'received'];
                $poStatus = $poStatuses[array_rand($poStatuses)];

                $po = ScmPurchaseOrder::create([
                    'tenant_id' => $tenant->id,
                    'po_number' => 'PO-' . now()->format('Ym') . '-' . strtoupper(Str::random(4)),
                    'supplier_id' => $supplier->id,
                    'clinic_id' => $clinic->id,
                    'status' => $poStatus,
                    'order_date' => now()->subDays(rand(5, 60)),
                    'expected_delivery_date' => now()->subDays(rand(-10, 30)),
                    'received_date' => $poStatus === 'received' ? now()->subDays(rand(1, 20)) : null,
                    'created_by' => $owner->id,
                    'approved_by' => in_array($poStatus, ['approved', 'received']) ? $owner->id : null,
                    'approved_at' => in_array($poStatus, ['approved', 'received']) ? now()->subDays(rand(3, 50)) : null,
                    'notes' => rand(0, 1) ? 'Regular restock order' : null,
                ]);

                // Add PO items
                $totalAmount = 0;
                $itemCount = rand(1, 3);
                for ($j = 0; $j < $itemCount; $j++) {
                    $product = $tenantProducts[array_rand($tenantProducts)];
                    $qty = rand(10, 100);
                    $unitCost = round($product->price * 0.6, 2); // 60% of retail = wholesale
                    $itemTotal = $qty * $unitCost;
                    $totalAmount += $itemTotal;

                    ScmPurchaseOrderItem::create([
                        'purchase_order_id' => $po->id,
                        'product_id' => $product->id,
                        'quantity_ordered' => $qty,
                        'quantity_received' => $poStatus === 'received' ? $qty : 0,
                        'unit_cost' => $unitCost,
                        'total_cost' => $itemTotal,
                    ]);

                    // Stock movement for received POs
                    if ($poStatus === 'received') {
                        ScmStockMovement::create([
                            'tenant_id' => $tenant->id,
                            'product_id' => $product->id,
                            'clinic_id' => $clinic->id,
                            'movement_type' => 'received',
                            'quantity' => $qty,
                            'quantity_before' => $product->stock_quantity,
                            'quantity_after' => $product->stock_quantity + $qty,
                            'reference_type' => ScmPurchaseOrder::class,
                            'reference_id' => $po->id,
                            'reason' => 'PO received: ' . $po->po_number,
                            'performed_by' => $owner->id,
                        ]);
                    }
                }

                $po->update([
                    'subtotal' => $totalAmount,
                    'tax_type' => ScmPurchaseOrder::TAX_VAT_12,
                    'tax_amount' => round($totalAmount * 0.12, 2),
                    'total_amount' => round($totalAmount * 1.12, 2),
                ]);
            }
        }
    }

    // ─────────────────────────────────────────────────────────────
    // 15. HR DATA
    // ─────────────────────────────────────────────────────────────
    private function createHrData(array $tenants, array $owners, array $clinicAdmins, array $staffMembers, array $dermatologists): void
    {
        foreach ($tenants as $td) {
            $tenant = $td['tenant'];
            $owner = $owners[$tenant->id] ?? null;
            if (!$owner) continue;

            // Get all tenant employees (owner + admins + staff + dermatologists)
            $tenantStaff = array_values(array_filter($staffMembers, fn($s) => $s->tenant_id === $tenant->id));
            $tenantDermas = array_values(array_filter($dermatologists, fn($d) => $d->tenant_id === $tenant->id));
            $allEmployeeUsers = array_merge([$owner], $tenantStaff, $tenantDermas);

            // Find or create departments
            $deptClinical = HrDepartment::where('tenant_id', $tenant->id)->where('code', 'CLINICAL')->first();
            $deptAdmin = HrDepartment::where('tenant_id', $tenant->id)->where('code', 'ADMIN')->first();

            if (!$deptClinical) {
                $deptClinical = HrDepartment::create([
                    'tenant_id' => $tenant->id,
                    'clinic_id' => $td['clinics'][0]->id,
                    'name' => 'Clinical Services',
                    'code' => 'CLINICAL',
                    'description' => 'Dermatology and medical services department',
                    'is_active' => true,
                ]);
            }
            if (!$deptAdmin) {
                $deptAdmin = HrDepartment::create([
                    'tenant_id' => $tenant->id,
                    'clinic_id' => $td['clinics'][0]->id,
                    'name' => 'Administration',
                    'code' => 'ADMIN',
                    'description' => 'Administrative and operations department',
                    'is_active' => true,
                ]);
            }

            // Find or create positions
            $posOwner = HrPosition::where('tenant_id', $tenant->id)->where('code', 'OWNER')->first();
            $posDerma = HrPosition::where('tenant_id', $tenant->id)->where('code', 'DERMA')->first();
            $posStaff = HrPosition::where('tenant_id', $tenant->id)->where('code', 'STAFF')->first();

            if (!$posOwner) {
                $posOwner = HrPosition::create(['tenant_id' => $tenant->id, 'department_id' => $deptAdmin->id, 'title' => 'Clinic Director', 'code' => 'OWNER', 'is_active' => true]);
            }
            if (!$posDerma) {
                $posDerma = HrPosition::create(['tenant_id' => $tenant->id, 'department_id' => $deptClinical->id, 'title' => 'Dermatologist', 'code' => 'DERMA', 'is_active' => true]);
            }
            if (!$posStaff) {
                $posStaff = HrPosition::create(['tenant_id' => $tenant->id, 'department_id' => $deptAdmin->id, 'title' => 'Clinic Staff', 'code' => 'STAFF', 'is_active' => true]);
            }

            // Create salary components if none exist
            if (HrSalaryComponent::where('tenant_id', $tenant->id)->count() === 0) {
                $components = [
                    ['name' => 'Rice Subsidy', 'code' => 'RICE', 'type' => 'earning', 'category' => 'allowance', 'is_taxable' => false, 'computation_type' => 'fixed', 'default_amount' => 2000],
                    ['name' => 'Transportation Allowance', 'code' => 'TRANSPO', 'type' => 'earning', 'category' => 'allowance', 'is_taxable' => false, 'computation_type' => 'fixed', 'default_amount' => 1500],
                    ['name' => 'SSS Contribution', 'code' => 'SSS', 'type' => 'deduction', 'category' => 'government', 'is_taxable' => false, 'is_mandatory' => true, 'computation_type' => 'percentage', 'percentage_value' => 0.045, 'percentage_base' => 'basic_salary'],
                    ['name' => 'PhilHealth', 'code' => 'PHILHEALTH', 'type' => 'deduction', 'category' => 'government', 'is_taxable' => false, 'is_mandatory' => true, 'computation_type' => 'percentage', 'percentage_value' => 0.025, 'percentage_base' => 'basic_salary'],
                    ['name' => 'Pag-IBIG', 'code' => 'PAGIBIG', 'type' => 'deduction', 'category' => 'government', 'is_taxable' => false, 'is_mandatory' => true, 'computation_type' => 'fixed', 'default_amount' => 200],
                    ['name' => 'Withholding Tax', 'code' => 'WTAX', 'type' => 'deduction', 'category' => 'tax', 'is_taxable' => false, 'is_mandatory' => true, 'computation_type' => 'percentage', 'percentage_value' => 0.10, 'percentage_base' => 'basic_salary'],
                ];
                foreach ($components as $sortIdx => $c) {
                    HrSalaryComponent::create(array_merge($c, [
                        'tenant_id' => $tenant->id,
                        'sort_order' => $sortIdx + 1,
                        'is_active' => true,
                        'is_mandatory' => $c['is_mandatory'] ?? false,
                    ]));
                }
            }

            // Create employee records
            $empNumber = 1;
            foreach ($allEmployeeUsers as $eu) {
                if (HrEmployee::where('user_id', $eu->id)->exists()) continue;

                $isDerma = $eu->user_type === 'dermatologist';
                $isOwner = $eu->id === $owner->id;
                $salary = $isOwner ? rand(60000, 80000) : ($isDerma ? rand(40000, 60000) : rand(15000, 25000));

                $emp = HrEmployee::create([
                    'tenant_id' => $tenant->id,
                    'user_id' => $eu->id,
                    'employee_number' => 'EMP-' . str_pad($empNumber++, 4, '0', STR_PAD_LEFT),
                    'department_id' => $isDerma ? $deptClinical->id : $deptAdmin->id,
                    'position_id' => $isOwner ? $posOwner->id : ($isDerma ? $posDerma->id : $posStaff->id),
                    'employment_type' => 'full_time',
                    'employment_status' => 'active',
                    'date_hired' => now()->subMonths(rand(6, 36))->format('Y-m-d'),
                    'date_regularized' => now()->subMonths(rand(1, 30))->format('Y-m-d'),
                    'basic_salary' => $salary,
                    'pay_frequency' => 'semi_monthly',
                    'sss_number' => sprintf('%02d-%07d-%01d', rand(1, 34), rand(1000000, 9999999), rand(0, 9)),
                    'philhealth_number' => sprintf('%02d-%09d-%01d', rand(1, 20), rand(100000000, 999999999), rand(0, 9)),
                    'pagibig_number' => sprintf('%04d-%04d-%04d', rand(1000, 9999), rand(1000, 9999), rand(1000, 9999)),
                    'tax_id_number' => sprintf('%03d-%03d-%03d-%03d', rand(100, 999), rand(100, 999), rand(100, 999), rand(100, 999)),
                ]);

                // Create leave balances
                $leaveTypes = HrLeaveType::where('tenant_id', $tenant->id)->get();
                foreach ($leaveTypes as $lt) {
                    $used = rand(0, min(5, $lt->default_days_per_year));
                    HrLeaveBalance::create([
                        'tenant_id' => $tenant->id,
                        'employee_id' => $emp->id,
                        'leave_type_id' => $lt->id,
                        'year' => 2026,
                        'total_days' => $lt->default_days_per_year,
                        'used_days' => $used,
                        'pending_days' => 0,
                        'remaining_days' => $lt->default_days_per_year - $used,
                    ]);
                }

                // Time entries for last 2 weeks
                for ($day = 13; $day >= 0; $day--) {
                    $date = now()->subDays($day);
                    if ($date->isWeekend()) continue;

                    $clockIn = $date->copy()->setHour(rand(7, 9))->setMinute(rand(0, 59));
                    $clockOut = $date->copy()->setHour(rand(17, 19))->setMinute(rand(0, 30));
                    $totalHours = round($clockOut->diffInMinutes($clockIn) / 60, 2);
                    $isLate = $clockIn->hour >= 9 && $clockIn->minute > 0;

                    HrTimeEntry::create([
                        'tenant_id' => $tenant->id,
                        'employee_id' => $emp->id,
                        'date' => $date->format('Y-m-d'),
                        'clock_in' => $clockIn,
                        'clock_out' => $clockOut,
                        'total_hours' => $totalHours,
                        'overtime_hours' => max(0, $totalHours - 8),
                        'status' => 'clocked_out',
                        'is_late' => $isLate,
                        'late_minutes' => $isLate ? ($clockIn->hour - 9) * 60 + $clockIn->minute : 0,
                    ]);
                }
            }

            // Leave requests
            $employees = HrEmployee::where('tenant_id', $tenant->id)->get();
            foreach ($employees->take(3) as $emp) {
                $vl = HrLeaveType::where('tenant_id', $tenant->id)->where('code', 'VL')->first();
                if ($vl) {
                    HrLeaveRequest::create([
                        'tenant_id' => $tenant->id,
                        'employee_id' => $emp->id,
                        'leave_type_id' => $vl->id,
                        'start_date' => now()->addDays(rand(7, 30))->format('Y-m-d'),
                        'end_date' => now()->addDays(rand(31, 35))->format('Y-m-d'),
                        'total_days' => rand(1, 3),
                        'reason' => ['Family vacation', 'Personal errands', 'Medical checkup', 'Rest and recovery'][rand(0, 3)],
                        'status' => ['pending', 'approved', 'approved'][rand(0, 2)],
                        'reviewed_by' => $owner->id,
                        'reviewed_at' => rand(0, 1) ? now()->subDays(rand(1, 5)) : null,
                    ]);
                }
            }
        }
    }

    // ─────────────────────────────────────────────────────────────
    // 16. HR HELPDESK TICKETS
    // ─────────────────────────────────────────────────────────────
    private function createHrTickets(array $tenants, array $owners, array $clinicAdmins, array $staffMembers, array $dermatologists): void
    {
        $ticketTemplates = [
            ['subject' => 'Salary computation seems incorrect', 'category' => 'salary_query', 'message' => 'Hi HR, I noticed my latest payslip shows a lower amount than expected. Could you please check the computation? I believe the overtime hours were not included.', 'priority' => 'high'],
            ['subject' => 'Request for leave appeal', 'category' => 'leave_appeal', 'message' => 'My vacation leave request was rejected but I really need to take time off for a family emergency. Can this be reconsidered?', 'priority' => 'urgent'],
            ['subject' => 'Schedule change request', 'category' => 'schedule_request', 'message' => 'I would like to request a schedule change from the morning shift to the afternoon shift starting next month due to school enrollment.', 'priority' => 'normal'],
            ['subject' => 'Workplace concern', 'category' => 'complaint', 'message' => 'I would like to raise a concern about the air conditioning in the consultation room. It has been broken for 2 weeks and affects both staff and patients.', 'priority' => 'high'],
            ['subject' => 'Question about health benefits', 'category' => 'benefits', 'message' => 'Can you help me understand the dental coverage under our HMO? I need to know if root canal treatment is covered.', 'priority' => 'normal'],
            ['subject' => 'PhilHealth contribution inquiry', 'category' => 'policy_question', 'message' => 'I want to understand how the new PhilHealth contribution rate affects my take-home pay. Can you walk me through the changes?', 'priority' => 'low'],
            ['subject' => 'Request for role upgrade', 'category' => 'role_request', 'message' => 'I have been working as staff for over a year now and would like to be considered for a clinic admin role. What is the process?', 'priority' => 'normal'],
            ['subject' => 'SSS loan inquiry', 'category' => 'benefits', 'message' => 'How do I apply for an SSS salary loan through the company? Do I need to submit it through HR?', 'priority' => 'low'],
            ['subject' => 'Overtime not reflected in payslip', 'category' => 'salary_query', 'message' => 'My overtime hours for the past 2 weeks are not showing on my payslip. I clocked out late multiple times. Please check.', 'priority' => 'high'],
            ['subject' => '13th month pay question', 'category' => 'policy_question', 'message' => 'When is the 13th month pay usually released? Is it computed based on basic salary only or does it include allowances?', 'priority' => 'normal'],
        ];

        foreach ($tenants as $td) {
            $tenant = $td['tenant'];
            $owner = $owners[$tenant->id] ?? null;
            if (!$owner) continue;

            // Get employees who can create tickets (staff + dermatologists)
            $ticketCreators = array_merge(
                array_values(array_filter($staffMembers, fn($s) => $s->tenant_id === $tenant->id)),
                array_values(array_filter($dermatologists, fn($d) => $d->tenant_id === $tenant->id))
            );

            if (empty($ticketCreators)) continue;

            $ticketCount = min(rand(3, 6), count($ticketTemplates));
            $selectedTemplates = array_rand($ticketTemplates, $ticketCount);
            if (!is_array($selectedTemplates)) $selectedTemplates = [$selectedTemplates];

            foreach ($selectedTemplates as $tIdx) {
                $t = $ticketTemplates[$tIdx];
                $creator = $ticketCreators[array_rand($ticketCreators)];
                $statuses = ['open', 'in_progress', 'in_progress', 'resolved', 'closed'];
                $status = $statuses[array_rand($statuses)];

                $ticket = HrTicket::create([
                    'tenant_id' => $tenant->id,
                    'user_id' => $creator->id,
                    'assigned_to' => in_array($status, ['in_progress', 'resolved', 'closed']) ? $owner->id : null,
                    'subject' => $t['subject'],
                    'category' => $t['category'],
                    'status' => $status,
                    'priority' => $t['priority'],
                    'last_message_at' => now()->subHours(rand(1, 168)),
                    'resolved_at' => in_array($status, ['resolved', 'closed']) ? now()->subDays(rand(1, 7)) : null,
                    'closed_at' => $status === 'closed' ? now()->subDays(rand(1, 5)) : null,
                ]);

                // Initial employee message
                HrTicketMessage::create([
                    'hr_ticket_id' => $ticket->id,
                    'sender_id' => $creator->id,
                    'sender_type' => 'employee',
                    'message_type' => 'text',
                    'message' => $t['message'],
                    'is_read' => $status !== 'open',
                    'read_at' => $status !== 'open' ? now()->subDays(rand(1, 7)) : null,
                ]);

                // Assignment system message
                if ($ticket->assigned_to) {
                    HrTicketMessage::create([
                        'hr_ticket_id' => $ticket->id,
                        'sender_id' => $owner->id,
                        'sender_type' => 'hr_manager',
                        'message_type' => 'system',
                        'message' => "Ticket assigned to {$owner->name}",
                        'is_read' => true,
                        'read_at' => now()->subDays(rand(1, 6)),
                    ]);
                }

                // HR manager reply for in-progress/resolved/closed tickets
                if (in_array($status, ['in_progress', 'resolved', 'closed'])) {
                    $replies = [
                        'salary_query' => "Thank you for bringing this to our attention. I've checked the payroll records and I see the discrepancy. I will coordinate with the payroll team to make the necessary adjustments on the next pay period.",
                        'leave_appeal' => "I understand this is urgent. I've escalated your request to the clinic director for review. We'll get back to you within 24 hours.",
                        'schedule_request' => "I've noted your schedule change request. Let me check the staffing requirements and coordinate with the other team members. I'll update you by end of week.",
                        'complaint' => "Thank you for reporting this. I've already submitted a maintenance request for the air conditioning. The repair team is scheduled to come tomorrow.",
                        'benefits' => "Great question! Yes, root canal treatment is covered under our HMO plan. You'll need a dental referral from your primary physician. I'll send you the complete dental coverage document.",
                        'policy_question' => "I'll prepare a detailed breakdown showing how the new rates affect your net pay. Expect it in your inbox by tomorrow.",
                        'role_request' => "Thank you for your interest in career growth! I'll set up a meeting with you and the clinic director to discuss the requirements and evaluation process.",
                    ];

                    HrTicketMessage::create([
                        'hr_ticket_id' => $ticket->id,
                        'sender_id' => $owner->id,
                        'sender_type' => 'hr_manager',
                        'message_type' => 'text',
                        'message' => $replies[$t['category']] ?? "Thank you for your message. I'm looking into this and will get back to you shortly.",
                        'is_read' => in_array($status, ['resolved', 'closed']),
                        'read_at' => in_array($status, ['resolved', 'closed']) ? now()->subDays(rand(1, 5)) : null,
                    ]);

                    // Employee follow-up for some
                    if (rand(0, 1)) {
                        HrTicketMessage::create([
                            'hr_ticket_id' => $ticket->id,
                            'sender_id' => $creator->id,
                            'sender_type' => 'employee',
                            'message_type' => 'text',
                            'message' => 'Thank you for the quick response! I appreciate the help.',
                            'is_read' => true,
                            'read_at' => now()->subDays(rand(1, 4)),
                        ]);
                    }
                }

                // Resolution system message
                if (in_array($status, ['resolved', 'closed'])) {
                    HrTicketMessage::create([
                        'hr_ticket_id' => $ticket->id,
                        'sender_id' => $owner->id,
                        'sender_type' => 'hr_manager',
                        'message_type' => 'system',
                        'message' => "Ticket resolved by {$owner->name}",
                        'is_read' => true,
                        'read_at' => now()->subDays(rand(1, 3)),
                    ]);
                }
            }
        }
    }

    // ─────────────────────────────────────────────────────────────
    // 17. SUBSCRIPTIONS & COMMISSIONS
    // ─────────────────────────────────────────────────────────────
    private function createSubscriptionsAndCommissions(array $tenants): void
    {
        $prices = ['basic' => 0, 'premium' => 2999, 'enterprise' => 9999];

        foreach ($tenants as $td) {
            $tenant = $td['tenant'];

            TenantSubscription::create([
                'tenant_id' => $tenant->id,
                'plan' => $tenant->subscription_plan,
                'price_at_purchase' => $prices[$tenant->subscription_plan] ?? 0,
                'starts_at' => now()->subMonths(rand(1, 6)),
                'ends_at' => now()->addMonths(rand(3, 12)),
                'status' => 'active',
                'auto_renew' => true,
            ]);

            // Commissions from orders
            $orders = Order::where('tenant_id', $tenant->id)->where('payment_status', 'paid')->take(5)->get();
            foreach ($orders as $order) {
                $rate = 0.05;
                PlatformCommission::create([
                    'tenant_id' => $tenant->id,
                    'source_type' => Order::class,
                    'source_id' => $order->id,
                    'gross_amount' => $order->total_amount,
                    'commission_rate' => $rate,
                    'commission_amount' => round($order->total_amount * $rate, 2),
                    'net_amount' => round($order->total_amount * (1 - $rate), 2),
                    'status' => ['pending', 'settled'][rand(0, 1)],
                    'settled_at' => rand(0, 1) ? now()->subDays(rand(1, 30)) : null,
                ]);
            }
        }
    }

    // ─────────────────────────────────────────────────────────────
    // PRINT LOGIN CREDENTIALS
    // ─────────────────────────────────────────────────────────────
    private function printLoginCredentials(array $superAdmins, array $owners, array $clinicAdmins, array $staffMembers, array $dermatologists, array $patients): void
    {
        $this->command->info('');
        $this->command->info('╔══════════════════════════════════════════════════════════════╗');
        $this->command->info('║                    LOGIN CREDENTIALS                         ║');
        $this->command->info('╠══════════════════════════════════════════════════════════════╣');
        $this->command->info('║ All staff passwords: Password@123                            ║');
        $this->command->info('║ All patient passwords: Patient@123                           ║');
        $this->command->info('╠══════════════════════════════════════════════════════════════╣');

        $this->command->info('║ SUPER ADMINS:                                                ║');
        foreach ($superAdmins as $u) {
            $this->command->info('║   ' . str_pad($u->email, 45) . str_pad($u->name, 12) . '║');
        }

        $this->command->info('║ OWNERS:                                                      ║');
        foreach ($owners as $u) {
            $this->command->info('║   ' . str_pad($u->email, 45) . str_pad($u->name, 12) . '║');
        }

        $this->command->info('║ CLINIC ADMINS:                                               ║');
        foreach ($clinicAdmins as $u) {
            $this->command->info('║   ' . str_pad($u->email, 45) . str_pad($u->name, 12) . '║');
        }

        $this->command->info('║ STAFF (sample):                                              ║');
        foreach (array_slice($staffMembers, 0, 3) as $u) {
            $this->command->info('║   ' . str_pad($u->email, 45) . str_pad($u->name, 12) . '║');
        }

        $this->command->info('║ DERMATOLOGISTS (sample):                                     ║');
        foreach (array_slice($dermatologists, 0, 3) as $u) {
            $this->command->info('║   ' . str_pad($u->email, 45) . str_pad($u->name, 12) . '║');
        }

        $this->command->info('║ PATIENTS (sample):                                           ║');
        foreach (array_slice($patients, 0, 3) as $u) {
            $this->command->info('║   ' . str_pad($u->email, 45) . str_pad($u->name, 12) . '║');
        }

        $this->command->info('╚══════════════════════════════════════════════════════════════╝');
        $this->command->info('');

        // Summary counts
        $this->command->info('📊 Data Summary:');
        $this->command->info("   Super Admins:    " . count($superAdmins));
        $this->command->info("   Owners:          " . count($owners));
        $this->command->info("   Clinic Admins:   " . count($clinicAdmins));
        $this->command->info("   Staff:           " . count($staffMembers));
        $this->command->info("   Dermatologists:  " . count($dermatologists));
        $this->command->info("   Patients:        " . count($patients));
        $this->command->info("   Total Users:     " . (count($superAdmins) + count($owners) + count($clinicAdmins) + count($staffMembers) + count($dermatologists) + count($patients)));
    }
}
