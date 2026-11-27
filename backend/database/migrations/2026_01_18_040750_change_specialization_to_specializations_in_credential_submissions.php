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
        Schema::table('credential_submissions', function (Blueprint $table) {
            // Drop old specialization column if exists
            if (Schema::hasColumn('credential_submissions', 'specialization')) {
                $table->dropColumn('specialization');
            }
            // Add new specializations JSON column
            $table->json('specializations')->nullable()->after('prc_license_number');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('credential_submissions', function (Blueprint $table) {
            $table->dropColumn('specializations');
            $table->string('specialization')->nullable()->after('prc_license_number');
        });
    }
};
