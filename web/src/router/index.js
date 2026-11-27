import { createRouter, createWebHistory } from 'vue-router'
import { useAuthStore } from '@/stores/auth'

const router = createRouter({
  history: createWebHistory(import.meta.env.BASE_URL),
  routes: [
    {
      path: '/welcome',
      name: 'landing',
      component: () => import('@/views/LandingPage.vue'),
      meta: { public: true }
    },
    {
      path: '/login',
      name: 'login',
      component: () => import('@/views/LoginView.vue'),
      meta: { requiresGuest: true }
    },
    {
      path: '/register',
      name: 'register',
      component: () => import('@/views/RegisterView.vue'),
      meta: { requiresGuest: true }
    },
    {
      path: '/forgot-password',
      name: 'forgot-password',
      component: () => import('@/views/ForgotPasswordView.vue'),
      meta: { requiresGuest: true }
    },
    {
      path: '/reset-password',
      name: 'reset-password',
      component: () => import('@/views/ResetPasswordView.vue'),
      meta: { requiresGuest: true }
    },
    {
      path: '/invitation/:token',
      name: 'invitation-register',
      component: () => import('@/views/InvitationRegisterView.vue'),
      meta: { requiresGuest: true }
    },
    {
      path: '/careers',
      name: 'careers',
      component: () => import('@/views/CareersView.vue'),
      meta: { public: true }
    },
    {
      path: '/careers/:id',
      name: 'career-detail',
      component: () => import('@/views/CareerDetailView.vue'),
      meta: { public: true }
    },
    // ========== PUBLIC MARKETPLACE ROUTES (No auth required) ==========
    {
      path: '/marketplace',
      component: () => import('@/layouts/PublicLayout.vue'),
      meta: { public: true },
      children: [
        {
          path: '',
          name: 'marketplace-home',
          component: () => import('@/views/public/MarketplaceHome.vue'),
        },
        {
          path: 'dermatologists',
          name: 'public-dermatologists',
          component: () => import('@/views/public/PublicDermatologistsList.vue'),
        },
        {
          path: 'dermatologists/:id',
          name: 'public-dermatologist-detail',
          component: () => import('@/views/public/PublicDermatologistDetail.vue'),
        },
        {
          path: 'products',
          name: 'public-products',
          component: () => import('@/views/public/PublicProductsBrowse.vue'),
        },
        {
          path: 'products/:id',
          name: 'public-product-detail',
          component: () => import('@/views/public/PublicProductDetail.vue'),
        },
        {
          path: 'services',
          name: 'public-services',
          component: () => import('@/views/public/PublicServicesBrowse.vue'),
        },
        {
          path: 'services/:id',
          name: 'public-service-detail',
          component: () => import('@/views/public/PublicServiceDetail.vue'),
        },
        {
          path: 'clinics/:clinicId',
          name: 'public-clinic-storefront',
          component: () => import('@/views/marketplace/ClinicStorefront.vue'),
        },
      ]
    },
    {
      path: '/email-verification',
      name: 'email-verification',
      component: () => import('@/views/EmailVerificationView.vue'),
      meta: { requiresAuth: true }
    },
    {
      path: '/unauthorized',
      name: 'unauthorized',
      component: () => import('@/views/UnauthorizedView.vue'),
      meta: { requiresAuth: true }
    },
    {
      path: '/clinic-setup',
      name: 'clinic-setup',
      component: () => import('@/views/owner/ClinicSetupWizard.vue'),
      meta: { requiresAuth: true, roles: ['owner'] }
    },
    {
      path: '/clinic-pending',
      name: 'clinic-pending',
      component: () => import('@/views/owner/ClinicPendingReview.vue'),
      meta: { requiresAuth: true, roles: ['owner'] }
    },
    {
      path: '/',
      component: () => import('@/layouts/DashboardLayout.vue'),
      meta: { requiresAuth: true },
      children: [
        {
          path: '',
          name: 'dashboard',
          component: () => import('@/views/DashboardView.vue')
        },
        // Legacy redirects → /hr/employees
        {
          path: 'employees',
          redirect: '/hr/employees'
        },
        {
          path: 'team',
          redirect: '/hr/employees'
        },
        // Super Admin only routes
        {
          path: 'credentials',
          name: 'credentials',
          component: () => import('@/views/CredentialsListView.vue'),
          meta: { roles: ['platform_admin'] }
        },
        {
          path: 'credentials/:id',
          name: 'credential-detail',
          component: () => import('@/views/CredentialDetailView.vue'),
          meta: { roles: ['platform_admin'] }
        },
        // RBAC Management - Owner, Clinic Admin, and Super Admin
        {
          path: 'roles',
          name: 'roles',
          component: () => import('@/views/roles/RolesListView.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager'] }
        },
        // Audit Logs
        {
          path: 'audit-logs',
          name: 'audit-logs',
          component: () => import('@/views/audit/AuditLogsListView.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager'], permissions: ['view_audit_logs'] }
        },
        // Analytics Dashboard - Owner, Clinic Admin, Dermatologist, and Super Admin
        {
          path: 'analytics',
          name: 'analytics',
          component: () => import('@/views/analytics/AnalyticsView.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager', 'dermatologist'], permissions: ['view_dashboard_consultations', 'view_dashboard_revenue'] }
        },
        // Tenant Management - Super Admin only
        {
          path: 'tenants',
          name: 'tenants',
          component: () => import('@/views/tenants/TenantsListView.vue'),
          meta: { roles: ['platform_admin'] }
        },
        {
          path: 'tenants/:id',
          name: 'tenant-detail',
          component: () => import('@/views/tenants/TenantDetailView.vue'),
          meta: { roles: ['platform_admin'] }
        },
        // Clinic Admin routes (also accessible via permissions)
        {
          path: 'products',
          name: 'products',
          component: () => import('@/views/products/ProductsList.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager'], permissions: ['manage_products', 'view_products'] }
        },
        {
          path: 'products/create',
          name: 'product-create',
          component: () => import('@/views/products/ProductCreate.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager'], permissions: ['manage_products'] }
        },
        {
          path: 'products/:id/edit',
          name: 'product-edit',
          component: () => import('@/views/products/ProductEdit.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager'], permissions: ['manage_products'] }
        },
        {
          path: 'services',
          name: 'services',
          component: () => import('@/views/services/ServicesList.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager'], permissions: ['manage_services', 'view_services'] }
        },
        {
          path: 'services/create',
          name: 'service-create',
          component: () => import('@/views/services/ServiceCreate.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager'], permissions: ['manage_services'] }
        },
        {
          path: 'services/:id/edit',
          name: 'service-edit',
          component: () => import('@/views/services/ServiceEdit.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager'], permissions: ['manage_services'] }
        },
        {
          path: 'services/:id/schedule',
          name: 'service-schedule',
          component: () => import('@/views/services/ServiceScheduleSettings.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager'], permissions: ['manage_service_schedule'] }
        },
        {
          path: 'appointments',
          name: 'appointments',
          component: () => import('@/views/appointments/AppointmentsList.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager'], permissions: ['manage_appointments', 'view_clinic_appointments'] }
        },
        {
          path: 'appointments/:id',
          name: 'appointment-detail',
          component: () => import('@/views/appointments/AppointmentDetail.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager'], permissions: ['manage_appointments', 'view_clinic_appointments'] }
        },
        {
          path: 'clinics',
          name: 'clinics',
          component: () => import('@/views/clinics/ClinicsList.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager'], permissions: ['manage_clinic', 'view_clinic'] }
        },
        {
          path: 'clinics/create',
          name: 'clinic-create',
          component: () => import('@/views/clinics/ClinicForm.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager'], permissions: ['manage_clinic'] }
        },
        {
          path: 'clinics/:id/edit',
          name: 'clinic-edit',
          component: () => import('@/views/clinics/ClinicForm.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager'], permissions: ['manage_clinic'] }
        },
        // Dermatologist routes
        {
          path: 'consultations',
          name: 'consultations',
          component: () => import('@/views/consultations/ConsultationsList.vue'),
          meta: { roles: ['owner', 'branch_manager', 'dermatologist'], permissions: ['view_all_consultations', 'view_assigned_consultations'], requiresVerification: true, requiresMedicalStaff: true }
        },
        {
          path: 'referrals',
          name: 'referrals',
          component: () => import('@/views/consultations/ReferralsList.vue'),
          meta: { roles: ['owner', 'dermatologist'], permissions: ['view_all_consultations', 'view_assigned_consultations'], requiresVerification: true }
        },
        {
          path: 'consultations/create',
          name: 'consultation-create',
          component: () => import('@/views/consultations/ConsultationCreate.vue'),
          meta: { roles: ['owner', 'branch_manager', 'dermatologist'], permissions: ['conduct_consultation'], requiresVerification: true, requiresMedicalStaff: true }
        },
        {
          path: 'consultations/:id',
          name: 'consultation-detail',
          component: () => import('@/views/consultations/ConsultationDetail.vue'),
          meta: { roles: ['owner', 'branch_manager', 'dermatologist'], permissions: ['view_all_consultations', 'view_assigned_consultations'], requiresVerification: true, requiresMedicalStaff: true }
        },
        {
          path: 'consultations/:id/video-call',
          name: 'dermatologist-video-call',
          component: () => import('@/views/consultations/VideoCall.vue'),
          meta: { roles: ['owner', 'branch_manager', 'dermatologist'], permissions: ['conduct_consultation'], requiresVerification: true, requiresMedicalStaff: true }
        },
        {
          path: 'consultations/:id/prescription/print',
          name: 'prescription-print',
          component: () => import('@/views/consultations/PrescriptionPrintView.vue'),
          meta: { roles: ['owner', 'branch_manager', 'dermatologist'], permissions: ['view_all_consultations', 'view_assigned_consultations'], requiresVerification: true, requiresMedicalStaff: true }
        },
        // Schedule Management Routes (Dermatologist)
        {
          path: 'schedule',
          name: 'schedule',
          component: () => import('@/views/schedule/ScheduleSettings.vue'),
          meta: { roles: ['dermatologist', 'owner'], permissions: ['manage_own_schedule'], requiresVerification: true }
        },
        {
          path: 'schedule/blocked-dates',
          name: 'schedule-blocked-dates',
          component: () => import('@/views/schedule/BlockedDates.vue'),
          meta: { roles: ['dermatologist', 'owner'], permissions: ['manage_own_schedule'], requiresVerification: true }
        },
        {
          path: 'schedule/consultations',
          name: 'schedule-consultations',
          component: () => import('@/views/schedule/UpcomingConsultations.vue'),
          meta: { roles: ['dermatologist'], permissions: ['view_assigned_consultations'] }
        },
        // Order Management Routes (Clinic Admin or users with permissions)
        {
          path: 'orders',
          name: 'orders',
          component: () => import('@/views/orders/OrdersList.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager'], permissions: ['manage_orders', 'view_clinic_orders'] }
        },
        {
          path: 'orders/:orderNumber',
          name: 'order-detail',
          component: () => import('@/views/orders/OrderDetail.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager'], permissions: ['manage_orders', 'view_clinic_orders'] }
        },

        // ========== CRM MODULE (Staff) ==========
        {
          path: 'crm',
          name: 'crm-dashboard',
          component: () => import('@/views/crm/CrmDashboard.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager'], permissions: ['view_crm_customers'] }
        },
        {
          path: 'crm/customers',
          name: 'crm-customers',
          component: () => import('@/views/crm/CustomerList.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager', 'dermatologist'], permissions: ['view_crm_customers'] }
        },
        {
          path: 'crm/customers/new',
          name: 'crm-customer-create',
          component: () => import('@/views/crm/CustomerForm.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager'], permissions: ['manage_crm_customers'] }
        },
        {
          path: 'crm/customers/:id',
          name: 'crm-customer-detail',
          component: () => import('@/views/crm/CustomerDetail.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager', 'dermatologist'], permissions: ['view_crm_customers'] }
        },
        {
          path: 'crm/customers/:id/edit',
          name: 'crm-customer-edit',
          component: () => import('@/views/crm/CustomerForm.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager'], permissions: ['manage_crm_customers'] }
        },
        {
          path: 'crm/tasks',
          name: 'crm-tasks',
          component: () => import('@/views/crm/CrmTaskList.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager'], permissions: ['view_crm_tasks'] }
        },

        {
          path: 'crm/reports',
          name: 'crm-reports',
          component: () => import('@/views/crm/CrmReports.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager'], permissions: ['view_crm_customers'] }
        },

        // ========== CRM CUSTOMER SERVICE CHAT (Staff) ==========
        {
          path: 'crm/conversations',
          name: 'crm-conversations',
          component: () => import('@/views/crm/ConversationList.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager'], permissions: ['view_crm_conversations'] }
        },
        {
          path: 'crm/conversations/:id',
          name: 'crm-conversation-chat',
          component: () => import('@/views/crm/ConversationChat.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager'], permissions: ['view_crm_conversations'] }
        },

        // ========== SCM MODULE (Staff) ==========
        {
          path: 'scm',
          name: 'scm-dashboard',
          component: () => import('@/views/scm/ScmDashboard.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager', 'clinic_admin', 'clinic_manager'], permissions: ['view_scm_suppliers'] }
        },
        {
          path: 'scm/suppliers',
          name: 'scm-suppliers',
          component: () => import('@/views/scm/SupplierList.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager', 'clinic_admin', 'clinic_manager'], permissions: ['view_scm_suppliers'] }
        },
        {
          path: 'scm/suppliers/:id',
          name: 'scm-supplier-detail',
          component: () => import('@/views/scm/SupplierDetail.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager', 'clinic_admin', 'clinic_manager'], permissions: ['view_scm_suppliers'] }
        },
        {
          path: 'scm/low-stock',
          name: 'scm-low-stock-summary',
          component: () => import('@/views/scm/LowStockSummary.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager', 'clinic_admin', 'clinic_manager'], permissions: ['view_scm_stock_movements'] }
        },
        {
          path: 'scm/purchase-orders',
          name: 'scm-purchase-orders',
          component: () => import('@/views/scm/PurchaseOrderList.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager', 'clinic_admin', 'clinic_manager'], permissions: ['view_scm_purchase_orders'] }
        },
        {
          path: 'scm/purchase-orders/new',
          name: 'scm-purchase-order-create',
          component: () => import('@/views/scm/PurchaseOrderForm.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager', 'clinic_admin', 'clinic_manager'], permissions: ['manage_scm_purchase_orders'] }
        },
        {
          path: 'scm/purchase-orders/:id',
          name: 'scm-purchase-order-detail',
          component: () => import('@/views/scm/PurchaseOrderDetail.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager', 'clinic_admin', 'clinic_manager'], permissions: ['view_scm_purchase_orders'] }
        },
        {
          path: 'scm/purchase-orders/:id/edit',
          name: 'scm-purchase-order-edit',
          component: () => import('@/views/scm/PurchaseOrderForm.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager', 'clinic_admin', 'clinic_manager'], permissions: ['manage_scm_purchase_orders'] }
        },
        {
          path: 'scm/stock-movements',
          name: 'scm-stock-movements',
          component: () => import('@/views/scm/StockMovementList.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager', 'clinic_admin', 'clinic_manager'], permissions: ['view_scm_stock_movements'] }
        },

        {
          path: 'scm/reports',
          name: 'scm-reports',
          component: () => import('@/views/scm/ScmReports.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager', 'clinic_admin', 'clinic_manager'], permissions: ['view_scm_stock_movements'] }
        },

        // ========== PLATFORM FINANCE ROUTES (Super Admin) ==========
        {
          path: 'platform/settings',
          name: 'platform-settings',
          component: () => import('@/views/admin/PlatformSettings.vue'),
          meta: { roles: ['platform_admin'], permissions: ['view_platform_settings', 'manage_platform_settings'] }
        },
        {
          path: 'platform/finance',
          name: 'platform-finance',
          component: () => import('@/views/admin/PlatformFinance.vue'),
          meta: { roles: ['platform_admin'], permissions: ['view_platform_finance'] }
        },
        {
          path: 'platform/subscriptions',
          name: 'platform-subscriptions',
          component: () => import('@/views/admin/PlatformSubscriptions.vue'),
          meta: { roles: ['platform_admin'], permissions: ['view_platform_subscriptions'] }
        },

        // ========== TENANT FINANCE ROUTES (Owner / Clinic Admin) ==========
        {
          path: 'finance',
          name: 'tenant-finance',
          component: () => import('@/views/owner/TenantFinance.vue'),
          meta: { roles: ['owner', 'branch_manager'], permissions: ['view_tenant_finance'] }
        },
        {
          path: 'finance/subscription',
          name: 'tenant-subscription',
          component: () => import('@/views/owner/TenantSubscription.vue'),
          meta: { roles: ['owner'], permissions: ['manage_tenant_subscription'] }
        },

        // ========== HR MODULE ROUTES ==========
        {
          path: 'hr',
          name: 'hr-dashboard',
          component: () => import('@/views/hr/HrDashboard.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager'], permissions: ['view_hr_employees'] }
        },
        {
          path: 'hr/positions',
          name: 'hr-positions',
          component: () => import('@/views/hr/PositionsList.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager'], permissions: ['view_hr_positions'] }
        },
        {
          path: 'hr/work-schedules',
          name: 'hr-work-schedules',
          component: () => import('@/views/hr/WorkSchedules.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager'], permissions: ['view_hr_schedules', 'manage_hr_schedules'] }
        },
        {
          path: 'hr/work-schedules/create',
          name: 'hr-work-schedule-create',
          component: () => import('@/views/hr/WorkScheduleForm.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager'], permissions: ['manage_hr_schedules'] }
        },
        {
          path: 'hr/work-schedules/:id/edit',
          name: 'hr-work-schedule-edit',
          component: () => import('@/views/hr/WorkScheduleForm.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager'], permissions: ['manage_hr_schedules'] }
        },
        {
          path: 'hr/employees',
          name: 'hr-employees',
          component: () => import('@/views/owner/EmployeesManagement.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager'], permissions: ['manage_clinic_staff', 'view_hr_employees'] }
        },
        {
          path: 'hr/employees/create',
          name: 'hr-employee-create',
          component: () => import('@/views/hr/EmployeeForm.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager'], permissions: ['manage_hr_employees'] }
        },
        {
          path: 'hr/employees/:id',
          name: 'hr-employee-detail',
          component: () => import('@/views/hr/EmployeeDetail.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager'], permissions: ['view_hr_employees'] }
        },
        {
          path: 'hr/employees/:id/edit',
          name: 'hr-employee-edit',
          component: () => import('@/views/hr/EmployeeForm.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager'], permissions: ['manage_hr_employees'] }
        },
        {
          path: 'hr/attendance',
          name: 'hr-attendance',
          component: () => import('@/views/hr/AttendanceList.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager', 'dermatologist', 'staff'], permissions: ['view_hr_attendance', 'clock_in_out'] }
        },
        {
          path: 'hr/attendance/clock',
          name: 'hr-attendance-clock',
          component: () => import('@/views/hr/AttendanceClock.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager', 'dermatologist', 'staff'], permissions: ['clock_in_out'] }
        },
        {
          path: 'hr/attendance/my',
          name: 'hr-my-attendance',
          component: () => import('@/views/hr/MyAttendance.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager', 'dermatologist', 'staff'], permissions: ['clock_in_out'] }
        },
        {
          path: 'hr/leave-types',
          name: 'hr-leave-types',
          component: () => import('@/views/hr/LeaveTypesList.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager'], permissions: ['view_hr_leave_types'] }
        },
        {
          path: 'hr/leaves',
          name: 'hr-leaves',
          component: () => import('@/views/hr/LeaveRequestsList.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager', 'dermatologist', 'staff'], permissions: ['view_hr_leaves', 'request_leave'] }
        },
        {
          path: 'hr/leave/request',
          name: 'hr-leave-request',
          component: () => import('@/views/hr/LeaveRequestForm.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager', 'dermatologist', 'staff'], permissions: ['request_leave'] }
        },
        {
          path: 'hr/leave/my',
          name: 'hr-my-leaves',
          component: () => import('@/views/hr/MyLeaves.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager', 'dermatologist', 'staff'], permissions: ['request_leave'] }
        },
        {
          path: 'hr/leave-balances',
          name: 'hr-leave-balances',
          component: () => import('@/views/hr/LeaveBalanceManagement.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager'], permissions: ['manage_hr_leaves'] }
        },
        {
          path: 'hr/salary-components',
          name: 'hr-salary-components',
          component: () => import('@/views/hr/SalaryComponentsList.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager'], permissions: ['view_hr_salary_components'] }
        },
        {
          path: 'hr/payroll-config',
          name: 'hr-payroll-config',
          component: () => import('@/views/hr/PayrollConfig.vue'),
          meta: { roles: ['platform_admin', 'owner'], permissions: ['manage_hr_payroll_config'] }
        },
        {
          path: 'hr/payroll',
          name: 'hr-payroll',
          component: () => import('@/views/hr/PayrollRunsList.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager'], permissions: ['view_hr_payroll'] }
        },
        {
          path: 'hr/payroll/new',
          name: 'hr-payroll-create',
          component: () => import('@/views/hr/PayrollCreate.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager'], permissions: ['manage_hr_payroll'] }
        },
        {
          path: 'hr/payroll/:id',
          name: 'hr-payroll-detail',
          component: () => import('@/views/hr/PayrollDetail.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager'], permissions: ['view_hr_payroll'] }
        },
        {
          path: 'hr/holidays',
          name: 'hr-holidays',
          component: () => import('@/views/hr/ClinicHolidaysList.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager'], permissions: ['view_clinic_holidays'] }
        },
        {
          path: 'hr/approval-hierarchy',
          name: 'hr-approval-hierarchy',
          component: () => import('@/views/hr/ApprovalHierarchyView.vue'),
          meta: { roles: ['platform_admin', 'owner'], permissions: ['view_approval_hierarchy'] }
        },
        {
          path: 'hr/my-payslips',
          name: 'hr-my-payslips',
          component: () => import('@/views/hr/MyPayslips.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager', 'dermatologist', 'staff'], permissions: ['view_own_payslips'] }
        },
        // ========== SUPPORT TICKET ROUTES ==========
        {
          path: 'support/tickets',
          name: 'support-tickets',
          component: () => import('@/views/hr/HrTicketList.vue'),
          meta: { permissions: ['view_support_tickets'] }
        },
        {
          path: 'support/tickets/:id',
          name: 'support-ticket-chat',
          component: () => import('@/views/hr/HrTicketChat.vue'),
          meta: { permissions: ['view_support_tickets'] }
        },
        {
          path: 'support/my-tickets',
          name: 'support-my-tickets',
          component: () => import('@/views/hr/HrMyTickets.vue'),
          meta: { permissions: ['view_own_support_tickets', 'create_support_ticket'] }
        },
        {
          path: 'support/my-tickets/:id',
          name: 'support-my-ticket-chat',
          component: () => import('@/views/hr/HrMyTicketChat.vue'),
          meta: { permissions: ['view_own_support_tickets'] }
        },
        // Legacy redirects for old HR helpdesk paths
        {
          path: 'hr/helpdesk/tickets',
          redirect: '/support/tickets'
        },
        {
          path: 'hr/helpdesk/tickets/:id',
          redirect: to => `/support/tickets/${to.params.id}`
        },
        {
          path: 'hr/helpdesk/my-tickets',
          redirect: '/support/my-tickets'
        },
        {
          path: 'hr/helpdesk/my-tickets/:id',
          redirect: to => `/support/my-tickets/${to.params.id}`
        },

        // ========== HR RECRUITMENT ROUTES ==========
        {
          path: 'hr/recruitment',
          name: 'hr-recruitment',
          component: () => import('@/views/hr/JobPostingsList.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager'], permissions: ['view_hr_job_postings'] }
        },
        {
          path: 'hr/recruitment/create',
          name: 'hr-job-posting-create',
          component: () => import('@/views/hr/JobPostingForm.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager'], permissions: ['manage_hr_job_postings'] }
        },
        {
          path: 'hr/recruitment/:id',
          name: 'hr-job-posting-detail',
          component: () => import('@/views/hr/JobPostingDetail.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager'], permissions: ['view_hr_job_postings'] }
        },
        {
          path: 'hr/recruitment/:id/edit',
          name: 'hr-job-posting-edit',
          component: () => import('@/views/hr/JobPostingForm.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager'], permissions: ['manage_hr_job_postings'] }
        },
        {
          path: 'hr/applications/:id',
          name: 'hr-application-detail',
          component: () => import('@/views/hr/ApplicationDetail.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager'], permissions: ['view_hr_applications'] }
        },
        {
          path: 'hr/interviews',
          name: 'hr-interviews',
          component: () => import('@/views/hr/InterviewSchedule.vue'),
          meta: { roles: ['platform_admin', 'owner', 'branch_manager'], permissions: ['view_hr_interviews'] }
        },

        // ========== PATIENT MARKETPLACE / DISCOVERY ROUTES ==========
        {
          path: 'discover',
          name: 'discover',
          component: () => import('@/views/marketplace/MarketplaceHome.vue'),
          meta: { roles: ['patient'] }
        },
        {
          path: 'discover/dermatologists',
          name: 'discover-dermatologists',
          component: () => import('@/views/marketplace/DermatologistsList.vue'),
          meta: { roles: ['patient'] }
        },
        {
          path: 'discover/dermatologists/:id',
          name: 'discover-dermatologist-detail',
          component: () => import('@/views/marketplace/DermatologistDetail.vue'),
          meta: { roles: ['patient'] }
        },
        {
          path: 'discover/products',
          name: 'discover-products',
          component: () => import('@/views/marketplace/ProductsBrowse.vue'),
          meta: { roles: ['patient'] }
        },
        {
          path: 'discover/products/:id',
          name: 'discover-product-detail',
          component: () => import('@/views/marketplace/ProductDetail.vue'),
          meta: { roles: ['patient'] }
        },
        {
          path: 'discover/services',
          name: 'discover-services',
          component: () => import('@/views/marketplace/ServicesBrowse.vue'),
          meta: { roles: ['patient'] }
        },
        {
          path: 'discover/services/:id',
          name: 'discover-service-detail',
          component: () => import('@/views/marketplace/ServiceDetail.vue'),
          meta: { roles: ['patient'] }
        },
        
        {
          path: 'discover/clinics/:clinicId',
          name: 'discover-clinic-storefront',
          component: () => import('@/views/marketplace/ClinicStorefront.vue'),
          meta: { roles: ['patient'] }
        },

        // ========== PATIENT CONSULTATION ROUTES ==========
        {
          path: 'my-consultations',
          name: 'my-consultations',
          component: () => import('@/views/patient/PatientConsultationsList.vue'),
          meta: { roles: ['patient'] }
        },
        {
          path: 'my-consultations/book/:dermatologistId',
          name: 'book-consultation',
          component: () => import('@/views/patient/BookConsultation.vue'),
          meta: { roles: ['patient'] }
        },
        {
          path: 'my-consultations/:id',
          name: 'my-consultation-detail',
          component: () => import('@/views/patient/PatientConsultationDetail.vue'),
          meta: { roles: ['patient'] }
        },
        {
          path: 'my-consultations/:id/chat',
          name: 'consultation-chat',
          component: () => import('@/views/patient/ConsultationChat.vue'),
          meta: { roles: ['patient'] }
        },
        {
          path: 'my-consultations/:id/video-call',
          name: 'patient-video-call',
          component: () => import('@/views/consultations/VideoCall.vue'),
          meta: { roles: ['patient'] }
        },
        {
          path: 'my-consultations/:id/diagnosis',
          name: 'consultation-diagnosis',
          component: () => import('@/views/patient/DiagnosisView.vue'),
          meta: { roles: ['patient'] }
        },
        {
          path: 'my-consultations/:id/prescription/print',
          name: 'patient-prescription-print',
          component: () => import('@/views/consultations/PrescriptionPrintView.vue'),
          meta: { roles: ['patient'] }
        },
        
        {
          path: 'medical-records',
          name: 'medical-records',
          component: () => import('@/views/patient/MedicalHistory.vue'),
          meta: { roles: ['patient'] }
        },

        // ========== PATIENT APPOINTMENT ROUTES ==========
        {
          path: 'my-appointments',
          name: 'my-appointments',
          component: () => import('@/views/patient/PatientAppointmentsList.vue'),
          meta: { roles: ['patient'] }
        },
        {
          path: 'my-appointments/book',
          name: 'book-appointment',
          component: () => import('@/views/patient/BookAppointment.vue'),
          meta: { roles: ['patient'] }
        },
        {
          path: 'my-appointments/:id',
          name: 'my-appointment-detail',
          component: () => import('@/views/patient/PatientAppointmentDetail.vue'),
          meta: { roles: ['patient'] }
        },
        
        // ========== PATIENT CART & ORDERS ROUTES ==========
        {
          path: 'cart',
          name: 'cart',
          component: () => import('@/views/patient/CartView.vue'),
          meta: { roles: ['patient'] }
        },
        {
          path: 'checkout',
          name: 'checkout',
          component: () => import('@/views/patient/CheckoutView.vue'),
          meta: { roles: ['patient'] }
        },
        {
          path: 'my-orders',
          name: 'my-orders',
          component: () => import('@/views/patient/PatientOrdersList.vue'),
          meta: { roles: ['patient'] }
        },
        {
          path: 'my-orders/:orderNumber',
          name: 'my-order-detail',
          component: () => import('@/views/patient/PatientOrderDetail.vue'),
          meta: { roles: ['patient'] }
        },
        
        // ========== PATIENT SUPPORT ROUTES ==========
        {
          path: 'support',
          name: 'support-conversations',
          component: () => import('@/views/patient/SupportConversations.vue'),
          meta: { roles: ['patient'] }
        },
        {
          path: 'support/:id',
          name: 'support-chat',
          component: () => import('@/views/patient/SupportChat.vue'),
          meta: { roles: ['patient'] }
        },

        // ========== PATIENT PROFILE & SETTINGS ROUTES ==========
        {
          path: 'profile',
          name: 'profile',
          component: () => import('@/views/patient/ProfileView.vue'),
          meta: { roles: ['patient'] }
        },
        {
          path: 'address-book',
          name: 'address-book',
          component: () => import('@/views/patient/AddressBookView.vue'),
          meta: { roles: ['patient'] }
        },
        {
          path: 'symptom-checker',
          name: 'symptom-checker',
          component: () => import('@/views/patient/SymptomChecker.vue'),
          meta: { roles: ['patient'] }
        },
        {
          path: 'settings',
          name: 'settings',
          component: () => import('@/views/patient/SettingsView.vue'),
          meta: { roles: ['patient'] }
        },
        {
          path: 'notifications',
          name: 'notifications',
          component: () => import('@/views/patient/NotificationsView.vue'),
          meta: { roles: ['patient'] }
        },
        
        // ========== ADDITIONAL PATIENT ROUTES ==========
        {
          path: 'my-consultations/create',
          name: 'create-consultation',
          component: () => import('@/views/patient/CreateConsultation.vue'),
          meta: { roles: ['patient'] }
        },
        {
          path: 'my-consultations/:id/payment',
          name: 'consultation-payment',
          component: () => import('@/views/patient/ConsultationPayment.vue'),
          meta: { roles: ['patient'] }
        },
        {
          path: 'my-appointments/:id/payment',
          name: 'appointment-payment',
          component: () => import('@/views/patient/AppointmentPayment.vue'),
          meta: { roles: ['patient'] }
        },
        {
          path: 'my-appointments/:id/qr',
          name: 'appointment-qr',
          component: () => import('@/views/patient/QRCodeView.vue'),
          meta: { roles: ['patient'] }
        },
        {
          path: 'discover/services/:id/slots',
          name: 'service-slot-selection',
          component: () => import('@/views/patient/SlotSelection.vue'),
          meta: { roles: ['patient'] }
        },
        
        // ========== OWNER DERMATOLOGIST CREDENTIALS ==========
        {
          path: 'owner/dermatologist-credentials',
          name: 'owner-dermatologist-credentials',
          component: () => import('@/views/owner/OwnerDermatologistCredentials.vue'),
          meta: { roles: ['owner'], requiresAuth: true }
        },

        // ========== DERMATOLOGIST ROUTES ==========
        {
          path: 'credential-submission',
          name: 'credential-submission',
          component: () => import('@/views/dermatologist/CredentialSubmission.vue'),
          meta: { roles: ['dermatologist'] }
        },
        {
          path: 'dermatologist-profile',
          name: 'dermatologist-profile',
          component: () => import('@/views/dermatologist/DermatologistProfileView.vue'),
          meta: { roles: ['dermatologist'] }
        }
      ]
    }
  ]
})

