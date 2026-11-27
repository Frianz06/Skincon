<?php

namespace App\Services;

use App\Models\User;
use Spatie\Permission\Models\Permission;

/**
 * PermissionCatalogService
 * 
 * Manages permission categorization and assignment rules for Dual RBAC architecture.
 * - Platform Permissions: Only Super Admin can assign (6 total)
 * - Tenant Permissions: Owners can delegate to their staff (~80 total, including HR)
 * 
 * Dashboard visibility is DERIVED from resource permissions, not explicit.
 * 
 * NOTE: Permission names must match the actual database values (underscore_separated).
 */
class PermissionCatalogService
{
    /**
     * Platform permissions - only Super Admin can assign these.
     * These are system-level permissions for cross-tenant access.
     */
    public static function platformPermissions(): array
    {
        return [
            'view_users',
            'manage_users',
            'suspend_users',
            'approve_dermatologists',
            'view_system_reports',
            'manage_system_settings',
            'view_platform_settings',
            'manage_platform_settings',
            'view_platform_finance',
            'manage_platform_finance',
            'view_platform_subscriptions',
        ];
    }

    /**
     * Tenant permissions - can be assigned by Owners to their staff.
     * All permissions except platform permissions.
     */
    public static function tenantPermissions(): array
    {
        return array_values(array_diff(
            self::allPermissions(),
            self::platformPermissions()
        ));
    }

    /**
     * Get ALL permissions in the system from database.
     */
    public static function allPermissions(): array
    {
        return Permission::pluck('name')->toArray();
    }

    /**
     * Get permissions that a user can assign to roles.
     * 
     * - Super admin: ALL permissions
     * - Tenant owner/admin: Only TENANT permissions they have
     * - Others: Empty array
     */
    public static function assignablePermissions(User $user): array
    {
        // Super admin can assign all permissions
        if ($user->bypassesRbac()) {
            return self::allPermissions();
        }

        // Tenant users can only assign tenant permissions they have
        if ($user->tenant_id && $user->hasAnyRole(['owner', 'branch_manager'])) {
            $userPermissions = $user->getAllPermissions()->pluck('name')->toArray();
            // Filter out any platform permissions (safety check)
            return array_values(array_diff($userPermissions, self::platformPermissions()));
        }

        return [];
    }

    /**
     * Check if a permission is platform-level.
     */
    public static function isPlatformPermission(string $permission): bool
    {
        return in_array($permission, self::platformPermissions());
    }

