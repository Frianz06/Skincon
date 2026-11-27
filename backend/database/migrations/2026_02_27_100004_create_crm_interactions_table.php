<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('crm_interactions', function (Blueprint $table) {
            $table->id();
            $table->foreignId('tenant_id')->constrained('tenants')->cascadeOnDelete();
            $table->foreignId('customer_id')->constrained('crm_customers')->cascadeOnDelete();
            $table->foreignId('user_id')->nullable()->constrained('users')->nullOnDelete();
            $table->enum('type', ['note', 'call', 'email', 'consultation', 'order', 'appointment', 'support_chat', 'other'])->default('note');
            $table->string('subject')->nullable();
            $table->text('notes')->nullable();
            $table->dateTime('interaction_date')->nullable();
            $table->date('next_follow_up_date')->nullable();
            $table->nullableMorphs('related');
            $table->timestamps();

            $table->index(['tenant_id', 'customer_id']);
            $table->index(['customer_id', 'type']);
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('crm_interactions');
    }
};
