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
        Schema::table('clinics', function (Blueprint $table) {
            // Add owner relationship
            $table->foreignId('owner_id')->nullable()->after('id')->constrained('users')->onDelete('set null');
            
            // Add setup/approval status for new clinic registration flow
            $table->enum('setup_status', ['draft', 'pending_review', 'approved', 'rejected'])->default('draft')->after('is_active');
            $table->text('rejection_reason')->nullable()->after('setup_status');
            $table->timestamp('submitted_at')->nullable()->after('rejection_reason');
            $table->timestamp('approved_at')->nullable()->after('submitted_at');
            $table->foreignId('approved_by')->nullable()->after('approved_at')->constrained('users')->onDelete('set null');
            
            $table->index('owner_id');
            $table->index('setup_status');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('clinics', function (Blueprint $table) {
            $table->dropForeign(['owner_id']);
            $table->dropForeign(['approved_by']);
            $table->dropColumn([
                'owner_id',
                'setup_status',
                'rejection_reason',
                'submitted_at',
                'approved_at',
                'approved_by'
            ]);
        });
    }
};
