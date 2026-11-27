<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('hr_employees', function (Blueprint $table) {
            $table->foreignId('clinic_id')->nullable()->after('tenant_id')
                ->constrained('clinics')->nullOnDelete();
        });

        Schema::table('hr_payroll_runs', function (Blueprint $table) {
            $table->foreignId('clinic_id')->nullable()->after('tenant_id')
                ->constrained('clinics')->nullOnDelete();
        });

        Schema::table('hr_time_entries', function (Blueprint $table) {
            $table->foreignId('clinic_id')->nullable()->after('tenant_id')
                ->constrained('clinics')->nullOnDelete();
        });

        Schema::table('hr_leave_requests', function (Blueprint $table) {
            $table->foreignId('clinic_id')->nullable()->after('tenant_id')
                ->constrained('clinics')->nullOnDelete();
        });
    }

    public function down(): void
    {
        foreach (['hr_employees', 'hr_payroll_runs', 'hr_time_entries', 'hr_leave_requests'] as $table) {
            Schema::table($table, function (Blueprint $t) {
                $t->dropForeign(['clinic_id']);
                $t->dropColumn('clinic_id');
            });
        }
    }
};
