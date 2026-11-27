<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('crm_customers', function (Blueprint $table) {
            $table->id();
            $table->foreignId('tenant_id')->constrained('tenants')->cascadeOnDelete();
            $table->foreignId('user_id')->nullable()->constrained('users')->nullOnDelete();
            $table->string('first_name');
            $table->string('last_name')->nullable();
            $table->string('email')->nullable();
            $table->string('phone')->nullable();
            $table->enum('source', ['walk_in', 'online', 'referral', 'social_media', 'imported', 'other'])->default('online');
            $table->enum('status', ['active', 'inactive', 'churned'])->default('active');
            $table->enum('segment', ['new', 'regular', 'loyal', 'vip'])->default('new');
            $table->decimal('lifetime_value', 12, 2)->default(0);
            $table->unsignedInteger('total_orders')->default(0);
            $table->unsignedInteger('total_consultations')->default(0);
            $table->unsignedInteger('total_appointments')->default(0);
            $table->dateTime('last_interaction_at')->nullable();
            $table->dateTime('last_purchase_at')->nullable();
            $table->text('notes')->nullable();
            $table->json('custom_fields')->nullable();
            $table->timestamps();
            $table->softDeletes();

            $table->unique(['tenant_id', 'user_id']);
            $table->index(['tenant_id', 'status']);
            $table->index(['tenant_id', 'segment']);
        });

        // Add deferred FK from crm_conversations to crm_customers
        Schema::table('crm_conversations', function (Blueprint $table) {
            $table->foreign('customer_id')->references('id')->on('crm_customers')->nullOnDelete();
        });
    }

    public function down(): void
    {
        Schema::table('crm_conversations', function (Blueprint $table) {
            if (Schema::hasColumn('crm_conversations', 'customer_id')) {
                $table->dropForeign(['customer_id']);
            }
        });
        Schema::dropIfExists('crm_customers');
    }
};
