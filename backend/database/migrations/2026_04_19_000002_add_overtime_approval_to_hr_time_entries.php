<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('hr_time_entries', function (Blueprint $table) {
            $table->integer('detected_overtime_minutes')->default(0)->after('overtime_hours');
            $table->string('overtime_status', 20)->default('none')->after('detected_overtime_minutes');
            $table->string('overtime_type', 20)->nullable()->after('overtime_status');
            $table->decimal('approved_overtime_hours', 5, 2)->default(0)->after('overtime_type');
            $table->unsignedBigInteger('overtime_approved_by')->nullable()->after('approved_overtime_hours');
            $table->timestamp('overtime_approved_at')->nullable()->after('overtime_approved_by');
            $table->text('overtime_notes')->nullable()->after('overtime_approved_at');
            $table->boolean('is_overtime_legacy')->default(false)->after('overtime_notes');

            $table->foreign('overtime_approved_by')->references('id')->on('users')->nullOnDelete();
            $table->index(['overtime_status', 'is_overtime_legacy']);
        });

        // Flag all existing rows as legacy and zero out their OT so old data is excluded from payroll.
        DB::table('hr_time_entries')->update([
            'is_overtime_legacy' => true,
            'overtime_hours' => 0,
            'overtime_status' => 'none',
        ]);
    }

    public function down(): void
    {
        Schema::table('hr_time_entries', function (Blueprint $table) {
            $table->dropForeign(['overtime_approved_by']);
            $table->dropIndex(['overtime_status', 'is_overtime_legacy']);
            $table->dropColumn([
                'detected_overtime_minutes',
                'overtime_status',
                'overtime_type',
                'approved_overtime_hours',
                'overtime_approved_by',
                'overtime_approved_at',
                'overtime_notes',
                'is_overtime_legacy',
            ]);
        });
    }
};
