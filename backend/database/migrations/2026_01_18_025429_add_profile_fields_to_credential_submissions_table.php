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
            $table->decimal('consultation_fee', 10, 2)->nullable()->after('years_of_experience');
            $table->text('bio')->nullable()->after('consultation_fee');
            $table->json('education')->nullable()->after('bio');
            $table->json('certifications')->nullable()->after('education');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('credential_submissions', function (Blueprint $table) {
            $table->dropColumn(['consultation_fee', 'bio', 'education', 'certifications']);
        });
    }
};
