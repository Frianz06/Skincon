<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        // Allow procurement to reuse the shared approval hierarchy.
        // MODIFY COLUMN ... ENUM is MySQL-specific; SQLite (used by the test
        // suite) stores enums as plain text and needs no widening at all.
        $this->widenApprovalType(['payroll', 'leave', 'overtime', 'purchase_order']);

        Schema::table('scm_purchase_orders', function (Blueprint $table) {
            $table->unsignedInteger('current_approval_level')->default(0)->after('status');
        });
    }

    public function down(): void
    {
        Schema::table('scm_purchase_orders', function (Blueprint $table) {
            $table->dropColumn('current_approval_level');
        });

        DB::table('hr_approval_hierarchies')->where('approval_type', 'purchase_order')->delete();
        $this->widenApprovalType(['payroll', 'leave', 'overtime']);
    }

    private function widenApprovalType(array $values): void
    {
        if (DB::getDriverName() !== 'mysql') {
            return;
        }

        $list = implode(', ', array_map(fn ($value) => "'{$value}'", $values));
        DB::statement("ALTER TABLE hr_approval_hierarchies MODIFY COLUMN approval_type ENUM({$list}) NOT NULL");
    }
};
