<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('scm_suppliers', function (Blueprint $table) {
            $table->boolean('is_vat_registered')->default(false)->after('payment_terms');
        });

        // Infer from history: a supplier already invoiced with 12% VAT is
        // VAT-registered. Overridable in the supplier form.
        $vatSupplierIds = DB::table('scm_purchase_orders')
            ->where('tax_type', 'vat_12')
            ->distinct()
            ->pluck('supplier_id');

        if ($vatSupplierIds->isNotEmpty()) {
            DB::table('scm_suppliers')
                ->whereIn('id', $vatSupplierIds)
                ->update(['is_vat_registered' => true]);
        }
    }

    public function down(): void
    {
        Schema::table('scm_suppliers', function (Blueprint $table) {
            $table->dropColumn('is_vat_registered');
        });
    }
};
