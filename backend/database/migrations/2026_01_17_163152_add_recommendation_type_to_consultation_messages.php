<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;
use Illuminate\Support\Facades\DB;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        // First, change enum to add 'recommendation' type
        // MySQL requires recreating the column to change enum values
        if (DB::getDriverName() === 'mysql') {
            DB::statement("ALTER TABLE consultation_messages MODIFY COLUMN message_type ENUM('text', 'image', 'system', 'recommendation') DEFAULT 'text'");
        }

        // Add columns for recommendations
        Schema::table('consultation_messages', function (Blueprint $table) {
            $table->foreignId('product_id')->nullable()->after('image_metadata')->constrained()->onDelete('set null');
            $table->foreignId('service_id')->nullable()->after('product_id')->constrained()->onDelete('set null');
            $table->json('recommendation_data')->nullable()->after('service_id'); // Store extra recommendation details

            $table->index('product_id');
            $table->index('service_id');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('consultation_messages', function (Blueprint $table) {
            $table->dropForeign(['product_id']);
            $table->dropForeign(['service_id']);
            $table->dropColumn(['product_id', 'service_id', 'recommendation_data']);
        });

        if (DB::getDriverName() === 'mysql') {
            DB::statement("ALTER TABLE consultation_messages MODIFY COLUMN message_type ENUM('text', 'image', 'system') DEFAULT 'text'");
        }
    }
};
