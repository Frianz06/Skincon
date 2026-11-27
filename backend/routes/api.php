<?php

use App\Http\Controllers\Api\AnalyticsController;
use App\Http\Controllers\Api\AppointmentController;
use App\Http\Controllers\Api\AuditController;
use App\Http\Controllers\Api\AuthController;
use App\Http\Controllers\Api\DssController;
use App\Http\Controllers\Api\AddressController;
use App\Http\Controllers\Api\CartController;
use App\Http\Controllers\Api\ClinicHolidayController;
use App\Http\Controllers\Api\ClinicSetupController;
use App\Http\Controllers\Api\ConsultationController;
use App\Http\Controllers\Api\CredentialController;
use App\Http\Controllers\Api\DashboardController;
use App\Http\Controllers\Api\DermatologistController;
use App\Http\Controllers\Api\DiagnosisController;
use App\Http\Controllers\Api\InvitationController;
use App\Http\Controllers\Api\MessageController;
use App\Http\Controllers\Api\OrderController;
use App\Http\Controllers\Api\PaymentController;
use App\Http\Controllers\Api\PatientSupportController;
use App\Http\Controllers\Api\PlatformFinanceController;
use App\Http\Controllers\Api\PlatformSettingsController;
use App\Http\Controllers\Api\CrmConversationController;
use App\Http\Controllers\Api\CrmChatController;
use App\Http\Controllers\Api\CrmCustomerController;
use App\Http\Controllers\Api\CrmTagController;
use App\Http\Controllers\Api\CrmInteractionController;
use App\Http\Controllers\Api\CrmTaskController;
use App\Http\Controllers\Api\ProfileController;
use App\Http\Controllers\Api\RoleController;
use App\Http\Controllers\Api\ScheduleController;
use App\Http\Controllers\Api\ServiceScheduleController;
use App\Http\Controllers\Api\TenantController;
use App\Http\Controllers\Api\TenantFinanceController;
use App\Http\Controllers\Api\Hr\HrPositionController;
use App\Http\Controllers\Api\Hr\HrEmployeeController;
use App\Http\Controllers\Api\Hr\HrAttendanceController;
use App\Http\Controllers\Api\Hr\HrLeaveTypeController;
use App\Http\Controllers\Api\Hr\HrLeaveController;
use App\Http\Controllers\Api\Hr\HrPayrollController;
use App\Http\Controllers\Api\Hr\HrSalaryComponentController;
use App\Http\Controllers\Api\Hr\HrPayslipController;
use App\Http\Controllers\Api\Hr\HrTicketController;
use App\Http\Controllers\Api\Hr\HrTicketChatController;
use App\Http\Controllers\Api\Hr\HrMyTicketsController;
use App\Http\Controllers\Api\Hr\HrApprovalHierarchyController;
use App\Http\Controllers\Api\Hr\HrJobPostingController;
use App\Http\Controllers\Api\Hr\HrApplicationController;
use App\Http\Controllers\Api\Hr\HrInterviewController;
use App\Http\Controllers\Api\Hr\HrWorkScheduleController;
use App\Http\Controllers\Api\Hr\HrPayrollConfigController;
use App\Http\Controllers\Api\ScmSupplierController;
use App\Http\Controllers\Api\ScmPurchaseOrderController;
use App\Http\Controllers\Api\ScmStockMovementController;
use App\Http\Controllers\Api\CrmReportController;
use App\Http\Controllers\Api\ScmReportController;
use App\Http\Controllers\ClinicController;
use App\Http\Controllers\ProductController;
use App\Http\Controllers\ServiceController;
use Illuminate\Support\Facades\Route;

/*
|--------------------------------------------------------------------------
| API Routes
|--------------------------------------------------------------------------
*/

// Public routes
Route::prefix('auth')->group(function () {
    Route::post('/register', [AuthController::class, 'register']);
    Route::post('/login', [AuthController::class, 'login']);
    Route::post('/forgot-password', [AuthController::class, 'forgotPassword']);
    Route::post('/reset-password', [AuthController::class, 'resetPassword']);
    Route::get('/email/verify/{id}/{hash}', [AuthController::class, 'verifyEmail'])
        ->name('verification.verify');
});

// Public invitation verification routes
Route::prefix('invitations')->group(function () {
    Route::get('/verify/{token}', [InvitationController::class, 'verify']);
    Route::post('/accept/{token}', [InvitationController::class, 'accept']);
});

// Public recruitment routes (no auth required)
Route::prefix('recruitment')->group(function () {
    Route::get('/postings', [HrJobPostingController::class, 'publicIndex']);
    Route::get('/postings/{id}', [HrJobPostingController::class, 'publicShow']);
    Route::post('/postings/{id}/apply', [HrApplicationController::class, 'publicApply']);
});

// ========== PUBLIC MARKETPLACE ROUTES (No auth required) ==========
Route::prefix('public')->group(function () {
    // Products
    Route::get('/products', [ProductController::class, 'index']);
    Route::get('/products/categories', [ProductController::class, 'categories']);
    Route::get('/products/{product}', [ProductController::class, 'show']);
    Route::get('/products/{product}/reviews', [ProductController::class, 'reviews']);

    // Dermatologists
    Route::get('/dermatologists', [DermatologistController::class, 'index']);
    Route::get('/dermatologists/specialties', [DermatologistController::class, 'specialties']);
    Route::get('/dermatologists/{id}', [DermatologistController::class, 'show']);
    Route::get('/dermatologists/{id}/reviews', [DermatologistController::class, 'reviews']);
    Route::get('/dermatologists/{id}/available-dates', [ScheduleController::class, 'availableDates']);
    Route::get('/dermatologists/{id}/available-slots', [ScheduleController::class, 'availableSlots']);

    // Services
    Route::get('/services', [ServiceController::class, 'index']);
    Route::get('/services/categories', [ServiceController::class, 'categories']);
    Route::get('/services/specialties', [ServiceController::class, 'specialties']);
    Route::get('/services/{service}', [ServiceController::class, 'show']);
    Route::get('/services/{service}/reviews', [ServiceController::class, 'reviews']);

    // Clinics
    Route::get('/clinics', [\App\Http\Controllers\ClinicController::class, 'index']);
    Route::get('/clinics/cities', [\App\Http\Controllers\ClinicController::class, 'cities']);
    Route::get('/clinics/provinces', [\App\Http\Controllers\ClinicController::class, 'provinces']);
    Route::get('/clinics/{clinic}/storefront', [\App\Http\Controllers\ClinicController::class, 'storefront']);
    Route::get('/clinics/{clinic}/booking-policy', [\App\Http\Controllers\ClinicController::class, 'bookingPolicy']);
});

