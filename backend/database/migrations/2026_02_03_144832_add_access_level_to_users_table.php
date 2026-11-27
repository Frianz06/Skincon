<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;
use Illuminate\Support\Facades\DB;

return new class extends Migration
{
    /**
     * Run the migrations.
     * access_level: 0 = super admin (bypasses RBAC), 1 = normal user (uses RBAC)
     */
    public function up(): void
    {
        Schema::table('users', function (Blueprint $table) {
            $table->tinyInteger('access_level')->default(1)->after('user_type')
                ->comment('0 = super admin (no RBAC), 1 = normal (RBAC required)');
        });
        
        // Update existing platform_admin users to have access_level = 0
        DB::table('users')->where('user_type', 'platform_admin')->update(['access_level' => 0]);
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('users', function (Blueprint $table) {
            $table->dropColumn('access_level');
        });
    }
};
