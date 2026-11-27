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
        Schema::create('prescription_items', function (Blueprint $table) {
            $table->id();
            $table->foreignId('prescription_id')->constrained()->onDelete('cascade');
            $table->string('medication_name'); // Medicine name
            $table->string('dosage')->nullable(); // e.g., "500mg", "2%"
            $table->string('frequency')->nullable(); // e.g., "Twice daily", "Every 8 hours"
            $table->string('duration')->nullable(); // e.g., "7 days", "2 weeks"
            $table->text('instructions')->nullable(); // How to use
            $table->enum('type', ['oral', 'topical', 'injectable', 'other'])->default('topical');
            $table->foreignId('product_id')->nullable()->constrained()->onDelete('set null');
            $table->integer('quantity')->nullable(); // Quantity to purchase
            $table->integer('order')->default(0); // Display order
            $table->timestamps();

            $table->index('prescription_id');
            $table->index('product_id');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('prescription_items');
    }
};
