<?php

use Illuminate\Database\Migrations\Migration;
use Spatie\Permission\Models\Permission;
use Illuminate\Support\Facades\DB;

return new class extends Migration
{
    /**
     * Permission rename map: old_name => new_name
     * Using resource.action.scope naming convention
     */
    private array $renameMap = [
        // Platform permissions (Super Admin only)
        'view_users' => 'user.view.platform',
        'manage_users' => 'user.manage.platform',
        'suspend_users' => 'user.suspend',
        'approve_dermatologists' => 'dermatologist.approve',
        'view_system_reports' => 'system.reports.view',
        'manage_system_settings' => 'system.settings.manage',
        
        // Clinic management (tenant-scoped)
        'view_clinic' => 'clinic.view.tenant',
        'manage_clinic' => 'clinic.manage.tenant',
        'manage_clinic_staff' => 'clinic.staff.manage',
        
        // Consultations
        'create_consultation' => 'consultation.create',
        'view_own_consultations' => 'consultation.view.own',
        'view_assigned_consultations' => 'consultation.view.assigned',
        'conduct_consultation' => 'consultation.conduct',
        'close_consultation' => 'consultation.close',
        
        // Medical
        'create_diagnosis' => 'diagnosis.create',
        'view_diagnosis' => 'diagnosis.view',
        'create_treatment_plan' => 'treatment.create',
        'view_treatment_plan' => 'treatment.view',
        'use_dss' => 'dss.use',
        
        // Products
        'manage_products' => 'product.manage.tenant',
        'view_products' => 'product.view.tenant',
        'browse_products' => 'product.browse',
        
        // Services
        'manage_services' => 'service.manage.tenant',
        'view_services' => 'service.view.tenant',
        'browse_services' => 'service.browse',
        'book_service' => 'service.book',
        
        // Appointments
        'manage_appointments' => 'appointment.manage.tenant',
        'view_clinic_appointments' => 'appointment.view.tenant',
        'view_own_appointments' => 'appointment.view.own',
        'book_appointment' => 'appointment.book',
        
        // Orders
        'manage_orders' => 'order.manage.tenant',
        'view_clinic_orders' => 'order.view.tenant',
        'view_own_orders' => 'order.view.own',
        
        // Payments
        'process_payments' => 'payment.process',
        'confirm_cash_payment' => 'payment.confirm_cash',
        'view_clinic_payments' => 'payment.view.tenant',
        'view_own_payments' => 'payment.view.own',
        'make_payment' => 'payment.make',
        
        // Schedule
        'manage_own_schedule' => 'schedule.manage.own',
        'manage_service_schedule' => 'schedule.manage.tenant',
        
        // Messaging
        'send_chat_message' => 'chat.send',
        'send_recommendation' => 'recommendation.send',
        
        // Reports
        'view_clinic_reports' => 'reports.view.tenant',
        
        // Settings
        'manage_clinic_settings' => 'settings.manage.tenant',
        
        // Patient data
        'view_own_medical_records' => 'medical_records.view.own',
        'view_patient_medical_records' => 'medical_records.view.patient',
        'manage_own_profile' => 'profile.manage.own',
        
        // Reviews
        'submit_review' => 'review.submit',
        'view_reviews' => 'review.view',
    ];

    /**
     * Permissions to DELETE (replaced by tenant scoping or derived)
     */
    private array $deletePermissions = [
        // _all_ permissions (replaced by tenant scoping via tenant_id)
        'view_all_clinics',
        'view_all_consultations',
        'view_all_payments',
        // Dashboard permissions (now derived from resource permissions)
        'view_dashboard_credentials',
        'view_dashboard_users',
        'view_dashboard_clinics',
        'view_dashboard_consultations',
        'view_dashboard_appointments',
        'view_dashboard_orders',
        'view_dashboard_products',
        'view_dashboard_services',
        'view_dashboard_schedule',
        'view_dashboard_revenue',
    ];

    /**
     * Run the migrations.
     */
    public function up(): void
    {
        echo "Starting permission migration...\n";

        // Step 1: Rename permissions
        foreach ($this->renameMap as $oldName => $newName) {
            $updated = DB::table('permissions')
                ->where('name', $oldName)
                ->update(['name' => $newName]);
            
            if ($updated) {
                echo "✓ Renamed: {$oldName} → {$newName}\n";
            } else {
                echo "⚠ Not found: {$oldName}\n";
            }
        }

        // Step 2: Delete obsolete permissions
        foreach ($this->deletePermissions as $permission) {
            // First, remove from role_has_permissions pivot table
            $permissionId = DB::table('permissions')
                ->where('name', $permission)
                ->value('id');
            
            if ($permissionId) {
                DB::table('role_has_permissions')
                    ->where('permission_id', $permissionId)
                    ->delete();
                
                DB::table('model_has_permissions')
                    ->where('permission_id', $permissionId)
                    ->delete();
                
                DB::table('permissions')
                    ->where('id', $permissionId)
                    ->delete();
                
                echo "✗ Deleted: {$permission}\n";
            }
        }

        // Step 3: Clear permission cache
        app()[\Spatie\Permission\PermissionRegistrar::class]->forgetCachedPermissions();

        echo "\n✅ Permission migration completed!\n";
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        echo "Reverting permission migration...\n";

        // Step 1: Reverse renames
        foreach ($this->renameMap as $oldName => $newName) {
            $updated = DB::table('permissions')
                ->where('name', $newName)
                ->update(['name' => $oldName]);
            
            if ($updated) {
                echo "✓ Reverted: {$newName} → {$oldName}\n";
            }
        }

        // Step 2: Recreate deleted permissions
        foreach ($this->deletePermissions as $permission) {
            DB::table('permissions')->insertOrIgnore([
                'name' => $permission,
                'guard_name' => 'web',
                'created_at' => now(),
                'updated_at' => now(),
            ]);
            echo "✓ Recreated: {$permission}\n";
        }

        // Step 3: Clear permission cache
        app()[\Spatie\Permission\PermissionRegistrar::class]->forgetCachedPermissions();

        echo "\n✅ Permission migration reverted!\n";
    }
};
