<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('hr_salary_components', function (Blueprint $table) {
            $table->string('apply_frequency', 20)->default('every_run')->after('is_mandatory');
            // every_run = applied on every payroll run
            // first_cutoff = only on 1st-15th payroll
            // second_cutoff = only on 16th-end payroll
            // monthly = once per month (last run of the month)
        });
    }

    public function down(): void
    {
        Schema::table('hr_salary_components', function (Blueprint $table) {
            $table->dropColumn('apply_frequency');
        });
    }
};
