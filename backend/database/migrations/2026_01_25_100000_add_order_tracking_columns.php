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
        Schema::table('orders', function (Blueprint $table) {
            $table->string('payment_method', 50)->nullable()->after('payment_status');
            $table->timestamp('confirmed_at')->nullable()->after('cancelled_at');
            $table->timestamp('processing_at')->nullable()->after('confirmed_at');
            $table->timestamp('paid_at')->nullable()->after('processing_at');
            $table->tinyInteger('review_rating')->nullable()->after('paid_at');
            $table->text('review_comment')->nullable()->after('review_rating');
            $table->timestamp('reviewed_at')->nullable()->after('review_comment');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('orders', function (Blueprint $table) {
            $table->dropColumn(['payment_method', 'confirmed_at', 'processing_at', 'paid_at']);
        });
    }
};
