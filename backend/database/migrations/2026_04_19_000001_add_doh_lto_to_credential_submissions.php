<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('credential_submissions', function (Blueprint $table) {
            $table->text('doh_lto_path')->nullable()->after('bir_registration_path');
        });
    }

    public function down(): void
    {
        Schema::table('credential_submissions', function (Blueprint $table) {
            $table->dropColumn('doh_lto_path');
        });
    }
};
