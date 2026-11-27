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
        Schema::create('audit_logs', function (Blueprint $table) {
            $table->id();
            
            // Tenant scoping (null = platform-level action)
            $table->foreignId('tenant_id')->nullable()->constrained()->nullOnDelete();
            
            // Who performed the action
            $table->foreignId('user_id')->nullable()->constrained()->nullOnDelete();
            $table->string('user_name')->nullable(); // Denormalized for display even if user deleted
            $table->string('user_email')->nullable();
            
            // What action was performed
            $table->string('action'); // e.g., 'created', 'updated', 'deleted', 'login', 'logout', 'approved', 'rejected'
            $table->string('action_category'); // e.g., 'auth', 'rbac', 'credential', 'consultation', 'order'
            
            // What entity was affected
            $table->string('auditable_type')->nullable(); // Model class name
            $table->unsignedBigInteger('auditable_id')->nullable(); // Model ID
            $table->string('auditable_name')->nullable(); // Human-readable entity name
            
            // Change details
            $table->json('old_values')->nullable(); // Previous state
            $table->json('new_values')->nullable(); // New state
            $table->text('description')->nullable(); // Human-readable description
            
            // Context
            $table->string('ip_address', 45)->nullable();
            $table->text('user_agent')->nullable();
            $table->string('method')->nullable(); // HTTP method
            $table->string('url')->nullable(); // Request URL
            
            // Additional metadata
            $table->json('metadata')->nullable();
            
            $table->timestamps();

            // Indexes for efficient querying
            $table->index(['tenant_id', 'created_at']);
            $table->index(['user_id', 'created_at']);
            $table->index(['action', 'created_at']);
            $table->index(['action_category', 'created_at']);
            $table->index(['auditable_type', 'auditable_id']);
            $table->index('created_at');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('audit_logs');
    }
};
