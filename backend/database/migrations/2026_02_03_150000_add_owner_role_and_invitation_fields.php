<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;
use Illuminate\Support\Facades\DB;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        // user_type enum already includes all roles from the initial migration
        // No ALTER needed on fresh install
        
        // Add new columns for owner/invitation tracking
        Schema::table('users', function (Blueprint $table) {
            $table->foreignId('invited_by_clinic_id')->nullable()->after('status')->constrained('clinics')->nullOnDelete();
            $table->foreignId('invited_by_user_id')->nullable()->after('invited_by_clinic_id')->constrained('users')->nullOnDelete();
            $table->boolean('is_also_dermatologist')->default(false)->after('invited_by_user_id');
            $table->enum('dermatologist_status', ['none', 'pending', 'approved', 'rejected'])->default('none')->after('is_also_dermatologist');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('users', function (Blueprint $table) {
            $table->dropForeign(['invited_by_clinic_id']);
            $table->dropForeign(['invited_by_user_id']);
            $table->dropColumn([
                'invited_by_clinic_id',
                'invited_by_user_id',
                'is_also_dermatologist',
                'dermatologist_status'
            ]);
        });
        
        // No need to revert enum on fresh install
    }
};
