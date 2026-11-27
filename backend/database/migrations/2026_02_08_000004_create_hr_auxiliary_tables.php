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
        Schema::create('clinic_holidays', function (Blueprint $table) {
            $table->id();
            $table->foreignId('tenant_id')->constrained('tenants')->cascadeOnDelete();
            $table->foreignId('clinic_id')->constrained('clinics')->cascadeOnDelete();
            $table->date('date');
            $table->string('name', 255);
            $table->enum('type', ['holiday', 'blackout'])->default('holiday');
            $table->boolean('is_recurring')->default(false);
            $table->text('reason')->nullable();
            $table->timestamps();
            $table->softDeletes();

            $table->unique(['clinic_id', 'date']);
            $table->index('date');
        });

        Schema::create('hr_tickets', function (Blueprint $table) {
            $table->id();
            $table->foreignId('tenant_id')->constrained('tenants')->cascadeOnDelete();
            $table->foreignId('user_id')->constrained('users')->cascadeOnDelete();
            $table->foreignId('assigned_to')->nullable()->constrained('users')->nullOnDelete();
            $table->string('subject', 255);
            $table->enum('category', ['billing', 'technical_issue', 'account', 'feature_request', 'clinic_setup', 'subscription', 'compliance', 'bug_report', 'other'])->default('other');
            $table->enum('status', ['open', 'in_progress', 'resolved', 'closed'])->default('open');
            $table->enum('priority', ['low', 'normal', 'high', 'urgent'])->default('normal');
            $table->timestamp('last_message_at')->nullable();
            $table->timestamp('resolved_at')->nullable();
            $table->timestamp('closed_at')->nullable();
            $table->timestamps();
            $table->softDeletes();

            $table->index(['tenant_id', 'status']);
            $table->index(['tenant_id', 'user_id']);
            $table->index(['tenant_id', 'assigned_to']);
        });

        Schema::create('hr_ticket_messages', function (Blueprint $table) {
            $table->id();
            $table->foreignId('hr_ticket_id')->constrained('hr_tickets')->cascadeOnDelete();
            $table->foreignId('sender_id')->constrained('users')->cascadeOnDelete();
            $table->enum('sender_type', ['tenant_user', 'support_agent'])->default('tenant_user');
            $table->enum('message_type', ['text', 'image', 'system'])->default('text');
            $table->text('message')->nullable();
            $table->string('image_path', 255)->nullable();
            $table->json('image_metadata')->nullable();
            $table->boolean('is_read')->default(false);
            $table->timestamp('read_at')->nullable();
            $table->timestamps();
            $table->softDeletes();

            $table->index('hr_ticket_id');
            $table->index('sender_id');
            $table->index('is_read');
            $table->index('created_at');
        });

        Schema::create('hr_job_postings', function (Blueprint $table) {
            $table->id();
            $table->foreignId('tenant_id')->constrained('tenants')->cascadeOnDelete();
            $table->foreignId('clinic_id')->constrained('clinics')->cascadeOnDelete();
            $table->foreignId('position_id')->nullable()->constrained('hr_positions')->nullOnDelete();
            $table->string('title', 255);
            $table->text('description')->nullable();
            $table->text('requirements')->nullable();
            $table->enum('type', ['full_time', 'part_time', 'contract'])->default('full_time');
            $table->enum('status', ['draft', 'published', 'closed'])->default('draft');
            $table->date('deadline')->nullable();
            $table->integer('slots')->default(1);
            $table->timestamp('published_at')->nullable();
            $table->timestamp('closed_at')->nullable();
            $table->timestamps();
            $table->softDeletes();

            $table->index(['tenant_id', 'status']);
            $table->index(['clinic_id', 'status']);
        });

        Schema::create('hr_applications', function (Blueprint $table) {
            $table->id();
            $table->foreignId('tenant_id')->constrained('tenants')->cascadeOnDelete();
            $table->foreignId('job_posting_id')->constrained('hr_job_postings')->cascadeOnDelete();
            $table->string('applicant_name', 255);
            $table->string('applicant_email', 255);
            $table->string('applicant_phone', 50)->nullable();
            $table->string('resume_path', 500)->nullable();
            $table->text('cover_letter')->nullable();
            $table->enum('status', ['submitted', 'under_review', 'shortlisted', 'rejected', 'hired'])->default('submitted');
            $table->foreignId('reviewer_id')->nullable()->constrained('users')->nullOnDelete();
            $table->timestamp('reviewed_at')->nullable();
            $table->text('reviewer_notes')->nullable();
            $table->timestamps();
            $table->softDeletes();

            $table->index(['tenant_id', 'status']);
            $table->index(['job_posting_id', 'status']);
            $table->index('applicant_email');
        });

        Schema::create('hr_interviews', function (Blueprint $table) {
            $table->id();
            $table->foreignId('tenant_id')->constrained('tenants')->cascadeOnDelete();
            $table->foreignId('application_id')->constrained('hr_applications')->cascadeOnDelete();
            $table->dateTime('scheduled_at');
            $table->integer('duration_minutes')->default(30);
            $table->enum('type', ['in_person', 'video', 'phone'])->default('in_person');
            $table->string('location', 255)->nullable();
            $table->string('meeting_link', 500)->nullable();
            $table->enum('status', ['scheduled', 'completed', 'cancelled', 'no_show'])->default('scheduled');
            $table->enum('outcome', ['passed', 'failed', 'pending'])->default('pending');
            $table->foreignId('interviewer_id')->nullable()->constrained('users')->nullOnDelete();
            $table->text('notes')->nullable();
            $table->timestamps();

            $table->index(['tenant_id', 'status']);
            $table->index(['application_id', 'status']);
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('hr_interviews');
        Schema::dropIfExists('hr_applications');
        Schema::dropIfExists('hr_job_postings');
        Schema::dropIfExists('hr_ticket_messages');
        Schema::dropIfExists('hr_tickets');
        Schema::dropIfExists('clinic_holidays');
    }
};
