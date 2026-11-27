<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('scm_purchase_orders', function (Blueprint $table) {
            $table->enum('tax_type', ['none', 'vat_12'])->default('none')->after('subtotal');
        });

        // Classify existing orders so history is not misread as non-VAT: a stored
        // tax within a peso of 12% of the subtotal was a VAT order. Their
        // tax_amount is deliberately left untouched.
        DB::table('scm_purchase_orders')
            ->where('subtotal', '>', 0)
            ->whereRaw('ABS(tax_amount - (subtotal * 0.12)) <= 1')
            ->update(['tax_type' => 'vat_12']);
    }

    public function down(): void
    {
        Schema::table('scm_purchase_orders', function (Blueprint $table) {
            $table->dropColumn('tax_type');
        });
    }
};
