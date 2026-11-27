<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     * Change role from enum to string to support custom roles.
     */
    public function up(): void
    {
        if (DB::getDriverName() === 'mysql') {
            DB::statement("ALTER TABLE clinic_invitations MODIFY COLUMN role VARCHAR(255) NOT NULL DEFAULT 'dermatologist'");
        }
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        if (DB::getDriverName() === 'mysql') {
            DB::statement("ALTER TABLE clinic_invitations MODIFY COLUMN role ENUM('dermatologist', 'staff', 'receptionist') NOT NULL DEFAULT 'dermatologist'");
        }
    }
};
