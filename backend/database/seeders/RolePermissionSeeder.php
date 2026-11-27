<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Spatie\Permission\Models\Permission;
use App\Models\Role;
use Illuminate\Support\Facades\DB;

class RolePermissionSeeder extends Seeder
{
    /**
     * Run the database seeder.
     *
     * This seeder creates all permissions and system roles.
     *
     * Role naming convention (2026-03-10):
     *   platform_admin  = Platform Owner / Admin (manages website/platform)
     *   owner           = The Owner (clinic owner, high-level authority)
     *   branch_manager  = Branch Manager (daily operations)
     *   dermatologist   = Medical professional
     *   staff           = Staff by role name (Secretary, Nurse, etc.)
     *   patient         = End user
     */
    public function run(): void
    {
        // Reset cached roles and permissions
        app()[\Spatie\Permission\PermissionRegistrar::class]->forgetCachedPermissions();

        $permissions = [
            // =====================================================
            // PLATFORM PERMISSIONS (Platform Admin only - 6 total)
            // =====================================================
            'view_users',
            'manage_users',
            'suspend_users',
            'approve_dermatologists',
            'view_system_reports',
            'manage_system_settings',

            // =====================================================
            // TENANT PERMISSIONS (Assignable by Owners)
            // =====================================================

            // Clinic management
            'view_clinic',
            'manage_clinic',
            'manage_clinic_staff',
            'manage_clinic_settings',
            'view_all_clinics',

            // Consultation management
            'create_consultation',
            'view_own_consultations',
            'view_assigned_consultations',
            'view_all_consultations',
            'view_consultation_analytics',
            'conduct_consultation',
            'close_consultation',

            // Medical / Diagnosis
            'create_diagnosis',
            'view_diagnosis',
            'create_treatment_plan',
            'view_treatment_plan',
            'use_dss',

            // Products
            'manage_products',
            'view_products',
            'browse_products',

            // Services
            'manage_services',
            'view_services',
            'browse_services',
            'book_service',

            // Appointments
            'manage_appointments',
            'view_clinic_appointments',
            'view_own_appointments',
            'book_appointment',

            // Orders
            'manage_orders',
            'view_clinic_orders',
            'view_own_orders',

            // Payments
            'process_payments',
            'confirm_cash_payment',
            'view_clinic_payments',
            'view_own_payments',
            'make_payment',
            'view_all_payments',

            // Schedule
            'manage_own_schedule',
            'manage_service_schedule',

            // Messaging
            'send_chat_message',
            'send_recommendation',

            // Reports (tenant-scoped)
            'view_clinic_reports',
            'view_audit_logs',

            // Patient data
            'view_own_medical_records',
            'view_patient_medical_records',
            'manage_own_profile',

            // Reviews
            'submit_review',
            'view_reviews',

            // Dashboard widgets
            'view_dashboard_users',
            'view_dashboard_clinics',
            'view_dashboard_consultations',
            'view_dashboard_credentials',
            'view_dashboard_appointments',
            'view_dashboard_orders',
            'view_dashboard_products',
            'view_dashboard_services',
            'view_dashboard_revenue',
            'view_dashboard_schedule',

            // =====================================================
            // CLINIC HOLIDAYS PERMISSIONS (2 total)
            // =====================================================
            'view_clinic_holidays',
            'manage_clinic_holidays',

            // =====================================================
            // HR & PAYROLL PERMISSIONS (36 total)
            // =====================================================

            // HR Department management
            'view_hr_departments',
            'manage_hr_departments',

            // HR Position management
            'view_hr_positions',
            'manage_hr_positions',

            // HR Employee management
            'view_hr_employees',
            'manage_hr_employees',

            // Work Schedules
            'view_hr_schedules',
            'manage_hr_schedules',

            // Payroll Config
            'manage_hr_payroll_config',

            // Attendance / Time tracking
            'view_hr_attendance',
            'manage_hr_attendance',
            'approve_hr_overtime',
            'clock_in_out',

            // Leave management
            'view_hr_leave_types',
            'manage_hr_leave_types',
            'view_hr_leaves',
            'manage_hr_leaves',
            'request_leave',
            'view_own_leaves',

            // Payroll management
            'view_hr_salary_components',
            'manage_hr_salary_components',
            'view_hr_payroll',
            'manage_hr_payroll',
            'approve_hr_payroll',
            'release_hr_payroll',
            'view_hr_payslips',
            'view_own_payslips',

            // Approval Hierarchy
            'view_approval_hierarchy',
            'manage_approval_hierarchy',

            // Support Tickets (Platform Helpdesk)
            'view_support_tickets',
            'manage_support_tickets',
            'create_support_ticket',
            'view_own_support_tickets',

            // Recruitment / Hiring
            'view_hr_job_postings',
            'manage_hr_job_postings',
            'view_hr_applications',
            'manage_hr_applications',
            'view_hr_interviews',
            'manage_hr_interviews',

            // =====================================================
            // FINANCE & SUBSCRIPTIONS PERMISSIONS (10 total)
            // =====================================================

            // Platform finance (Platform Admin)
            'view_platform_settings',
            'manage_platform_settings',
            'view_platform_finance',
            'manage_platform_finance',
            'view_platform_subscriptions',

            // Tenant finance (Owner / Branch Manager)
            'view_tenant_finance',
            'view_tenant_commissions',
            'manage_tenant_subscription',
            'view_own_commissions',
            'view_discovery_analytics',

            // =====================================================
            // CRM PERMISSIONS (10 total)
            // =====================================================
            'view_crm_customers',
            'manage_crm_customers',
            'view_crm_interactions',
            'manage_crm_interactions',
            'view_crm_tasks',
            'manage_crm_tasks',
            'manage_crm_tags',
            'view_crm_reports',
            'view_crm_conversations',
            'manage_crm_conversations',

            // =====================================================
            // SCM PERMISSIONS (8 total)
            // =====================================================
            'view_scm_suppliers',
            'manage_scm_suppliers',
            'view_scm_purchase_orders',
            'manage_scm_purchase_orders',
            'approve_scm_purchase_orders',
            'receive_scm_stock',
            'view_scm_stock_movements',
            'manage_scm_stock_adjustments',
        ];

        foreach ($permissions as $permission) {
            Permission::firstOrCreate([
                'name' => $permission,
                'guard_name' => 'web',
            ]);
        }

        $this->command->info("Created " . count($permissions) . " permissions");

        // =====================================================
        // CREATE SYSTEM ROLES
        // =====================================================

        // 1. Platform Admin (was: super_admin) - Platform management
        $platformAdmin = Role::firstOrCreate(
            ['name' => 'platform_admin', 'guard_name' => 'web'],
            ['is_system_role' => true, 'description' => 'Platform owner/admin who manages the website and platform operations']
        );
        $platformAdmin->syncPermissions([
            // Platform permissions
            'view_users', 'manage_users', 'suspend_users', 'approve_dermatologists',
            'view_system_reports', 'manage_system_settings',
            // Tenant oversight
            'view_clinic', 'view_all_clinics', 'view_consultation_analytics',
            'view_clinic_orders', 'view_all_payments', 'view_clinic_reports',
            // Dashboard
            'view_dashboard_users', 'view_dashboard_clinics', 'view_dashboard_consultations',
            'view_dashboard_credentials', 'view_dashboard_appointments', 'view_dashboard_orders',
            'view_dashboard_products', 'view_dashboard_services', 'view_dashboard_revenue',
            // Clinic Holidays
            'view_clinic_holidays', 'manage_clinic_holidays',
            // HR (full oversight)
            'view_hr_departments', 'manage_hr_departments',
            'view_hr_positions', 'manage_hr_positions',
            'view_hr_schedules', 'manage_hr_schedules',
            'manage_hr_payroll_config',
            'view_hr_employees', 'manage_hr_employees',
            'view_hr_attendance', 'manage_hr_attendance', 'approve_hr_overtime',
            'view_hr_leave_types', 'manage_hr_leave_types',
            'view_hr_leaves', 'manage_hr_leaves',
            'view_hr_salary_components', 'manage_hr_salary_components',
            'view_hr_payroll', 'manage_hr_payroll',
            'approve_hr_payroll', 'release_hr_payroll',
            'view_hr_payslips',
            'view_approval_hierarchy', 'manage_approval_hierarchy',
            'view_support_tickets', 'manage_support_tickets',
            'create_support_ticket', 'view_own_support_tickets',
            'view_hr_job_postings', 'manage_hr_job_postings',
            'view_hr_applications', 'manage_hr_applications',
            'view_hr_interviews', 'manage_hr_interviews',
            // Finance & Subscriptions
            'view_platform_settings', 'manage_platform_settings',
            'view_platform_finance', 'manage_platform_finance',
            'view_platform_subscriptions',
            // CRM
            'view_crm_customers', 'manage_crm_customers',
            'view_crm_interactions', 'manage_crm_interactions',
            'view_crm_tasks', 'manage_crm_tasks',
            'manage_crm_tags', 'view_crm_reports',
            'view_crm_conversations', 'manage_crm_conversations',
            // SCM
            'view_scm_suppliers', 'manage_scm_suppliers',
            'view_scm_purchase_orders', 'manage_scm_purchase_orders',
            'approve_scm_purchase_orders', 'receive_scm_stock',
            'view_scm_stock_movements', 'manage_scm_stock_adjustments',
        ]);

        // 2. Owner (The Owner) - Clinic owner with full tenant access, handles final approvals and finances
        $owner = Role::firstOrCreate(
            ['name' => 'owner', 'guard_name' => 'web'],
            ['is_system_role' => true, 'description' => 'The Owner - high-level authority, handles final approvals and finances']
        );
        $owner->syncPermissions([
            // Clinic management
            'view_clinic', 'manage_clinic', 'manage_clinic_staff', 'manage_clinic_settings',
            // Consultations
            'view_all_consultations',
            // Products & Services
            'manage_products', 'view_products', 'manage_services', 'view_services',
            // Appointments
            'manage_appointments', 'view_clinic_appointments',
            // Orders & Payments
            'manage_orders', 'view_clinic_orders',
            'process_payments', 'confirm_cash_payment', 'view_clinic_payments',
            // Schedule & Reports
            'manage_service_schedule', 'view_clinic_reports', 'view_audit_logs',
            // Patient data
            'view_patient_medical_records',
            // Messaging
            'send_chat_message', 'send_recommendation',
            // Dashboard
            'view_dashboard_consultations', 'view_dashboard_appointments',
            'view_dashboard_orders', 'view_dashboard_products',
            'view_dashboard_services', 'view_dashboard_revenue',
            // Clinic Holidays
            'view_clinic_holidays', 'manage_clinic_holidays',
            // HR (full management)
            'view_hr_departments', 'manage_hr_departments',
            'view_hr_positions', 'manage_hr_positions',
            'view_hr_schedules', 'manage_hr_schedules',
            'manage_hr_payroll_config',
            'view_hr_employees', 'manage_hr_employees',
            'view_hr_attendance', 'manage_hr_attendance', 'approve_hr_overtime', 'clock_in_out',
            'view_hr_leave_types', 'manage_hr_leave_types',
            'view_hr_leaves', 'manage_hr_leaves',
            'request_leave', 'view_own_leaves',
            'view_hr_salary_components', 'manage_hr_salary_components',
            'view_hr_payroll', 'manage_hr_payroll',
            'approve_hr_payroll', 'release_hr_payroll',
            'view_hr_payslips', 'view_own_payslips',
            'view_approval_hierarchy', 'manage_approval_hierarchy',
            'create_support_ticket', 'view_own_support_tickets',
            'view_hr_job_postings', 'manage_hr_job_postings',
            'view_hr_applications', 'manage_hr_applications',
            'view_hr_interviews', 'manage_hr_interviews',
            // Finance
            'view_tenant_finance', 'view_tenant_commissions',
            'manage_tenant_subscription', 'view_own_commissions',
            'view_discovery_analytics',
            // CRM
            'view_crm_customers', 'manage_crm_customers',
            'view_crm_interactions', 'manage_crm_interactions',
            'view_crm_tasks', 'manage_crm_tasks',
            'manage_crm_tags', 'view_crm_reports',
            'view_crm_conversations', 'manage_crm_conversations',
            // SCM
            'view_scm_suppliers', 'manage_scm_suppliers',
            'view_scm_purchase_orders', 'manage_scm_purchase_orders',
            'approve_scm_purchase_orders', 'receive_scm_stock',
            'view_scm_stock_movements', 'manage_scm_stock_adjustments',
        ]);

        // 3. Branch Manager (was: clinic_admin / clinic_manager) - Branch Manager for daily operations
        $clinicManager = Role::firstOrCreate(
            ['name' => 'branch_manager', 'guard_name' => 'web'],
            ['is_system_role' => true, 'description' => 'Branch Manager who handles daily operations']
        );
        $clinicManager->syncPermissions([
            'view_clinic', 'manage_clinic', 'manage_clinic_staff', 'manage_clinic_settings',
            'view_all_consultations',
            'manage_products', 'view_products', 'manage_services', 'view_services',
            'manage_appointments', 'view_clinic_appointments',
            'manage_orders', 'view_clinic_orders',
            'process_payments', 'confirm_cash_payment', 'view_clinic_payments',
            'manage_service_schedule', 'view_clinic_reports', 'view_audit_logs',
            'send_chat_message',
            // Dashboard
            'view_dashboard_consultations', 'view_dashboard_appointments',
            'view_dashboard_orders', 'view_dashboard_products',
            'view_dashboard_services', 'view_dashboard_revenue',
            // Clinic Holidays
            'view_clinic_holidays', 'manage_clinic_holidays',
            // HR (operations, no approve/release payroll, no payroll config)
            'view_hr_departments', 'manage_hr_departments',
            'view_hr_positions', 'manage_hr_positions',
            'view_hr_schedules', 'manage_hr_schedules',
            'view_hr_employees', 'manage_hr_employees',
            'view_hr_attendance', 'manage_hr_attendance', 'approve_hr_overtime', 'clock_in_out',
            'view_hr_leave_types', 'manage_hr_leave_types',
            'view_hr_leaves', 'manage_hr_leaves',
            'request_leave', 'view_own_leaves',
            'view_hr_salary_components', 'manage_hr_salary_components',
            'view_hr_payroll', 'manage_hr_payroll',
            'view_hr_payslips', 'view_own_payslips',
            'create_support_ticket', 'view_own_support_tickets',
            'view_hr_job_postings', 'manage_hr_job_postings',
            'view_hr_applications', 'manage_hr_applications',
            'view_hr_interviews', 'manage_hr_interviews',
            // Finance (view only)
            'view_tenant_finance', 'view_tenant_commissions', 'view_own_commissions',
            // CRM
            'view_crm_customers', 'manage_crm_customers',
            'view_crm_interactions', 'manage_crm_interactions',
            'view_crm_tasks', 'manage_crm_tasks',
            'manage_crm_tags', 'view_crm_reports',
            'view_crm_conversations', 'manage_crm_conversations',
            // SCM (no approve)
            'view_scm_suppliers', 'manage_scm_suppliers',
            'view_scm_purchase_orders', 'manage_scm_purchase_orders',
            'receive_scm_stock', 'view_scm_stock_movements', 'manage_scm_stock_adjustments',
        ]);

        // 4. Dermatologist - Medical professional
        $dermatologist = Role::firstOrCreate(
            ['name' => 'dermatologist', 'guard_name' => 'web'],
            ['is_system_role' => true, 'description' => 'Licensed dermatologist for medical consultations']
        );
        $dermatologist->syncPermissions([
            'view_assigned_consultations', 'conduct_consultation', 'close_consultation',
            'create_diagnosis', 'view_diagnosis',
            'create_treatment_plan', 'view_treatment_plan',
            'use_dss', 'view_patient_medical_records',
            'view_products', 'view_services',
            'manage_own_schedule',
            'send_chat_message', 'send_recommendation',
            'view_dashboard_consultations', 'view_dashboard_schedule',
            // HR self-service
            'clock_in_out', 'view_hr_schedules',
            'request_leave', 'view_own_leaves', 'view_own_payslips',
            'create_support_ticket', 'view_own_support_tickets',
            // CRM (view patients & medical records)
            'view_crm_customers', 'view_crm_interactions', 'view_crm_tasks',
        ]);

        // 5. Staff - Defined by specific RBAC (Secretary, Nurse, etc.)
        $staff = Role::firstOrCreate(
            ['name' => 'staff', 'guard_name' => 'web'],
            ['is_system_role' => true, 'description' => 'Staff defined by role name (Secretary, Nurse, etc.)']
        );
        $staff->syncPermissions([
            'view_clinic', 'view_products', 'view_services',
            'manage_appointments', 'view_clinic_appointments',
            'view_clinic_orders', 'confirm_cash_payment', 'view_clinic_payments',
            'send_chat_message',
            // HR self-service
            'clock_in_out', 'view_hr_schedules', 'view_hr_leave_types',
            'request_leave', 'view_own_leaves', 'view_own_payslips',
            'create_support_ticket', 'view_own_support_tickets',
            // CRM - staff (receptionists) need to manage customers and support conversations
            'view_crm_customers', 'manage_crm_customers',
            'view_crm_interactions', 'view_crm_tasks', 'manage_crm_tasks',
            'view_crm_conversations', 'manage_crm_conversations',
        ]);

        // 6. Patient - End user
        $patient = Role::firstOrCreate(
            ['name' => 'patient', 'guard_name' => 'web'],
            ['is_system_role' => true, 'description' => 'Patient user seeking dermatology services']
        );
        $patient->syncPermissions([
            'create_consultation', 'view_own_consultations',
            'view_diagnosis', 'view_treatment_plan',
            'browse_products', 'browse_services',
            'book_service', 'book_appointment',
            'view_own_appointments', 'view_own_orders',
            'make_payment', 'view_own_payments',
            'view_own_medical_records', 'manage_own_profile',
            'submit_review', 'view_reviews',
            'send_chat_message',
        ]);

        // Clean up old role names if they exist
        Role::where('name', 'super_admin')->where('guard_name', 'web')->delete();
        Role::where('name', 'clinic_admin')->where('guard_name', 'web')->delete();
        Role::where('name', 'clinic_manager')->where('guard_name', 'web')->delete();

        // Output summary
        $this->command->info('');
        $this->command->info('System roles created:');
        $this->command->info("   - platform_admin: {$platformAdmin->permissions->count()} permissions");
        $this->command->info("   - owner: {$owner->permissions->count()} permissions");
        $this->command->info("   - branch_manager: {$clinicManager->permissions->count()} permissions");
        $this->command->info("   - dermatologist: {$dermatologist->permissions->count()} permissions");
        $this->command->info("   - staff: {$staff->permissions->count()} permissions");
        $this->command->info("   - patient: {$patient->permissions->count()} permissions");
        $this->command->info('');
        $this->command->info('Permission Categories:');
        $this->command->info('   - Platform (Platform Admin only): 6 permissions');
        $this->command->info('   - Tenant (Assignable by Owners): ' . (count($permissions) - 6) . ' permissions');
    }
}
