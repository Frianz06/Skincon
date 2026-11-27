<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('scm_purchase_order_items', function (Blueprint $table) {
            $table->string('discrepancy_reason', 500)->nullable()->after('quantity_received');
        });
    }

    public function down(): void
    {
        Schema::table('scm_purchase_order_items', function (Blueprint $table) {
            $table->dropColumn('discrepancy_reason');
        });
    }
};
