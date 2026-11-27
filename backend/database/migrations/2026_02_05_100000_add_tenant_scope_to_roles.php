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
        Schema::table('roles', function (Blueprint $table) {
            // Add tenant_id for multi-tenancy
            $table->unsignedBigInteger('tenant_id')->nullable()->after('id');
            
            // Add is_system_role flag to distinguish global vs custom roles
            $table->boolean('is_system_role')->default(false)->after('name');
            
            // Add description for custom roles
            $table->text('description')->nullable()->after('is_system_role');
            
            // Foreign key to tenants
            $table->foreign('tenant_id')
                  ->references('id')
                  ->on('tenants')
                  ->onDelete('cascade');
            
            // Index for performance
            $table->index(['tenant_id', 'name']);
        });

        // Mark existing roles as system roles
        DB::table('roles')->update(['is_system_role' => true]);
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('roles', function (Blueprint $table) {
            $table->dropForeign(['tenant_id']);
            $table->dropIndex(['tenant_id', 'name']);
            $table->dropColumn(['tenant_id', 'is_system_role', 'description']);
        });
    }
};
