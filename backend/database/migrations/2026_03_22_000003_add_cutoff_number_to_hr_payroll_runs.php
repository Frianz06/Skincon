<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('hr_payroll_runs', function (Blueprint $table) {
            $table->tinyInteger('cutoff_number')->nullable()->after('pay_frequency');
            // 1 = first cutoff of the month
            // 2 = second cutoff of the month
            // null = monthly/weekly (no cutoff distinction)
        });
    }

    public function down(): void
    {
        Schema::table('hr_payroll_runs', function (Blueprint $table) {
            $table->dropColumn('cutoff_number');
        });
    }
};
