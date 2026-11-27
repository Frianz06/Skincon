<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        // Core skin conditions knowledge base
        Schema::create('dss_skin_conditions', function (Blueprint $table) {
            $table->id();
            $table->string('name', 100)->unique();
            $table->string('slug', 120)->unique();
            $table->text('description')->nullable();
            $table->string('category', 50); // inflammatory, infectious, pigmentation, autoimmune, cosmetic, etc.
            $table->json('common_symptoms'); // ["itching", "redness", "scaling", ...]
            $table->json('body_areas')->nullable(); // ["face", "arms", "scalp", ...]
            $table->json('severity_levels')->nullable(); // ["mild", "moderate", "severe"]
            $table->json('risk_factors')->nullable(); // ["sun_exposure", "stress", "hormonal", ...]
            $table->string('icd_code', 20)->nullable();
            $table->json('recommended_product_categories')->nullable(); // ["moisturizer", "sunscreen", ...]
            $table->json('recommended_service_categories')->nullable(); // ["facial", "laser", ...]
            $table->json('skin_types_affected')->nullable(); // ["oily", "dry", "all"]
            $table->json('contraindicated_ingredients')->nullable(); // ["retinol", "salicylic_acid", ...]
            $table->boolean('is_active')->default(true);
            $table->timestamps();
        });

        // Product-Condition mapping
        Schema::create('dss_product_conditions', function (Blueprint $table) {
            $table->id();
            $table->foreignId('product_id')->constrained('products')->cascadeOnDelete();
            $table->foreignId('condition_id')->constrained('dss_skin_conditions')->cascadeOnDelete();
            $table->decimal('relevance_score', 3, 2)->default(0.5); // 0.0-1.0
            $table->boolean('is_contraindicated')->default(false);
            $table->timestamps();

            $table->unique(['product_id', 'condition_id']);
        });

        // Service-Condition mapping
        Schema::create('dss_service_conditions', function (Blueprint $table) {
            $table->id();
            $table->foreignId('service_id')->constrained('services')->cascadeOnDelete();
            $table->foreignId('condition_id')->constrained('dss_skin_conditions')->cascadeOnDelete();
            $table->decimal('relevance_score', 3, 2)->default(0.5);
            $table->boolean('is_contraindicated')->default(false);
            $table->timestamps();

            $table->unique(['service_id', 'condition_id']);
        });

        // Add skin_type_suitability to products and services
        Schema::table('products', function (Blueprint $table) {
            $table->json('skin_type_suitability')->nullable()->after('warnings');
            // ["oily", "dry", "combination", "sensitive", "normal"] or ["all"]
        });

        Schema::table('services', function (Blueprint $table) {
            $table->json('skin_type_suitability')->nullable()->after('contraindications');
        });
    }

    public function down(): void
    {
        Schema::table('services', function (Blueprint $table) {
            $table->dropColumn('skin_type_suitability');
        });
        Schema::table('products', function (Blueprint $table) {
            $table->dropColumn('skin_type_suitability');
        });
        Schema::dropIfExists('dss_service_conditions');
        Schema::dropIfExists('dss_product_conditions');
        Schema::dropIfExists('dss_skin_conditions');
    }
};