    /**
     * Get permissions grouped by category for UI display.
     * Uses actual database permission names (underscore_separated).
     */
    public static function groupedPermissions(): array
    {
        return [
            'Platform (Super Admin Only)' => [
                'view_users',
                'manage_users',
                'suspend_users',
                'approve_dermatologists',
                'view_system_reports',
                'manage_system_settings',
            ],
            'Clinic Management' => [
                'view_clinic',
                'manage_clinic',
                'manage_clinic_staff',
                'manage_clinic_settings',
                'view_all_clinics',
            ],
            'Consultations' => [
                'create_consultation',
                'view_own_consultations',
                'view_assigned_consultations',
                'view_all_consultations',
                'view_consultation_analytics',
                'conduct_consultation',
                'close_consultation',
            ],
            'Medical' => [
                'create_diagnosis',
                'view_diagnosis',
                'create_treatment_plan',
                'view_treatment_plan',
                'use_dss',
            ],
            'Products' => [
                'manage_products',
                'view_products',
                'browse_products',
            ],
            'Services' => [
                'manage_services',
                'view_services',
                'browse_services',
                'book_service',
            ],
            'Appointments' => [
                'manage_appointments',
                'view_clinic_appointments',
                'view_own_appointments',
                'book_appointment',
            ],
            'Orders' => [
                'manage_orders',
                'view_clinic_orders',
                'view_own_orders',
            ],
            'Payments' => [
                'process_payments',
                'confirm_cash_payment',
                'view_clinic_payments',
                'view_own_payments',
                'make_payment',
                'view_all_payments',
            ],
            'Clinic Holidays' => [
                'view_clinic_holidays',
                'manage_clinic_holidays',
            ],
            'Schedule' => [
                'manage_own_schedule',
                'manage_service_schedule',
            ],
            'Messaging' => [
                'send_chat_message',
                'send_recommendation',
            ],
            'Reports' => [
                'view_clinic_reports',
                'view_audit_logs',
            ],
            'Patient Data' => [
                'view_own_medical_records',
                'view_patient_medical_records',
                'manage_own_profile',
            ],
            'Reviews' => [
                'submit_review',
                'view_reviews',
            ],
            'Dashboard' => [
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
            ],
            'HR Management' => [
                'view_hr_departments',
                'manage_hr_departments',
                'view_hr_positions',
                'manage_hr_positions',
                'view_hr_employees',
                'manage_hr_employees',
                'view_hr_schedules',
                'manage_hr_schedules',
            ],
            'Attendance' => [
                'view_hr_attendance',
                'manage_hr_attendance',
                'clock_in_out',
            ],
            'Leave Management' => [
                'view_hr_leave_types',
                'manage_hr_leave_types',
                'view_hr_leaves',
                'manage_hr_leaves',
                'request_leave',
                'view_own_leaves',
            ],
            'Payroll' => [
                'manage_hr_payroll_config',
                'view_hr_salary_components',
                'manage_hr_salary_components',
                'view_hr_payroll',
                'manage_hr_payroll',
                'approve_hr_payroll',
                'release_hr_payroll',
                'view_hr_payslips',
                'view_own_payslips',
            ],
            'Approval Hierarchy' => [
                'view_approval_hierarchy',
                'manage_approval_hierarchy',
            ],
            'Platform Finance' => [
                'view_platform_settings',
                'manage_platform_settings',
                'view_platform_finance',
                'manage_platform_finance',
                'view_platform_subscriptions',
            ],
            'Tenant Finance' => [
                'view_tenant_finance',
                'view_tenant_commissions',
                'manage_tenant_subscription',
                'view_own_commissions',
                'view_discovery_analytics',
            ],
            'CRM — Customers' => [
                'view_crm_customers',
                'manage_crm_customers',
                'view_crm_interactions',
                'manage_crm_interactions',
                'view_crm_tasks',
                'manage_crm_tasks',
                'manage_crm_tags',
                'view_crm_reports',
            ],
            'CRM — Support Chat' => [
                'view_crm_conversations',
                'manage_crm_conversations',
            ],
            'Recruitment' => [
                'view_hr_job_postings',
                'manage_hr_job_postings',
                'view_hr_applications',
                'manage_hr_applications',
                'view_hr_interviews',
                'manage_hr_interviews',
            ],
            'Support Tickets' => [
                'view_support_tickets',
                'manage_support_tickets',
                'create_support_ticket',
                'view_own_support_tickets',
            ],
            'SCM — Supply Chain' => [
                'view_scm_suppliers',
                'manage_scm_suppliers',
                'view_scm_purchase_orders',
                'manage_scm_purchase_orders',
                'approve_scm_purchase_orders',
                'receive_scm_stock',
                'view_scm_stock_movements',
                'manage_scm_stock_adjustments',
            ],
        ];
    }

    /**
     * Get grouped permissions filtered by what user can assign.
     */
    public static function assignableGroupedPermissions(User $user): array
    {
        $assignable = self::assignablePermissions($user);
        $grouped = self::groupedPermissions();
        
        $filtered = [];
        foreach ($grouped as $category => $permissions) {
            // Skip platform category for non-super-admin
            if ($category === 'Platform (Super Admin Only)' && !$user->bypassesRbac()) {
                continue;
            }
            
            $available = array_intersect($permissions, $assignable);
            if (!empty($available)) {
                // Deduplicate (e.g. manage_clinic_settings in two groups)
                $filtered[$category] = array_values(array_unique($available));
            }
        }
        
        return $filtered;
    }

    /**
     * Compute dashboard widget visibility from permissions.
     * Dashboard is DERIVED, not separate permissions.
     * 
     * @param User $user
     * @return array<string, bool> Widget visibility map
     */
    public static function dashboardWidgets(User $user): array
    {
        return [
            // Tenant widgets (visible based on resource permissions)
            'consultations' => $user->can('view_all_consultations') || $user->can('view_assigned_consultations') || $user->can('view_own_consultations'),
            'appointments' => $user->can('view_clinic_appointments') || $user->can('view_own_appointments'),
            'orders' => $user->can('view_clinic_orders') || $user->can('view_own_orders'),
            'products' => $user->can('view_products') || $user->can('manage_products'),
            'services' => $user->can('view_services') || $user->can('manage_services'),
            'revenue' => $user->can('view_clinic_payments') || $user->can('view_all_payments'),
            'schedule' => $user->can('manage_own_schedule') || $user->can('manage_service_schedule'),
            'reports' => $user->can('view_clinic_reports') || $user->can('view_system_reports'),
            
            // Platform widgets (super admin only)
            'users' => $user->can('view_users') || $user->bypassesRbac(),
            'clinics' => $user->can('view_all_clinics') || $user->bypassesRbac(),
            'credentials' => $user->can('approve_dermatologists') || $user->bypassesRbac(),
        ];
    }

