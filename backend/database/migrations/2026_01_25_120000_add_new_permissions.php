<?php

use Illuminate\Database\Migrations\Migration;
use Spatie\Permission\Models\Permission;
use Spatie\Permission\Models\Role;

return new class extends Migration
{
    /**
     * Run the migrations.
     *
     * NOTE: Permissions are now managed entirely in the RolePermissionSeeder.
     * This migration is kept for compatibility with existing databases.
     */
    public function up(): void
    {
        // Permissions are created in RolePermissionSeeder
        // This migration is intentionally empty
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        $permissionsToRemove = [
            'manage_orders',
            'view_clinic_orders',
            'view_own_orders',
            'manage_own_schedule',
            'manage_service_schedule',
            'send_chat_message',
            'send_recommendation',
        ];

        foreach ($permissionsToRemove as $permission) {
            $perm = Permission::findByName($permission, 'web');
            if ($perm) {
                $perm->delete();
            }
        }
    }
};
