<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('dermatologist_break_times', function (Blueprint $table) {
            $table->id();
            $table->foreignId('dermatologist_id')->constrained('users')->cascadeOnDelete();
            $table->tinyInteger('day_of_week'); // 0=Sunday ... 6=Saturday
            $table->time('start_time');
            $table->time('end_time');
            $table->string('label')->nullable(); // e.g. "Lunch Break"
            $table->timestamps();

            $table->index(['dermatologist_id', 'day_of_week']);
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('dermatologist_break_times');
    }
};