    /**
     * Get human-readable label for a permission.
     */
    public static function getPermissionLabel(string $permission): string
    {
        $labels = [
            // Platform
            'view_users' => 'View All Users',
            'manage_users' => 'Manage All Users',
            'suspend_users' => 'Suspend Users',
            'approve_dermatologists' => 'Approve Dermatologists',
            'view_system_reports' => 'View System Reports',
            'manage_system_settings' => 'Manage System Settings',
            
            // Clinic
            'view_clinic' => 'View Clinic',
            'manage_clinic' => 'Manage Clinic',
            'manage_clinic_staff' => 'Manage Staff',
            'manage_clinic_settings' => 'Manage Clinic Settings',
            'view_all_clinics' => 'View All Clinics (Platform)',
            
            // Consultations
            'create_consultation' => 'Create Consultation',
            'view_own_consultations' => 'View Own Consultations',
            'view_assigned_consultations' => 'View Assigned Consultations',
            'view_all_consultations' => 'View All Consultations',
            'view_consultation_analytics' => 'View Consultation Analytics',
            'conduct_consultation' => 'Conduct Consultation',
            'close_consultation' => 'Close Consultation',
            
            // Medical
            'create_diagnosis' => 'Create Diagnosis',
            'view_diagnosis' => 'View Diagnosis',
            'create_treatment_plan' => 'Create Treatment Plan',
            'view_treatment_plan' => 'View Treatment Plan',
            'use_dss' => 'Use Decision Support',
            
            // Products
            'manage_products' => 'Manage Products',
            'view_products' => 'View Products',
            'browse_products' => 'Browse Products',
            
            // Services
            'manage_services' => 'Manage Services',
            'view_services' => 'View Services',
            'browse_services' => 'Browse Services',
            'book_service' => 'Book Services',
            
            // Appointments
            'manage_appointments' => 'Manage Appointments',
            'view_clinic_appointments' => 'View All Appointments',
            'view_own_appointments' => 'View Own Appointments',
            'book_appointment' => 'Book Appointments',
            
            // Orders
            'manage_orders' => 'Manage Orders',
            'view_clinic_orders' => 'View All Orders',
            'view_own_orders' => 'View Own Orders',
            
            // Payments
            'process_payments' => 'Process Payments',
            'confirm_cash_payment' => 'Confirm Cash Payments',
            'view_clinic_payments' => 'View Clinic Payments',
            'view_own_payments' => 'View Own Payments',
            'make_payment' => 'Make Payments',
            'view_all_payments' => 'View All Payments',
            
            // Clinic Holidays
            'view_clinic_holidays' => 'View Clinic Holidays',
            'manage_clinic_holidays' => 'Manage Clinic Holidays',

            // Schedule
            'manage_own_schedule' => 'Manage Own Schedule',
            'manage_service_schedule' => 'Manage Clinic Schedule',
            
            // Messaging
            'send_chat_message' => 'Send Messages',
            'send_recommendation' => 'Send Recommendations',
            
            // Reports
            'view_clinic_reports' => 'View Clinic Reports',
            'view_audit_logs' => 'View Audit Logs',
            
            // Settings (alias handled above via manage_clinic_settings)
            
            // Patient Data
            'view_own_medical_records' => 'View Own Medical Records',
            'view_patient_medical_records' => 'View Patient Records',
            'manage_own_profile' => 'Manage Own Profile',
            
            // Reviews
            'submit_review' => 'Submit Reviews',
            'view_reviews' => 'View Reviews',

            // Dashboard
            'view_dashboard_users' => 'Dashboard: Users Widget',
            'view_dashboard_clinics' => 'Dashboard: Clinics Widget',
            'view_dashboard_consultations' => 'Dashboard: Consultations Widget',
            'view_dashboard_credentials' => 'Dashboard: Credentials Widget',
            'view_dashboard_appointments' => 'Dashboard: Appointments Widget',
            'view_dashboard_orders' => 'Dashboard: Orders Widget',
            'view_dashboard_products' => 'Dashboard: Products Widget',
            'view_dashboard_services' => 'Dashboard: Services Widget',
            'view_dashboard_revenue' => 'Dashboard: Revenue Widget',
            'view_dashboard_schedule' => 'Dashboard: Schedule Widget',

            // HR Management
            'view_hr_departments' => 'View Departments',
            'manage_hr_departments' => 'Manage Departments',
            'view_hr_positions' => 'View Positions',
            'manage_hr_positions' => 'Manage Positions',
            'view_hr_employees' => 'View Employees',
            'manage_hr_employees' => 'Manage Employees',
            'view_hr_schedules' => 'View Work Schedules',
            'manage_hr_schedules' => 'Manage Work Schedules',
            'manage_hr_payroll_config' => 'Manage Payroll Config',

            // Attendance
            'view_hr_attendance' => 'View Attendance',
            'manage_hr_attendance' => 'Manage Attendance',
            'clock_in_out' => 'Clock In/Out',

            // Leave Management
            'view_hr_leave_types' => 'View Leave Types',
            'manage_hr_leave_types' => 'Manage Leave Types',
            'view_hr_leaves' => 'View Leave Requests',
            'manage_hr_leaves' => 'Approve/Reject Leaves',
            'request_leave' => 'Request Leave',
            'view_own_leaves' => 'View Own Leaves',

            // Payroll
            'view_hr_salary_components' => 'View Salary Components',
            'manage_hr_salary_components' => 'Manage Salary Components',
            'view_hr_payroll' => 'View Payroll',
            'manage_hr_payroll' => 'Manage Payroll',
            'approve_hr_payroll' => 'Approve Payroll',
            'release_hr_payroll' => 'Release Payroll',
            'view_hr_payslips' => 'View All Payslips',
            'view_own_payslips' => 'View Own Payslips',

            // Approval Hierarchy
            'view_approval_hierarchy' => 'View Approval Hierarchy',
            'manage_approval_hierarchy' => 'Manage Approval Hierarchy',

            // Platform Finance
            'view_platform_settings' => 'View Platform Settings',
            'manage_platform_settings' => 'Manage Platform Settings',
            'view_platform_finance' => 'View Platform Finance',
            'manage_platform_finance' => 'Manage Platform Finance',
            'view_platform_subscriptions' => 'View Platform Subscriptions',

            // Tenant Finance
            'view_tenant_finance' => 'View Tenant Finance',
            'view_tenant_commissions' => 'View Tenant Commissions',
            'manage_tenant_subscription' => 'Manage Subscription',
            'view_own_commissions' => 'View Own Commissions',
            'view_discovery_analytics' => 'View Discovery Analytics',

            // CRM
            'view_crm_customers' => 'View CRM Customers',
            'manage_crm_customers' => 'Manage CRM Customers',
            'view_crm_interactions' => 'View CRM Interactions',
            'manage_crm_interactions' => 'Manage CRM Interactions',
            'view_crm_tasks' => 'View CRM Tasks',
            'manage_crm_tasks' => 'Manage CRM Tasks',
            'manage_crm_tags' => 'Manage CRM Tags',
            'view_crm_reports' => 'View CRM Reports',
            'view_crm_conversations' => 'View Support Conversations',
            'manage_crm_conversations' => 'Manage Support Conversations',

            // Recruitment
            'view_hr_job_postings' => 'View Job Postings',
            'manage_hr_job_postings' => 'Manage Job Postings',
            'view_hr_applications' => 'View Applications',
            'manage_hr_applications' => 'Manage Applications',
            'view_hr_interviews' => 'View Interviews',
            'manage_hr_interviews' => 'Manage Interviews',

            // Support Tickets
            'view_support_tickets' => 'View All Support Tickets',
            'manage_support_tickets' => 'Manage Support Tickets',
            'create_support_ticket' => 'Create Support Ticket',
            'view_own_support_tickets' => 'View Own Support Tickets',

            // SCM
            'view_scm_suppliers' => 'View Suppliers',
            'manage_scm_suppliers' => 'Manage Suppliers',
            'view_scm_purchase_orders' => 'View Purchase Orders',
            'manage_scm_purchase_orders' => 'Manage Purchase Orders',
            'approve_scm_purchase_orders' => 'Approve Purchase Orders',
            'receive_scm_stock' => 'Receive Stock',
            'view_scm_stock_movements' => 'View Stock Movements',
            'manage_scm_stock_adjustments' => 'Manage Stock Adjustments',
        ];

        // Fallback: convert underscore name to title case
        return $labels[$permission] ?? ucwords(str_replace('_', ' ', $permission));
    }
}
