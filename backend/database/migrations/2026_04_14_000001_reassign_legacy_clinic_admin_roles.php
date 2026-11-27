<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Support\Facades\DB;

/**
 * Reassign legacy clinic_admin / clinic_manager users to the branch_manager role.
 *
 * When the RolePermissionSeeder was updated, it deleted the old 'clinic_admin'
 * and 'clinic_manager' Spatie roles. Users who held those roles were left with
 * no Spatie role, causing them to fail permission checks (e.g., view_scm_suppliers,
 * manage_scm_purchase_orders). The seeder now uses 'branch_manager' for the same
 * function, so we:
 *   1. Ensure the 'branch_manager' Spatie role exists.
 *   2. Re-assign it to any user whose user_type is 'clinic_admin' or 'clinic_manager'
 *      that does not already have a role assignment.
 *   3. Update user_type to 'branch_manager' for consistency.
 */
return new class extends Migration
{
    public function up(): void
    {
        // 1. Ensure branch_manager role exists
        $branchManagerRole = DB::table('roles')
            ->where('name', 'branch_manager')
            ->where('guard_name', 'web')
            ->first();

        if (!$branchManagerRole) {
            // Role will be created by seeder; skip for now
            return;
        }

        $roleId = $branchManagerRole->id;

        // 2. Find users with legacy user_type that have no role assignment
        $legacyTypes = ['clinic_admin', 'clinic_manager'];

        $legacyUsers = DB::table('users')
            ->whereIn('user_type', $legacyTypes)
            ->get(['id', 'user_type']);

        foreach ($legacyUsers as $user) {
            // Check if user already has any role
            $hasRole = DB::table('model_has_roles')
                ->where('model_id', $user->id)
                ->where('model_type', 'App\\Models\\User')
                ->exists();

            if (!$hasRole) {
                // Assign branch_manager role
                DB::table('model_has_roles')->insertOrIgnore([
                    'role_id' => $roleId,
                    'model_type' => 'App\\Models\\User',
                    'model_id' => $user->id,
                ]);
            }
        }

        // 3. Normalize user_type to branch_manager for legacy types
        DB::table('users')
            ->whereIn('user_type', $legacyTypes)
            ->update(['user_type' => 'branch_manager']);
    }

    public function down(): void
    {
        // No rollback — this is a data normalisation; reverting would re-introduce the mismatch.
    }
};
