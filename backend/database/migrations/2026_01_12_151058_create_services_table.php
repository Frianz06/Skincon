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
        Schema::create('services', function (Blueprint $table) {
            $table->id();
            $table->foreignId('clinic_id')->constrained()->onDelete('cascade');
            $table->string('name');
            $table->string('slug');
            $table->text('description')->nullable();
            $table->string('category', 100)->nullable()->comment('e.g., facial, laser, consultation');
            $table->decimal('price', 10, 2);
            $table->decimal('discounted_price', 10, 2)->nullable();
            $table->integer('duration_minutes');
            $table->text('preparation_instructions')->nullable();
            $table->text('aftercare_instructions')->nullable();
            $table->text('contraindications')->nullable();
            $table->string('image_path', 2048)->nullable();
            $table->boolean('is_active')->default(true);
            $table->boolean('is_featured')->default(false);
            $table->boolean('requires_consultation')->default(false);
            $table->integer('max_daily_slots')->default(10);
            $table->integer('sort_order')->default(0);
            $table->timestamps();
            $table->softDeletes();

            $table->index('clinic_id');
            $table->index('slug');
            $table->index('category');
            $table->index('is_active');

            // Fulltext index only for MySQL (not supported in SQLite)
            if (Schema::connection($this->getConnection())->getConnection()->getDriverName() === 'mysql') {
                $table->fullText(['name', 'description']);
            }
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('services');
    }
};