// Navigation guards
router.beforeEach((to, from, next) => {
  const authStore = useAuthStore()
  
  // Redirect unauthenticated root visitors to public marketplace
  if (!authStore.isAuthenticated && to.path === '/' && !to.meta.public) {
    next('/marketplace')
    return
  }

  // Check authentication — redirect to login with return URL
  if (to.meta.requiresAuth && !authStore.isAuthenticated) {
    next({ path: '/login', query: { redirect: to.fullPath } })
    return
  }
  
  // Check guest routes
  if (to.meta.requiresGuest && authStore.isAuthenticated) {
    next('/')
    return
  }

  // Redirect authenticated users away from landing page
  if (to.name === 'landing' && authStore.isAuthenticated) {
    next('/')
    return
  }
  
  // Public routes (marketplace) are always accessible regardless of auth state
  if (to.matched.some(record => record.meta.public)) {
    next()
    return
  }

  // Super admin bypasses all owner-specific redirects
  if (authStore.isSuperAdmin) {
    // Skip to role/permission checks
  } else {
    // Redirect owners with pending clinic to waiting page (check FIRST before clinic-setup)
    if (authStore.isAuthenticated && authStore.ownerClinicPendingReview) {
      const allowedPaths = ['/clinic-pending', '/login', '/logout']
      if (!allowedPaths.some(path => to.path.startsWith(path))) {
        next('/clinic-pending')
        return
      }
    }
    
    // Redirect owners to clinic-setup if they haven't completed setup
    // Skip if already on clinic-setup page or logout-related routes
    if (authStore.isAuthenticated && authStore.ownerNeedsClinicSetup) {
      const allowedPaths = ['/clinic-setup', '/login', '/logout', '/register']
      if (!allowedPaths.some(path => to.path.startsWith(path))) {
        next('/clinic-setup')
        return
      }
    }
  }
  
  // Redirect patients to discover page instead of dashboard
  if (authStore.isAuthenticated && to.name === 'dashboard') {
    const userRoles = authStore.user?.roles || []
    const userType = authStore.user?.user_type
    if (userRoles.includes('patient') || userType === 'patient') {
      next('/discover')
      return
    }
  }

  // Check if route requires dermatologist verification
  if (to.meta.requiresVerification && authStore.isAuthenticated) {
    const isDermatologist = authStore.user?.roles?.includes('dermatologist') || authStore.user?.user_type === 'dermatologist'
    if (isDermatologist && !authStore.isDermatologistVerified) {
      next('/credential-submission')
      return
    }
  }

  // Patient consultations hold medical records — restrict to licensed, verified medical staff.
  // Non-medical owners/branch managers get oversight via Dashboard & Analytics instead.
  if (to.meta.requiresMedicalStaff && authStore.isAuthenticated && !authStore.canAccessConsultations) {
    next('/unauthorized')
    return
  }

  // Check role-based OR permission-based access
  const requiredRoles = to.meta.roles || []
  const requiredPermissions = to.meta.permissions || []
  
  if (requiredRoles.length > 0 || requiredPermissions.length > 0) {
    const userRoles = authStore.user?.roles || []
    const userType = authStore.user?.user_type
    const userPermissions = authStore.user?.permissions || []
    const accessLevel = authStore.user?.access_level
    
    // Users with access_level = 0 bypass all RBAC checks
    if (accessLevel === 0) {
      next()
      return
    }
    
    // Super admin always has access
    if (userRoles.includes('platform_admin') || userType === 'platform_admin') {
      next()
      return
    }
    
    // Check if user has any of the required roles
    const hasRole = requiredRoles.length > 0 && requiredRoles.some(role => 
      userRoles.includes(role) || userType === role
    )
    
    // Check if user has any of the required permissions
    const hasPermission = requiredPermissions.length > 0 && requiredPermissions.some(perm =>
      userPermissions.includes(perm)
    )
    
    // User needs either the role OR the permission
    if (!hasRole && !hasPermission) {
      next('/')
      return
    }
  }
  
  next()
})

export default router
