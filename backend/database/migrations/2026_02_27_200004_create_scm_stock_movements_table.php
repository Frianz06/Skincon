<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('scm_stock_movements', function (Blueprint $table) {
            $table->id();
            $table->foreignId('tenant_id')->constrained('tenants')->cascadeOnDelete();
            $table->foreignId('product_id')->constrained('products');
            $table->foreignId('clinic_id')->nullable()->constrained('clinics')->nullOnDelete();
            $table->enum('movement_type', ['received', 'sold', 'adjusted', 'returned', 'damaged', 'transferred']);
            $table->integer('quantity');
            $table->integer('quantity_before');
            $table->integer('quantity_after');
            $table->nullableMorphs('reference');
            $table->text('reason')->nullable();
            $table->foreignId('performed_by')->constrained('users');
            $table->timestamps();

            $table->index(['tenant_id', 'product_id']);
            $table->index(['product_id', 'movement_type']);
            $table->index(['tenant_id', 'created_at']);
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('scm_stock_movements');
    }
};