// Protected routes
Route::middleware('auth:sanctum')->group(function () {

    // Auth routes
    Route::prefix('auth')->group(function () {
        Route::post('/logout', [AuthController::class, 'logout']);
        Route::get('/me', [AuthController::class, 'me']);
        Route::post('/email/resend-verification', [AuthController::class, 'resendVerification']);
    });

    // Credential routes (for dermatologists/clinic admins submitting credentials)
    Route::prefix('credentials')->group(function () {
        Route::post('/submit', [CredentialController::class, 'submit']);
        Route::get('/status', [CredentialController::class, 'status']);
    });

    // Clinic Setup routes (for owners setting up their clinic)
    Route::prefix('clinic-setup')->middleware('can:manage_clinic_settings')->group(function () {
        Route::get('/status', [ClinicSetupController::class, 'status']);
        Route::post('/clinic-info', [ClinicSetupController::class, 'saveClinicInfo']);
        Route::post('/logo', [ClinicSetupController::class, 'uploadLogo']);
        Route::post('/documents', [ClinicSetupController::class, 'uploadDocuments']);
        Route::post('/submit', [ClinicSetupController::class, 'submit']);
        Route::post('/dermatologist-credentials', [ClinicSetupController::class, 'submitDermatologistCredentials']);
    });

    // Invitation management routes
    Route::prefix('invitations')->middleware('can:manage_clinic_staff')->group(function () {
        Route::get('/', [InvitationController::class, 'index']);
        Route::post('/', [InvitationController::class, 'store']);
        Route::post('/{id}/resend', [InvitationController::class, 'resend']);
        Route::delete('/{id}', [InvitationController::class, 'destroy']);
    });

    // Team management routes
    Route::prefix('team')->middleware('can:manage_clinic_staff')->group(function () {
        Route::get('/', [InvitationController::class, 'teamMembers']);
        Route::put('/members/{memberId}', [InvitationController::class, 'updateMember']);
        Route::delete('/{memberId}', [InvitationController::class, 'removeMember']);
    });

    // Dashboard route - returns widgets based on user permissions (RBAC-controlled)
    Route::get('/dashboard', [DashboardController::class, 'index']);

    // Analytics routes - trend data for charts (RBAC-controlled)
    Route::prefix('analytics')->group(function () {
        Route::get('/summary', [AnalyticsController::class, 'summary']);
        Route::get('/consultations/trends', [AnalyticsController::class, 'consultationTrends']);
        Route::get('/consultations/distribution', [AnalyticsController::class, 'consultationDistribution']);
        Route::get('/revenue/trends', [AnalyticsController::class, 'revenueTrends']);
        Route::get('/orders/distribution', [AnalyticsController::class, 'orderDistribution']);
        Route::get('/users/growth', [AnalyticsController::class, 'userGrowth']);
    });

    // Patient specific routes (aliases for frontend compatibility)
    Route::prefix('patient')->middleware('role:patient')->group(function () {
        // Profile
        Route::get('/profile', [ProfileController::class, 'show']);
        Route::put('/profile', [ProfileController::class, 'update']);
        Route::put('/profile/medical', [ProfileController::class, 'updatePatientProfile']);
        Route::post('/profile/avatar', [ProfileController::class, 'uploadPhoto']);
        Route::put('/profile/password', [ProfileController::class, 'changePassword']);

        // Consultations
        Route::get('/consultations', [ConsultationController::class, 'index']);
        Route::post('/consultations', [ConsultationController::class, 'store']);
        Route::get('/consultations/{consultation}', [ConsultationController::class, 'show']);
        Route::post('/consultations/{consultation}/cancel', [ConsultationController::class, 'cancel']);
        Route::post('/consultations/{consultation}/confirm-payment', [ConsultationController::class, 'confirmPayment']);
        Route::post('/consultations/{consultation}/create-payment', [ConsultationController::class, 'createPaymentSession']);
        Route::post('/consultations/{consultation}/verify-payment', [ConsultationController::class, 'verifyPayment']);
        Route::get('/consultations/{consultationId}/messages', [MessageController::class, 'index']);
        Route::post('/consultations/{consultationId}/messages', [MessageController::class, 'store']);
        Route::get('/consultations/{consultation}/diagnosis', [DiagnosisController::class, 'show']);

        // Appointments
        Route::get('/appointments', [AppointmentController::class, 'index']);
        Route::post('/appointments', [AppointmentController::class, 'store']);
        Route::get('/appointments/{id}', [AppointmentController::class, 'show']);
        Route::post('/appointments/{id}/cancel', [AppointmentController::class, 'cancel']);
        Route::post('/appointments/{id}/rate', [AppointmentController::class, 'rate']);
        Route::post('/appointments/{id}/mark-cash-payment', [AppointmentController::class, 'markCashPayment']);
        Route::post('/appointments/{id}/create-payment', [AppointmentController::class, 'createPaymentSession']);
        Route::post('/appointments/{id}/verify-payment', [AppointmentController::class, 'verifyPayment']);

        // Orders
        Route::get('/orders', [OrderController::class, 'index']);

        // Medical records
        Route::get('/medical-records', [DiagnosisController::class, 'patientHistory']);

        // Support conversations
        Route::prefix('support/conversations')->group(function () {
            Route::get('/', [PatientSupportController::class, 'index']);
            Route::post('/', [PatientSupportController::class, 'store']);
            Route::get('/unread-count', [PatientSupportController::class, 'unreadCount']);
            Route::get('/{id}', [PatientSupportController::class, 'show']);
            Route::get('/{id}/messages', [PatientSupportController::class, 'messages']);
            Route::post('/{id}/messages', [PatientSupportController::class, 'sendMessage']);
        });
    });

    // Admin routes - Super Admin only
    Route::prefix('admin')->middleware('role:platform_admin')->group(function () {
        // Tenant management (for multi-tenancy)
        Route::prefix('tenants')->group(function () {
            Route::get('/', [TenantController::class, 'index']);
            Route::get('/list', [TenantController::class, 'list']); // Simple list for dropdowns
            Route::get('/statistics', [TenantController::class, 'statistics']);
            Route::post('/', [TenantController::class, 'store']);
            Route::get('/{id}', [TenantController::class, 'show']);
            Route::put('/{id}', [TenantController::class, 'update']);
            Route::delete('/{id}', [TenantController::class, 'destroy']);
            Route::post('/{id}/activate', [TenantController::class, 'activate']);
            Route::post('/{id}/deactivate', [TenantController::class, 'deactivate']);
            Route::get('/{id}/users', [TenantController::class, 'users']);
        });

        // Credential management
        Route::get('/credentials', [CredentialController::class, 'index']);
        Route::get('/credentials/{id}', [CredentialController::class, 'show']);
        Route::post('/credentials/{id}/approve', [CredentialController::class, 'approve']);
        Route::post('/credentials/{id}/reject', [CredentialController::class, 'reject']);

        // RBAC - Roles & Permissions Management
        Route::prefix('roles')->group(function () {
            Route::get('/', [RoleController::class, 'index']);
            Route::post('/', [RoleController::class, 'store']);
            Route::get('/permissions', [RoleController::class, 'permissions']);
            Route::get('/users', [RoleController::class, 'users']);
            Route::post('/assign', [RoleController::class, 'assignToUser']);
            Route::get('/{id}', [RoleController::class, 'show']);
            Route::put('/{id}', [RoleController::class, 'update']);
            Route::delete('/{id}', [RoleController::class, 'destroy']);
        });
    });

    // Clinic Admin routes (permission-gated, controllers enforce fine-grained access)
    Route::prefix('admin')->middleware('can:view_clinic')->group(function () {
        // Appointment Management
        Route::prefix('appointments')->group(function () {
            Route::get('/', [AppointmentController::class, 'clinicIndex']);
            Route::get('/statistics', [AppointmentController::class, 'statistics']);
            Route::get('/clinic-dermatologists', [AppointmentController::class, 'clinicDermatologists']);
            Route::get('/{id}', [AppointmentController::class, 'clinicShow']);
            Route::post('/{id}/confirm', [AppointmentController::class, 'confirm']);
            Route::post('/{id}/start', [AppointmentController::class, 'start']);
            Route::post('/{id}/complete', [AppointmentController::class, 'complete']);
            Route::post('/{id}/no-show', [AppointmentController::class, 'noShow']);
            Route::post('/{id}/reject', [AppointmentController::class, 'reject']);
            Route::post('/{id}/assign-dermatologist', [AppointmentController::class, 'assignDermatologist']);
        });

        // Order Management
        Route::prefix('orders')->group(function () {
            Route::get('/', [OrderController::class, 'clinicOrders']);
            Route::get('/statistics', [OrderController::class, 'orderStatistics']);
            Route::get('/{orderNumber}', [OrderController::class, 'clinicShow']);
            Route::post('/{orderNumber}/confirm', [OrderController::class, 'confirmOrder']);
            Route::post('/{orderNumber}/process', [OrderController::class, 'processOrder']);
            Route::post('/{orderNumber}/ship', [OrderController::class, 'shipOrder']);
            Route::post('/{orderNumber}/deliver', [OrderController::class, 'deliverOrder']);
            Route::post('/{orderNumber}/complete', [OrderController::class, 'completeOrder']);
            Route::post('/{orderNumber}/reject', [OrderController::class, 'rejectOrder']);
            Route::post('/{orderNumber}/payment', [OrderController::class, 'updatePaymentStatus']);
        });

        // Dermatologist Schedule Management (admin managing team schedules)
        Route::prefix('dermatologists/{dermatologistId}/schedule')->group(function () {
            Route::get('/', [ScheduleController::class, 'adminIndex']);
            Route::put('/bulk', [ScheduleController::class, 'adminBulkUpdate']);
            // Break time management for a specific dermatologist
            Route::get('/break-times', [ScheduleController::class, 'adminGetBreakTimes']);
            Route::post('/break-times', [ScheduleController::class, 'adminAddBreakTime']);
            Route::delete('/break-times/{breakTimeId}', [ScheduleController::class, 'adminRemoveBreakTime']);
        });

        // Dermatologist Consultations (admin viewing team consultations)
        Route::get('/dermatologists/{dermatologistId}/consultations', [ConsultationController::class, 'adminDermatologistConsultations']);
    });

    // User routes
    Route::prefix('users')->group(function () {
        // User profile management
        Route::get('/profile', [ProfileController::class, 'show']);
        Route::put('/profile', [ProfileController::class, 'update']);
        Route::put('/profile/patient', [ProfileController::class, 'updatePatientProfile']);
        Route::put('/profile/dermatologist', [ProfileController::class, 'updateDermatologistProfile']);
        Route::post('/profile/photo', [ProfileController::class, 'uploadPhoto']);
        Route::delete('/profile/photo', [ProfileController::class, 'removePhoto']);
        Route::put('/profile/password', [ProfileController::class, 'changePassword']);
        Route::get('/profile/sessions', [ProfileController::class, 'sessions']);
        Route::delete('/profile/sessions/others', [ProfileController::class, 'revokeOtherSessions']);
        Route::delete('/profile/sessions/{tokenId}', [ProfileController::class, 'revokeSession']);
    });

    // Address book routes
    Route::prefix('addresses')->group(function () {
        Route::get('/', [AddressController::class, 'index']);
        Route::post('/', [AddressController::class, 'store']);
        Route::get('/{address}', [AddressController::class, 'show']);
        Route::put('/{address}', [AddressController::class, 'update']);
        Route::delete('/{address}', [AddressController::class, 'destroy']);
        Route::post('/{address}/default', [AddressController::class, 'setDefault']);
    });

    // Consultation routes
    Route::prefix('consultations')->group(function () {
        Route::get('/search-patients', [ConsultationController::class, 'searchPatients']); // Search patients for manual consultation
        Route::get('/', [ConsultationController::class, 'index']); // List consultations
        Route::get('/active-count', [ConsultationController::class, 'activeCount']); // Get active count
        Route::get('/new-count', [ConsultationController::class, 'newCount']); // Get new (unseen) consultation count
        Route::post('/mark-seen', [ConsultationController::class, 'markSeen']); // Mark consultations as seen
        Route::get('/upcoming', [ConsultationController::class, 'upcoming']); // Get upcoming consultations
        Route::get('/as-dermatologist', [ConsultationController::class, 'dermatologistIndex']); // Dermatologist's consultations
        Route::post('/', [ConsultationController::class, 'store']); // Create/Book consultation
        Route::get('/{consultation}', [ConsultationController::class, 'show']); // View consultation
        Route::put('/{consultation}', [ConsultationController::class, 'update']); // Update consultation
        Route::delete('/{consultation}', [ConsultationController::class, 'destroy']); // Delete consultation

        // Consultation actions
        Route::post('/{consultation}/assign', [ConsultationController::class, 'assign']); // Accept consultation
        Route::post('/{consultation}/reject', [ConsultationController::class, 'reject']); // Reject consultation
        Route::post('/{consultation}/pay', [ConsultationController::class, 'confirmPayment']); // Confirm payment (opens chat)
        Route::post('/{consultation}/start', [ConsultationController::class, 'start']); // Start consultation
        Route::post('/{consultation}/complete', [ConsultationController::class, 'complete']); // Complete consultation
        Route::post('/{consultation}/close', [ConsultationController::class, 'close']); // Close chat (after scheduled date)
        Route::post('/{consultation}/reopen', [ConsultationController::class, 'reopen']); // Reopen completed consultation
        Route::post('/{consultation}/cancel', [ConsultationController::class, 'cancel']); // Cancel consultation (before payment)
        Route::post('/{consultation}/collect-payment', [ConsultationController::class, 'collectPayment']); // Dermatologist collects pay-later payment
        Route::post('/{consultation}/reschedule', [ConsultationController::class, 'reschedule']); // Reschedule consultation
        Route::post('/{consultation}/rate', [ConsultationController::class, 'rate']); // Rate consultation

        // Diagnosis routes
        Route::get('/{consultation}/diagnosis', [DiagnosisController::class, 'show']); // Get diagnosis
        Route::post('/{consultation}/diagnosis', [DiagnosisController::class, 'store']); // Create/update diagnosis

        // Messages for consultation
        Route::get('/{consultationId}/messages', [MessageController::class, 'index']); // Get messages
        Route::post('/{consultationId}/messages', [MessageController::class, 'store']); // Send message
        Route::post('/{consultationId}/messages/recommendation', [MessageController::class, 'sendRecommendation']); // Send product/service recommendation
        Route::get('/{consultationId}/messages/unread-count', [MessageController::class, 'unreadCount']); // Unread count
    });

    // Message routes
    Route::prefix('messages')->group(function () {
        Route::get('/unread-total', [MessageController::class, 'totalUnread']); // Total unread across consultations
        Route::patch('/{messageId}/read', [MessageController::class, 'markAsRead']); // Mark as read
        Route::delete('/{messageId}', [MessageController::class, 'destroy']); // Delete message
    });

    // Diagnosis routes
    Route::prefix('diagnoses')->group(function () {
        Route::put('/{diagnosis}', [DiagnosisController::class, 'update']); // Update diagnosis
        Route::post('/{diagnosis}/prescription', [DiagnosisController::class, 'addPrescription']); // Add/update prescription
    });

    // Patient diagnosis history
    Route::get('/patients/diagnoses', [DiagnosisController::class, 'patientHistory']); // Patient's diagnosis history
    Route::get('/dermatologists/diagnoses', [DiagnosisController::class, 'dermatologistHistory']); // Dermatologist's diagnosis history

    // Referral routes
    Route::prefix('referrals')->group(function () {
        Route::get('/', [\App\Http\Controllers\Api\ReferralController::class, 'index']);
        Route::post('/', [\App\Http\Controllers\Api\ReferralController::class, 'store']);
        Route::get('/available-dermatologists', [\App\Http\Controllers\Api\ReferralController::class, 'availableDermatologists']);
        Route::get('/{id}', [\App\Http\Controllers\Api\ReferralController::class, 'show']);
        Route::post('/{id}/accept', [\App\Http\Controllers\Api\ReferralController::class, 'accept']);
        Route::post('/{id}/decline', [\App\Http\Controllers\Api\ReferralController::class, 'decline']);
    });

    // Clinic routes
    Route::prefix('clinics')->group(function () {
        // Public viewing
        Route::get('/', [ClinicController::class, 'index']); // Browse clinics (all users)
        Route::get('/active', [ClinicController::class, 'active']); // Get active clinics for dropdown
        Route::get('/cities', [ClinicController::class, 'cities']); // Get list of cities
        Route::get('/provinces', [ClinicController::class, 'provinces']); // Get list of provinces
        Route::get('/{clinic}', [ClinicController::class, 'show']); // View clinic details
        Route::get('/{clinic}/storefront', [ClinicController::class, 'storefront']); // Public storefront

        // Management routes (requires manage_clinic permission)
        Route::middleware('can:manage_clinic')->group(function () {
            Route::post('/', [ClinicController::class, 'store']);
            Route::put('/{clinic}', [ClinicController::class, 'update']);
        });

        // Delete - super admin only
        Route::delete('/{clinic}', [ClinicController::class, 'destroy'])
            ->middleware('role:platform_admin');
    });

    // Product routes - Public viewing for patients, management for clinic admins
    Route::prefix('products')->group(function () {
        Route::get('/', [ProductController::class, 'index']); // Browse products (all users)
        Route::get('/categories', [ProductController::class, 'categories']); // Get categories
        Route::get('/{product}', [ProductController::class, 'show']); // View product details
        Route::get('/{product}/reviews', [ProductController::class, 'reviews']); // Product reviews

        // Management routes (requires manage_products permission)
        Route::middleware('can:manage_products')->group(function () {
            Route::post('/', [ProductController::class, 'store']);
            Route::put('/{product}', [ProductController::class, 'update']);
            Route::delete('/{product}', [ProductController::class, 'destroy']);
        });
    });

    // Service routes - Public viewing for patients, management for clinic admins
    Route::prefix('services')->group(function () {
        Route::get('/', [ServiceController::class, 'index']); // Browse services (all users)
        Route::get('/categories', [ServiceController::class, 'categories']); // Get categories
        Route::get('/specialties', [ServiceController::class, 'specialties']); // Shared specialty list
        Route::get('/{service}', [ServiceController::class, 'show']); // View service details
        Route::get('/{service}/reviews', [ServiceController::class, 'reviews']); // View service reviews

        // Public slot availability (for patients booking)
        Route::get('/{service}/available-dates', [ServiceScheduleController::class, 'availableDates']);
        Route::get('/{service}/available-slots', [ServiceScheduleController::class, 'availableSlots']);

        // Management routes (requires manage_services permission)
        Route::middleware('can:manage_services')->group(function () {
            Route::post('/', [ServiceController::class, 'store']);
            Route::put('/{service}', [ServiceController::class, 'update']);
            Route::delete('/{service}', [ServiceController::class, 'destroy']);

            // Service schedule routes
            Route::get('/{service}/schedule', [ServiceScheduleController::class, 'index']);
            Route::post('/{service}/schedule', [ServiceScheduleController::class, 'store']);
            Route::put('/{service}/schedule/bulk', [ServiceScheduleController::class, 'bulkUpdate']);
            Route::delete('/{service}/schedule/{dayOfWeek}', [ServiceScheduleController::class, 'destroy']);

            // Service blocked dates
            Route::get('/{service}/blocked-dates', [ServiceScheduleController::class, 'blockedDates']);
            Route::post('/{service}/blocked-dates', [ServiceScheduleController::class, 'addBlockedDate']);
            Route::delete('/{service}/blocked-dates/{id}', [ServiceScheduleController::class, 'removeBlockedDate']);
        });
    });

    // DSS (Decision Support System) routes
    Route::prefix('dss')->group(function () {
        Route::get('/recommendations', [DssController::class, 'recommendations']);
        Route::get('/conditions', [DssController::class, 'conditions']);
        Route::get('/symptoms', [DssController::class, 'symptoms']);
        Route::post('/symptom-check', [DssController::class, 'symptomCheck']);
    });

    // Dermatologist routes - Public viewing for discovery, profile management for dermatologists
    Route::prefix('dermatologists')->group(function () {
        Route::get('/', [DermatologistController::class, 'index']); // Browse dermatologists
        Route::get('/specialties', [DermatologistController::class, 'specialties']); // Get specialties
        Route::get('/{id}', [DermatologistController::class, 'show']); // View dermatologist profile
        Route::get('/{id}/reviews', [DermatologistController::class, 'reviews']); // View reviews

        // Schedule availability (for patients booking)
        Route::get('/{id}/available-dates', [ScheduleController::class, 'availableDates']); // Get available dates
        Route::get('/{id}/available-slots', [ScheduleController::class, 'availableSlots']); // Get slots for a date
    });

    // Dermatologist schedule management (for dermatologists only)
    Route::prefix('schedule')->middleware(['role:dermatologist|owner', 'dermatologist.approved'])->group(function () {
        // Break times (recurring weekly breaks)
        Route::get('/break-times', [ScheduleController::class, 'getBreakTimes']);
        Route::post('/break-times', [ScheduleController::class, 'addBreakTime']);
        Route::delete('/break-times/{id}', [ScheduleController::class, 'removeBreakTime']);
        Route::get('/', [ScheduleController::class, 'index']); // Get my schedule
        Route::post('/', [ScheduleController::class, 'store']); // Add schedule
        Route::put('/bulk', [ScheduleController::class, 'bulkUpdate']); // Bulk update schedules
        Route::delete('/{scheduleId}', [ScheduleController::class, 'destroy']); // Delete schedule

        // Blocked dates
        Route::get('/blocked-dates', [ScheduleController::class, 'blockedDates']); // Get blocked dates
        Route::post('/blocked-dates', [ScheduleController::class, 'addBlockedDate']); // Block a date
        Route::delete('/blocked-dates/{blockedDateId}', [ScheduleController::class, 'removeBlockedDate']); // Unblock
    });

    // Appointment routes (Patient)
    Route::prefix('appointments')->middleware('role:patient')->group(function () {
        Route::get('/', [AppointmentController::class, 'index']);
        Route::post('/', [AppointmentController::class, 'store']);
        Route::get('/{id}', [AppointmentController::class, 'show']);
        Route::post('/{id}/cancel', [AppointmentController::class, 'cancel']);
        Route::post('/{id}/cash-payment', [AppointmentController::class, 'markCashPayment']);
        Route::post('/{id}/mark-cash-payment', [AppointmentController::class, 'markCashPayment']);
        Route::post('/{id}/create-payment', [AppointmentController::class, 'createPaymentSession']);
        Route::post('/{id}/verify-payment', [AppointmentController::class, 'verifyPayment']);
        Route::get('/{id}/qr-code', [AppointmentController::class, 'getQrCode']);
    });

    // Cart routes (Patient only)
    Route::prefix('cart')->middleware('role:patient')->group(function () {
        Route::get('/', [CartController::class, 'index']); // Get current cart
        Route::get('/count', [CartController::class, 'count']); // Get cart item count
        Route::post('/items', [CartController::class, 'addItem']); // Add item to cart
        Route::patch('/items/{itemId}', [CartController::class, 'updateItem']); // Update item quantity
        Route::delete('/items/{itemId}', [CartController::class, 'removeItem']); // Remove item
        Route::delete('/', [CartController::class, 'clear']); // Clear cart
    });

    // Order routes (Patient)
    Route::prefix('orders')->middleware('role:patient')->group(function () {
        Route::get('/', [OrderController::class, 'index']); // Get user's orders
        Route::get('/{orderNumber}', [OrderController::class, 'show']); // Get order details
        Route::post('/checkout', [OrderController::class, 'checkout']); // Checkout from cart
        Route::post('/buy-now', [OrderController::class, 'buyNow']); // Direct purchase
        Route::post('/{orderNumber}/verify-payment', [OrderController::class, 'verifyPayment']); // Verify PayMongo payment
        Route::post('/{orderNumber}/retry-payment', [OrderController::class, 'retryPayment']); // Retry payment for unpaid orders
        Route::post('/{orderNumber}/cancel', [OrderController::class, 'cancel']); // Cancel order
        Route::post('/{orderNumber}/confirm-delivery', [OrderController::class, 'confirmDelivery']); // Patient confirms delivery
        Route::post('/{orderNumber}/review', [OrderController::class, 'submitReview']); // Patient submits review
    });

    // Notification routes
    Route::prefix('notifications')->group(function () {
        Route::get('/', [\App\Http\Controllers\Api\NotificationController::class, 'index']); // Get notifications
        Route::get('/unread-count', [\App\Http\Controllers\Api\NotificationController::class, 'unreadCount']); // Unread count
        Route::post('/mark-all-read', [\App\Http\Controllers\Api\NotificationController::class, 'markAllAsRead']); // Mark all read
        Route::post('/{notificationId}/read', [\App\Http\Controllers\Api\NotificationController::class, 'markAsRead']); // Mark one read
        Route::delete('/{notificationId}', [\App\Http\Controllers\Api\NotificationController::class, 'destroy']); // Delete one
        Route::delete('/', [\App\Http\Controllers\Api\NotificationController::class, 'clearAll']); // Clear all
    });

    // Payment routes
    Route::prefix('payments')->group(function () {
        Route::post('/create-intent', [PaymentController::class, 'createIntent']);
        Route::post('/confirm', [PaymentController::class, 'confirm']);
        Route::get('/status/{paymentIntentId}', [PaymentController::class, 'status']);
        Route::post('/simulate-success', [PaymentController::class, 'simulateSuccess']); // Dev only
    });

    // RBAC - Roles & Permissions Management (for owners and clinic admins)
    Route::prefix('roles')->middleware('role:platform_admin|owner|branch_manager')->group(function () {
        Route::get('/', [RoleController::class, 'index']); // List roles
        Route::post('/', [RoleController::class, 'store']); // Create role
        Route::get('/permissions', [RoleController::class, 'permissions']); // List permissions (grouped)
        Route::get('/permissions/assignable', [RoleController::class, 'assignablePermissions']); // Assignable permissions for current user
        Route::get('/users', [RoleController::class, 'users']); // List users with roles
        Route::post('/assign', [RoleController::class, 'assignToUser']); // Assign role to user
        Route::post('/unassign', [RoleController::class, 'removeFromUser']); // Remove role from user
        Route::get('/{id}', [RoleController::class, 'show']); // Show role
        Route::put('/{id}', [RoleController::class, 'update']); // Update role
        Route::delete('/{id}', [RoleController::class, 'destroy']); // Delete role
    });

    // Dashboard widgets - Returns visibility based on user permissions (DERIVED)
    Route::get('/dashboard/widgets', [RoleController::class, 'dashboardWidgets']);

    // Audit Logs
    Route::prefix('audit-logs')->middleware('can:view_audit_logs')->group(function () {
        Route::get('/', [AuditController::class, 'index']); // List audit logs with filters
        Route::get('/filters', [AuditController::class, 'filters']); // Get available filter options
        Route::get('/statistics', [AuditController::class, 'statistics']); // Get audit statistics
        Route::get('/export', [AuditController::class, 'export']); // Export audit logs
        Route::get('/entity', [AuditController::class, 'forEntity']); // Get logs for specific entity
        Route::get('/{id}', [AuditController::class, 'show']); // Show single log entry
    });

    // ─── Platform Finance (Super Admin) ─────────────────────────
    Route::prefix('platform')->middleware('role:platform_admin')->group(function () {
        // Platform Settings
        Route::get('/settings', [PlatformSettingsController::class, 'index']);
        Route::put('/settings', [PlatformSettingsController::class, 'update']);

        // Platform Finance Dashboard & Commissions
        Route::prefix('finance')->group(function () {
            Route::get('/dashboard', [PlatformFinanceController::class, 'dashboard']);
            Route::get('/commissions', [PlatformFinanceController::class, 'commissions']);
            Route::post('/commissions/{id}/settle', [PlatformFinanceController::class, 'settle']);
            Route::get('/subscriptions', [PlatformFinanceController::class, 'subscriptions']);
        });
    });

    // ─── Tenant Finance ───────────────────────────────────────
    Route::prefix('tenant/finance')->middleware('can:view_tenant_finance')->group(function () {
        Route::get('/dashboard', [TenantFinanceController::class, 'dashboard']);
        Route::get('/commissions', [TenantFinanceController::class, 'commissions']);
        Route::get('/subscription', [TenantFinanceController::class, 'subscription']);
        Route::post('/subscription/upgrade', [TenantFinanceController::class, 'upgrade']);
    });

    // ─── CRM Module ──────────────────────────────────────────────
    Route::prefix('crm')->middleware('can:view_crm_customers')->group(function () {
        // Customer statistics & import
        Route::get('/customers/statistics', [CrmCustomerController::class, 'statistics']);
        Route::post('/customers/import-patients', [CrmCustomerController::class, 'importPatients']);
        Route::get('/customers/{customer}/timeline', [CrmCustomerController::class, 'timeline']);
        Route::apiResource('customers', CrmCustomerController::class);

        // Tags
        Route::apiResource('tags', CrmTagController::class)->except(['show']);

        // Interactions
        Route::apiResource('interactions', CrmInteractionController::class)->except(['show']);

        // Tasks
        Route::post('/tasks/{task}/complete', [CrmTaskController::class, 'complete']);
        Route::apiResource('tasks', CrmTaskController::class)->except(['show']);

        // Reports
        Route::prefix('reports')->group(function () {
            Route::get('/acquisition', [CrmReportController::class, 'acquisition']);
            Route::get('/segments', [CrmReportController::class, 'segments']);
            Route::get('/top-customers', [CrmReportController::class, 'topCustomers']);
        });
    });

    // ─── CRM Customer Service Chat ─────────────────────────────
    Route::prefix('crm/conversations')->middleware('can:view_crm_conversations')->group(function () {
        Route::get('/statistics', [CrmConversationController::class, 'statistics']);
        Route::get('/', [CrmConversationController::class, 'index']);
        Route::get('/{id}', [CrmConversationController::class, 'show']);
        Route::post('/{id}/assign', [CrmConversationController::class, 'assign']);
        Route::patch('/{id}/status', [CrmConversationController::class, 'updateStatus']);
        Route::patch('/{id}/priority', [CrmConversationController::class, 'updatePriority']);
        Route::get('/{id}/messages', [CrmChatController::class, 'index']);
        Route::post('/{id}/messages', [CrmChatController::class, 'store']);
    });
    Route::delete('crm/messages/{id}', [CrmChatController::class, 'destroy'])
        ->middleware('can:view_crm_conversations');

    // ─── PIMS: Patient Medical Records ─────────────────────────
    Route::get('crm/customers/{customer}/medical-records', [CrmCustomerController::class, 'medicalRecords'])
        ->middleware('can:view_patient_medical_records');

    // ─── SCM Module ───────────────────────────────────────────
    Route::prefix('scm')->middleware('can:view_scm_suppliers')->group(function () {
        // Suppliers
        Route::apiResource('suppliers', ScmSupplierController::class);

        // Purchase Orders
        Route::post('purchase-orders/{purchaseOrder}/submit', [ScmPurchaseOrderController::class, 'submit']);
        Route::post('purchase-orders/{purchaseOrder}/approve', [ScmPurchaseOrderController::class, 'approve']);
        Route::post('purchase-orders/{purchaseOrder}/reject', [ScmPurchaseOrderController::class, 'reject']);
        Route::post('purchase-orders/{purchaseOrder}/receive', [ScmPurchaseOrderController::class, 'receive']);
        Route::apiResource('purchase-orders', ScmPurchaseOrderController::class);

        // Stock Movements
        Route::get('stock-movements/product/{product}', [ScmStockMovementController::class, 'productHistory']);
        Route::post('stock-adjustments', [ScmStockMovementController::class, 'createAdjustment']);
        Route::post('stock-defects', [ScmStockMovementController::class, 'reportDefective']);
        Route::get('stock-movements', [ScmStockMovementController::class, 'index']);

        // Reports
        Route::prefix('reports')->group(function () {
            Route::get('/stock-valuation', [ScmReportController::class, 'stockValuation']);
            Route::get('/supplier-summary', [ScmReportController::class, 'supplierSummary']);
            Route::get('/movement-summary', [ScmReportController::class, 'movementSummary']);
            Route::get('/defect-summary', [ScmReportController::class, 'defectSummary']);
            Route::get('/low-stock-summary', [ScmReportController::class, 'lowStockSummary']);
        });
    });

    // ─── Clinic Holidays ──────────────────────────────────────
    Route::get('clinic-holidays/calendar/{year}', [ClinicHolidayController::class, 'calendar']);
    Route::apiResource('clinic-holidays', ClinicHolidayController::class);

    // ─── HR Module ────────────────────────────────────────────
    Route::prefix('hr')->group(function () {

        // Self-service routes (any authenticated employee)
        Route::get('/attendance/my-status', [HrAttendanceController::class, 'myStatus']);
        Route::post('/attendance/clock-in', [HrAttendanceController::class, 'clockIn']);
        Route::post('/attendance/clock-out', [HrAttendanceController::class, 'clockOut']);
        Route::get('/leaves/my-leaves', [HrLeaveController::class, 'myLeaves']);
        Route::get('/payslips/my-payslips', [HrPayslipController::class, 'myPayslips']);

        // HR Helpdesk self-service routes (any authenticated employee)
        Route::get('/helpdesk/my-tickets', [HrMyTicketsController::class, 'index']);
        Route::post('/helpdesk/my-tickets', [HrMyTicketsController::class, 'store']);
        Route::get('/helpdesk/my-tickets/unread-count', [HrMyTicketsController::class, 'unreadCount']);
        Route::get('/helpdesk/my-tickets/{id}', [HrMyTicketsController::class, 'show']);
        Route::get('/helpdesk/my-tickets/{id}/messages', [HrMyTicketsController::class, 'messages']);
        Route::post('/helpdesk/my-tickets/{id}/messages', [HrMyTicketsController::class, 'sendMessage']);

        // HR Management routes (controllers enforce permission checks internally)

            // Positions CRUD
            Route::apiResource('positions', HrPositionController::class);

            // Work Schedules CRUD
            Route::apiResource('work-schedules', HrWorkScheduleController::class);

            // Payroll Config
            Route::get('/payroll-config', [HrPayrollConfigController::class, 'show']);
            Route::put('/payroll-config', [HrPayrollConfigController::class, 'update']);

            // Employees CRUD + extras
            Route::get('/employees/summary', [HrEmployeeController::class, 'summary']);
            Route::get('/employees/available-users', [HrEmployeeController::class, 'availableUsers']);
            Route::put('/employees/{employee}/schedule', [HrEmployeeController::class, 'assignSchedule']);
            Route::apiResource('employees', HrEmployeeController::class);

            // Attendance management
            Route::get('/attendance', [HrAttendanceController::class, 'index']);
            Route::get('/attendance/employee/{employeeId}/summary', [HrAttendanceController::class, 'employeeSummary']);
            Route::get('/attendance/{id}', [HrAttendanceController::class, 'show']);
            Route::put('/attendance/{id}/adjust', [HrAttendanceController::class, 'adjust']);
            Route::post('/attendance/{id}/overtime/approve', [HrAttendanceController::class, 'approveOvertime']);
            Route::post('/attendance/{id}/overtime/reject', [HrAttendanceController::class, 'rejectOvertime']);

            // Leave Types CRUD
            Route::apiResource('leave-types', HrLeaveTypeController::class);

            // Leave Requests management
            Route::get('/leaves', [HrLeaveController::class, 'index']);
            Route::post('/leaves', [HrLeaveController::class, 'store']);
            Route::get('/leaves/{id}', [HrLeaveController::class, 'show']);
            Route::post('/leaves/{id}/approve', [HrLeaveController::class, 'approve']);
            Route::post('/leaves/{id}/reject', [HrLeaveController::class, 'reject']);
            Route::post('/leaves/{id}/cancel', [HrLeaveController::class, 'cancel']);
            Route::get('/leaves/employee/{employeeId}/balances', [HrLeaveController::class, 'balances']);
            Route::post('/leaves/employee/{employeeId}/initialize-balances', [HrLeaveController::class, 'initializeBalances']);
            Route::get('/leave-balances', [HrLeaveController::class, 'allBalances']);
            Route::put('/leave-balances/{id}', [HrLeaveController::class, 'updateBalance']);

            // Salary Components CRUD
            Route::apiResource('salary-components', HrSalaryComponentController::class);

            // Payroll Runs
            Route::get('/payroll', [HrPayrollController::class, 'index']);
            Route::post('/payroll', [HrPayrollController::class, 'store']);
            Route::get('/payroll/{id}', [HrPayrollController::class, 'show']);
            Route::delete('/payroll/{id}', [HrPayrollController::class, 'destroy']);
            Route::post('/payroll/{id}/compute', [HrPayrollController::class, 'compute']);
            Route::post('/payroll/{id}/submit', [HrPayrollController::class, 'submitForApproval']);
            Route::post('/payroll/{id}/approve', [HrPayrollController::class, 'approve']);
            Route::post('/payroll/{id}/reject', [HrPayrollController::class, 'reject']);
            Route::post('/payroll/{id}/release', [HrPayrollController::class, 'release']);
            Route::post('/payroll/{id}/approve-and-release', [HrPayrollController::class, 'approveAndRelease']);

            // Payslips management
            Route::get('/payslips', [HrPayslipController::class, 'index']);
            Route::get('/payslips/{id}', [HrPayslipController::class, 'show']);

            // Approval Hierarchy (owner-only)
            Route::apiResource('approval-hierarchy', HrApprovalHierarchyController::class);

            // Recruitment / Job Postings
            Route::post('/job-postings/{id}/publish', [HrJobPostingController::class, 'publish']);
            Route::post('/job-postings/{id}/close', [HrJobPostingController::class, 'close']);
            Route::apiResource('job-postings', HrJobPostingController::class);

            // Applications
            Route::post('/applications/{id}/shortlist', [HrApplicationController::class, 'shortlist']);
            Route::post('/applications/{id}/reject', [HrApplicationController::class, 'reject']);
            Route::post('/applications/{id}/hire', [HrApplicationController::class, 'hire']);
            Route::get('/applications/{id}/resume', [HrApplicationController::class, 'downloadResume']);
            Route::apiResource('applications', HrApplicationController::class);

            // Interviews
            Route::post('/interviews/{id}/complete', [HrInterviewController::class, 'complete']);
            Route::apiResource('interviews', HrInterviewController::class);

            // HR Helpdesk management
            Route::get('/helpdesk/tickets/statistics', [HrTicketController::class, 'statistics']);
            Route::get('/helpdesk/tickets', [HrTicketController::class, 'index']);
            Route::get('/helpdesk/tickets/assignable-users', [HrTicketController::class, 'assignableUsers']);
            Route::get('/helpdesk/tickets/{id}', [HrTicketController::class, 'show']);
            Route::post('/helpdesk/tickets/{id}/assign', [HrTicketController::class, 'assign']);
            Route::patch('/helpdesk/tickets/{id}/status', [HrTicketController::class, 'updateStatus']);
            Route::patch('/helpdesk/tickets/{id}/priority', [HrTicketController::class, 'updatePriority']);
            Route::get('/helpdesk/tickets/{id}/messages', [HrTicketChatController::class, 'index']);
            Route::post('/helpdesk/tickets/{id}/messages', [HrTicketChatController::class, 'store']);
            Route::delete('/helpdesk/messages/{id}', [HrTicketChatController::class, 'destroy']);
    });
});
