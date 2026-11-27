<?php

use Illuminate\Database\Migrations\Migration;
use Spatie\Permission\Models\Permission;
use Spatie\Permission\Models\Role;

return new class extends Migration
{
    /**
     * Run the migrations.
     *
     * NOTE: Dashboard permissions are now managed entirely in the RolePermissionSeeder.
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
        // Nothing to reverse
    }
};
