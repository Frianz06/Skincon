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
        Schema::create('hr_work_schedules', function (Blueprint $table) {
            $table->id();
            $table->foreignId('tenant_id')->nullable()->constrained('tenants')->nullOnDelete();
            $table->string('name', 255);
            $table->string('code', 50)->nullable();
            $table->text('description')->nullable();
            $table->boolean('is_default')->default(false);
            $table->boolean('is_active')->default(true);
            $table->timestamps();
            $table->softDeletes();

            $table->index(['tenant_id', 'is_active']);
        });

        Schema::create('hr_work_schedule_days', function (Blueprint $table) {
            $table->id();
            $table->foreignId('work_schedule_id')->constrained('hr_work_schedules')->cascadeOnDelete();
            $table->tinyInteger('day_of_week'); // 0=Sunday...6=Saturday
            $table->boolean('is_rest_day')->default(false);
            $table->time('start_time')->nullable();
            $table->time('end_time')->nullable();
            $table->time('break_start')->nullable();
            $table->time('break_end')->nullable();
            $table->decimal('total_hours', 4, 2)->nullable();
            $table->timestamps();

            $table->unique(['work_schedule_id', 'day_of_week']);
        });

        // Add work_schedule_id FK to hr_employees
        Schema::table('hr_employees', function (Blueprint $table) {
            $table->foreign('work_schedule_id')->references('id')->on('hr_work_schedules')->nullOnDelete();
        });

        Schema::create('hr_payroll_configs', function (Blueprint $table) {
            $table->id();
            $table->foreignId('tenant_id')->unique()->constrained('tenants')->cascadeOnDelete();
            $table->integer('grace_period_minutes')->default(15);
            $table->string('late_deduction_type', 30)->default('per_minute_salary');
            $table->decimal('late_deduction_rate', 10, 2)->default(0);
            $table->string('undertime_deduction_type', 30)->default('per_minute_salary');
            $table->decimal('undertime_deduction_rate', 10, 2)->default(0);
            $table->decimal('ot_regular_multiplier', 4, 2)->default(1.25);
            $table->decimal('ot_rest_day_multiplier', 4, 2)->default(1.30);
            $table->decimal('ot_regular_holiday_multiplier', 4, 2)->default(2.00);
            $table->decimal('ot_special_holiday_multiplier', 4, 2)->default(1.30);
            $table->decimal('regular_holiday_rate', 4, 2)->default(2.00);
            $table->decimal('special_holiday_rate', 4, 2)->default(1.30);
            $table->decimal('night_diff_multiplier', 4, 2)->default(1.10);
            $table->time('night_diff_start')->default('22:00:00');
            $table->time('night_diff_end')->default('06:00:00');
            $table->integer('minimum_ot_minutes')->default(30);
            $table->boolean('require_ot_approval')->default(true);
            $table->timestamps();
        });

        Schema::create('hr_salary_components', function (Blueprint $table) {
            $table->id();
            $table->foreignId('tenant_id')->constrained('tenants')->cascadeOnDelete();
            $table->string('name', 255);
            $table->string('code', 30);
            $table->enum('type', ['earning', 'deduction']);
            $table->enum('category', ['basic', 'allowance', 'overtime', 'bonus', 'government', 'tax', 'loan', 'attendance', 'other'])->default('other');
            $table->boolean('is_taxable')->default(true);
            $table->boolean('is_mandatory')->default(false);
            $table->enum('computation_type', ['fixed', 'percentage', 'formula'])->default('fixed');
            $table->decimal('default_amount', 12, 2)->nullable();
            $table->string('percentage_base', 255)->nullable();
            $table->decimal('percentage_value', 5, 4)->nullable();
            $table->text('formula')->nullable();
            $table->integer('sort_order')->default(0);
            $table->boolean('is_active')->default(true);
            $table->timestamps();

            $table->unique(['tenant_id', 'code']);
            $table->index(['tenant_id', 'type', 'is_active']);
        });

        Schema::create('hr_approval_hierarchies', function (Blueprint $table) {
            $table->id();
            $table->foreignId('tenant_id')->constrained('tenants')->cascadeOnDelete();
            $table->enum('approval_type', ['payroll', 'leave', 'overtime']);
            $table->integer('level');
            $table->foreignId('approver_id')->constrained('users')->cascadeOnDelete();
            $table->boolean('is_active')->default(true);
            $table->timestamps();

            $table->unique(['tenant_id', 'approval_type', 'level', 'approver_id'], 'hr_approvals_unique');
            $table->index(['tenant_id', 'approval_type', 'is_active']);
        });

        Schema::create('hr_payroll_runs', function (Blueprint $table) {
            $table->id();
            $table->foreignId('tenant_id')->constrained('tenants')->cascadeOnDelete();
            $table->string('payroll_number', 50);
            $table->date('period_start');
            $table->date('period_end');
            $table->date('pay_date');
            $table->enum('pay_frequency', ['monthly', 'semi_monthly', 'weekly'])->default('monthly');
            $table->foreignId('department_id')->nullable()->constrained('hr_departments')->nullOnDelete();
            $table->enum('status', ['draft', 'pending_approval', 'rejected', 'approved', 'released'])->default('draft');
            $table->decimal('total_gross', 14, 2)->default(0);
            $table->decimal('total_deductions', 14, 2)->default(0);
            $table->decimal('total_net', 14, 2)->default(0);
            $table->integer('employee_count')->default(0);
            $table->foreignId('created_by')->constrained('users')->cascadeOnDelete();
            $table->foreignId('approved_by')->nullable()->constrained('users')->nullOnDelete();
            $table->dateTime('approved_at')->nullable();
            $table->foreignId('released_by')->nullable()->constrained('users')->nullOnDelete();
            $table->dateTime('released_at')->nullable();
            $table->text('rejection_reason')->nullable();
            $table->text('notes')->nullable();
            $table->timestamps();
            $table->softDeletes();

            $table->index('payroll_number');
            $table->index(['tenant_id', 'status']);
            $table->index(['tenant_id', 'period_start', 'period_end']);
        });

        Schema::create('hr_payroll_items', function (Blueprint $table) {
            $table->id();
            $table->foreignId('tenant_id')->constrained('tenants')->cascadeOnDelete();
            $table->foreignId('payroll_run_id')->constrained('hr_payroll_runs')->cascadeOnDelete();
            $table->foreignId('employee_id')->constrained('hr_employees')->cascadeOnDelete();
            $table->decimal('basic_salary', 12, 2)->default(0);
            $table->decimal('days_worked', 5, 2)->default(0);
            $table->integer('scheduled_days')->default(0);
            $table->integer('absent_days')->default(0);
            $table->integer('leave_days_paid')->default(0);
            $table->integer('leave_days_unpaid')->default(0);
            $table->integer('holiday_days_worked')->default(0);
            $table->integer('rest_day_days_worked')->default(0);
            $table->decimal('hours_worked', 7, 2)->default(0);
            $table->decimal('overtime_hours', 5, 2)->default(0);
            $table->integer('late_deduction_minutes')->default(0);
            $table->decimal('late_deduction_amount', 12, 2)->default(0);
            $table->integer('undertime_deduction_minutes')->default(0);
            $table->decimal('undertime_deduction_amount', 12, 2)->default(0);
            $table->decimal('absences', 5, 2)->default(0);
            $table->decimal('absence_deduction_amount', 12, 2)->default(0);
            $table->decimal('gross_pay', 12, 2)->default(0);
            $table->decimal('overtime_pay', 12, 2)->default(0);
            $table->decimal('holiday_pay', 12, 2)->default(0);
            $table->decimal('night_diff_pay', 12, 2)->default(0);
            $table->decimal('total_earnings', 12, 2)->default(0);
            $table->decimal('total_deductions', 12, 2)->default(0);
            $table->decimal('net_pay', 12, 2)->default(0);
            $table->json('earnings_breakdown')->nullable();
            $table->json('deductions_breakdown')->nullable();
            $table->timestamps();

            $table->unique(['payroll_run_id', 'employee_id']);
            $table->index(['tenant_id', 'employee_id']);
        });

        Schema::create('hr_payroll_approvals', function (Blueprint $table) {
            $table->id();
            $table->foreignId('tenant_id')->constrained('tenants')->cascadeOnDelete();
            $table->foreignId('payroll_run_id')->constrained('hr_payroll_runs')->cascadeOnDelete();
            $table->integer('approval_level');
            $table->foreignId('approver_id')->constrained('users')->cascadeOnDelete();
            $table->enum('status', ['pending', 'approved', 'rejected'])->default('pending');
            $table->text('comments')->nullable();
            $table->dateTime('acted_at')->nullable();
            $table->timestamps();

            $table->index(['payroll_run_id', 'approval_level']);
            $table->index(['approver_id', 'status']);
        });

        Schema::create('hr_payslips', function (Blueprint $table) {
            $table->id();
            $table->foreignId('tenant_id')->constrained('tenants')->cascadeOnDelete();
            $table->foreignId('payroll_item_id')->constrained('hr_payroll_items')->cascadeOnDelete();
            $table->foreignId('employee_id')->constrained('hr_employees')->cascadeOnDelete();
            $table->string('payslip_number', 50)->unique();
            $table->string('pdf_path', 255)->nullable();
            $table->boolean('is_sent')->default(false);
            $table->dateTime('sent_at')->nullable();
            $table->enum('sent_via', ['email', 'system'])->nullable();
            $table->dateTime('viewed_at')->nullable();
            $table->timestamps();

            $table->index(['employee_id', 'tenant_id']);
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('hr_payslips');
        Schema::dropIfExists('hr_payroll_approvals');
        Schema::dropIfExists('hr_payroll_items');
        Schema::dropIfExists('hr_payroll_runs');
        Schema::dropIfExists('hr_approval_hierarchies');
        Schema::dropIfExists('hr_salary_components');
        Schema::dropIfExists('hr_payroll_configs');

        // Remove work_schedule_id FK from hr_employees
        Schema::table('hr_employees', function (Blueprint $table) {
            $table->dropForeign(['work_schedule_id']);
        });

        Schema::dropIfExists('hr_work_schedule_days');
        Schema::dropIfExists('hr_work_schedules');
    }
};
