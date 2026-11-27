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
        Schema::table('consultations', function (Blueprint $table) {
            // Add scheduled time for the consultation
            $table->timestamp('scheduled_at')->nullable()->after('requested_at');

            // Add payment reference
            $table->string('payment_reference')->nullable()->after('paid_at');
            $table->string('payment_method')->nullable()->after('payment_reference');

            // Add closed tracking
            $table->enum('closed_by', ['patient', 'dermatologist', 'system'])->nullable()->after('completed_at');

            // Index for scheduling
            $table->index('scheduled_at');
        });

        // Update status enum to include 'scheduled'
        // Note: MySQL doesn't allow easy ENUM modification, so we handle this in code
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('consultations', function (Blueprint $table) {
            $table->dropIndex(['scheduled_at']);
            $table->dropColumn(['scheduled_at', 'payment_reference', 'payment_method', 'closed_by']);
        });
    }
};
