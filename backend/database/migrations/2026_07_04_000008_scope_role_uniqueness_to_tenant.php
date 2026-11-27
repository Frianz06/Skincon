<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

/**
 * Roles are tenant-scoped, but the original Spatie unique index is on
 * (name, guard_name) only. `2026_02_05_100000_add_tenant_scope_to_roles`
 * added the tenant_id column without replacing that index, so a tenant's
 * auto-generated "Owner" role collided with the global system "owner" role
 * (MySQL collation is case-insensitive) and was never created.
 *
 * Replace it with (name, guard_name, tenant_id) so the same role name may
 * exist once per tenant, plus once globally as a system role.
 */
return new class extends Migration
{
    private const OLD_INDEX = 'roles_name_guard_name_unique';
    private const NEW_INDEX = 'roles_name_guard_tenant_unique';

    public function up(): void
    {
        if (!$this->indexExists(self::NEW_INDEX)) {
            Schema::table('roles', function (Blueprint $table) {
                if ($this->indexExists(self::OLD_INDEX)) {
                    $table->dropUnique(self::OLD_INDEX);
                }
                $table->unique(['name', 'guard_name', 'tenant_id'], self::NEW_INDEX);
            });
        }
    }

    public function down(): void
    {
        // Collapsing back can fail if two tenants share a role name — remove the
        // tenant-scoped duplicates first so the original index can be restored.
        DB::table('roles')->whereNotNull('tenant_id')->delete();

        Schema::table('roles', function (Blueprint $table) {
            if ($this->indexExists(self::NEW_INDEX)) {
                $table->dropUnique(self::NEW_INDEX);
            }
            $table->unique(['name', 'guard_name'], self::OLD_INDEX);
        });
    }

    private function indexExists(string $index): bool
    {
        // Schema::getIndexes() works across drivers; querying
        // information_schema directly would break the SQLite test suite.
        return collect(Schema::getIndexes('roles'))
            ->contains(fn (array $existing) => strcasecmp($existing['name'], $index) === 0);
    }
};
