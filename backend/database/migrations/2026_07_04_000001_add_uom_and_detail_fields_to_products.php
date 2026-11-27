<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('products', function (Blueprint $table) {
            $table->string('unit_of_measure', 50)->nullable()->after('size_volume');
            $table->text('side_effects')->nullable()->after('warnings');
            $table->json('benefits')->nullable()->after('side_effects');
            $table->json('drawbacks')->nullable()->after('benefits');
        });
    }

    public function down(): void
    {
        Schema::table('products', function (Blueprint $table) {
            $table->dropColumn(['unit_of_measure', 'side_effects', 'benefits', 'drawbacks']);
        });
    }
};
