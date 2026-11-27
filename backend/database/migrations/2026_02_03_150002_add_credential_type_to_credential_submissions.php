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
            // Add credential type to distinguish between clinic and dermatologist credentials
            $table->enum('credential_type', ['clinic', 'dermatologist'])->default('dermatologist')->after('user_id');
            
            // Add clinic_id for clinic credentials
            $table->foreignId('clinic_id')->nullable()->after('credential_type')->constrained()->onDelete('cascade');
            
            // Add clinic-specific document fields (using TEXT for paths to avoid row size limits)
            $table->text('business_permit_path')->nullable()->after('clinic_documents_path');
            $table->string('business_permit_number', 100)->nullable()->after('business_permit_path');
            $table->text('dti_registration_path')->nullable()->after('business_permit_number');
            $table->string('dti_registration_number', 100)->nullable()->after('dti_registration_path');
            $table->text('bir_registration_path')->nullable()->after('dti_registration_number');
            $table->text('sanitary_permit_path')->nullable()->after('bir_registration_path');
            
            $table->index('credential_type');
            $table->index('clinic_id');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('credential_submissions', function (Blueprint $table) {
            $table->dropForeign(['clinic_id']);
            $table->dropColumn([
                'credential_type',
                'clinic_id',
                'business_permit_path',
                'business_permit_number',
                'dti_registration_path',
                'dti_registration_number',
                'bir_registration_path',
                'sanitary_permit_path'
            ]);
        });
    }
};
