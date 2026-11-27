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
        Schema::create('diagnoses', function (Blueprint $table) {
            $table->id();
            $table->foreignId('consultation_id')->constrained()->onDelete('cascade');
            $table->foreignId('dermatologist_id')->constrained('users')->onDelete('cascade');
            $table->string('condition_name'); // e.g., "Acne Vulgaris", "Eczema"
            $table->enum('severity', ['mild', 'moderate', 'severe'])->default('moderate');
            $table->text('description'); // Detailed diagnosis notes
            $table->text('recommendations')->nullable(); // General advice
            $table->date('follow_up_date')->nullable(); // Suggested follow-up
            $table->json('icd_codes')->nullable(); // ICD-10 codes for formal records
            $table->timestamps();

            $table->index('consultation_id');
            $table->index('dermatologist_id');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('diagnoses');
    }
};
