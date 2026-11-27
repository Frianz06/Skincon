<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;
use Illuminate\Support\Facades\DB;

return new class extends Migration
{
    public function up(): void
    {
        // Add 'support_chat' to the crm_interactions.type enum if the table exists
        if (Schema::hasTable('crm_interactions') && DB::getDriverName() === 'mysql') {
            DB::statement("ALTER TABLE crm_interactions MODIFY COLUMN type ENUM('note', 'call', 'email', 'consultation', 'order', 'appointment', 'support_chat', 'other') NOT NULL DEFAULT 'note'");
        }
    }

    public function down(): void
    {
        if (Schema::hasTable('crm_interactions') && DB::getDriverName() === 'mysql') {
            DB::statement("ALTER TABLE crm_interactions MODIFY COLUMN type ENUM('note', 'call', 'email', 'consultation', 'order', 'appointment', 'other') NOT NULL DEFAULT 'note'");
        }
    }
};
