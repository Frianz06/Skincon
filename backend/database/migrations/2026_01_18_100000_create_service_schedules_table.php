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
        Schema::create('service_schedules', function (Blueprint $table) {
            $table->id();
            $table->foreignId('service_id')->constrained('services')->onDelete('cascade');
            $table->tinyInteger('day_of_week')->comment('0=Sunday, 1=Monday, ..., 6=Saturday');
            $table->time('start_time');
            $table->time('end_time');
            $table->integer('slot_duration_minutes')->default(30);
            $table->integer('max_appointments_per_slot')->default(1);
            $table->boolean('is_active')->default(true);
            $table->timestamps();

            // Indexes
            $table->index('service_id');
            $table->index(['service_id', 'day_of_week']);
            $table->index('is_active');

            // Unique constraint per service per day
            $table->unique(['service_id', 'day_of_week']);
        });

        // Service blocked dates table
        Schema::create('service_blocked_dates', function (Blueprint $table) {
            $table->id();
            $table->foreignId('service_id')->constrained('services')->onDelete('cascade');
            $table->date('blocked_date');
            $table->time('start_time')->nullable()->comment('Null = full day');
            $table->time('end_time')->nullable();
            $table->string('reason')->nullable();
            $table->timestamps();

            // Indexes
            $table->index('service_id');
            $table->index(['service_id', 'blocked_date']);
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('service_blocked_dates');
        Schema::dropIfExists('service_schedules');
    }
};
