<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * The prescriber's handwritten signature, uploaded with their credentials so
     * it is reviewed and approved by the platform admin alongside the PRC
     * license before it can appear on a printed prescription.
     */
    public function up(): void
    {
        Schema::table('credential_submissions', function (Blueprint $table) {
            $table->text('signature_path')->nullable()->after('selfie_photo_path');
        });
    }

    public function down(): void
    {
        Schema::table('credential_submissions', function (Blueprint $table) {
            $table->dropColumn('signature_path');
        });
    }
};
