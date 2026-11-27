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
            $table->string('selfie_photo_path', 2048)->nullable()->after('government_id_number');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('credential_submissions', function (Blueprint $table) {
            $table->dropColumn('selfie_photo_path');
        });
    }
};
