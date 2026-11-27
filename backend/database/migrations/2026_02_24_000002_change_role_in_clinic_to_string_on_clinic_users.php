<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Support\Facades\DB;

return new class extends Migration
{
    /**
     * Change role_in_clinic from enum to varchar to support custom roles.
     */
    public function up(): void
    {
        if (DB::getDriverName() === 'mysql') {
            DB::statement("ALTER TABLE clinic_users MODIFY COLUMN role_in_clinic VARCHAR(255) NOT NULL");
        }
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        if (DB::getDriverName() === 'mysql') {
            DB::statement("ALTER TABLE clinic_users MODIFY COLUMN role_in_clinic ENUM('owner', 'dermatologist', 'receptionist', 'cashier', 'staff', 'clinic_admin') NOT NULL");
        }
    }
};
