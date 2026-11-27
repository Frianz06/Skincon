<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('consultation_messages', function (Blueprint $table) {
            $table->boolean('is_auto_reply')->default(false)->after('message_type');
        });

        Schema::table('crm_messages', function (Blueprint $table) {
            $table->boolean('is_auto_reply')->default(false)->after('message_type');
        });
    }

    public function down(): void
    {
        Schema::table('consultation_messages', function (Blueprint $table) {
            $table->dropColumn('is_auto_reply');
        });

        Schema::table('crm_messages', function (Blueprint $table) {
            $table->dropColumn('is_auto_reply');
        });
    }
};
