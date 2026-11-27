<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::table('users', function (Blueprint $table) {
            $table->enum('user_type', ['platform_admin', 'super_admin', 'owner', 'branch_manager', 'clinic_admin', 'clinic_manager', 'dermatologist', 'staff', 'patient'])->after('password');
            $table->boolean('is_approved')->default(false)->after('user_type');
            $table->enum('approval_status', ['pending', 'approved', 'rejected'])->default('pending')->after('is_approved');
            $table->text('rejection_reason')->nullable()->after('approval_status');
            $table->string('profile_photo_path', 2048)->nullable()->after('rejection_reason');
            $table->string('phone_number', 20)->nullable()->after('profile_photo_path');
            $table->date('date_of_birth')->nullable()->after('phone_number');
            $table->enum('gender', ['male', 'female', 'other', 'prefer_not_to_say'])->nullable()->after('date_of_birth');
            $table->enum('status', ['active', 'suspended', 'inactive'])->default('active')->after('gender');
            $table->timestamp('last_login_at')->nullable()->after('status');
            $table->softDeletes()->after('updated_at');

            $table->index('user_type');
            $table->index('approval_status');
            $table->index('status');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('users', function (Blueprint $table) {
            $table->dropColumn([
                'user_type',
                'is_approved',
                'approval_status',
                'rejection_reason',
                'profile_photo_path',
                'phone_number',
                'date_of_birth',
                'gender',
                'status',
                'last_login_at'
            ]);
            $table->dropSoftDeletes();
        });
    }
};
