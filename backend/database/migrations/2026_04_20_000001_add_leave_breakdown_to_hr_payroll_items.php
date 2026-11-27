<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('hr_payroll_items', function (Blueprint $table) {
            $table->json('leave_breakdown')->nullable()->after('deductions_breakdown');
            $table->decimal('leave_pay', 12, 2)->default(0)->after('holiday_pay');
            $table->decimal('unpaid_leave_deduction', 12, 2)->default(0)->after('absence_deduction_amount');
        });

        Schema::table('hr_payroll_items', function (Blueprint $table) {
            $table->decimal('leave_days_paid', 6, 2)->default(0)->change();
            $table->decimal('leave_days_unpaid', 6, 2)->default(0)->change();
            $table->decimal('absent_days', 6, 2)->default(0)->change();
        });
    }

    public function down(): void
    {
        Schema::table('hr_payroll_items', function (Blueprint $table) {
            $table->dropColumn(['leave_breakdown', 'leave_pay', 'unpaid_leave_deduction']);
        });

        Schema::table('hr_payroll_items', function (Blueprint $table) {
            $table->integer('leave_days_paid')->default(0)->change();
            $table->integer('leave_days_unpaid')->default(0)->change();
            $table->integer('absent_days')->default(0)->change();
        });
    }
};
