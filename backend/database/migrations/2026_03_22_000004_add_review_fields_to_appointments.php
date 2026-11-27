<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('appointments', function (Blueprint $table) {
            $table->tinyInteger('rating')->nullable()->after('status');
            $table->text('review')->nullable()->after('rating');
            $table->timestamp('reviewed_at')->nullable()->after('review');
        });
    }

    public function down(): void
    {
        Schema::table('appointments', function (Blueprint $table) {
            $table->dropColumn(['rating', 'review', 'reviewed_at']);
        });
    }
};
