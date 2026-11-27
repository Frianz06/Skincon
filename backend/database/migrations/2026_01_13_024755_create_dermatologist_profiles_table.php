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
        Schema::create('dermatologist_profiles', function (Blueprint $table) {
            $table->id();
            $table->foreignId('user_id')->constrained()->onDelete('cascade');
            $table->json('specialties')->nullable(); // ["Acne", "Anti-aging", "Pediatric"]
            $table->integer('years_of_experience')->default(0);
            $table->decimal('consultation_fee', 10, 2)->default(0);
            $table->text('bio')->nullable();
            $table->json('education')->nullable(); // [{"degree": "MD", "school": "UP", "year": 2015}]
            $table->json('certifications')->nullable(); // [{"name": "Board Certified", "year": 2018}]
            $table->boolean('is_accepting_patients')->default(true);
            $table->decimal('average_rating', 3, 2)->default(0);
            $table->integer('total_reviews')->default(0);
            $table->timestamps();

            // Indexes
            $table->index('user_id');
            $table->index('average_rating');
            $table->index('is_accepting_patients');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('dermatologist_profiles');
    }
};
