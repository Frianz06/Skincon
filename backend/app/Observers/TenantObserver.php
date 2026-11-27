<?php

namespace App\Observers;

use App\Models\HrDepartment;
use App\Models\HrLeaveType;
use App\Models\HrPosition;
use App\Models\HrSalaryComponent;
use App\Models\Tenant;
use App\Models\Role;
use App\Services\HrEmployeeService;
use App\Services\PermissionCatalogService;
use Illuminate\Support\Facades\Log;

/**
 * TenantObserver
 * 
 * Observes Tenant model events to automatically manage tenant-scoped roles.
 * - On tenant creation: Auto-generate "Owner" role with tenant permissions
 * - On tenant deletion: Log cleanup (cascade handled by FK)
 */
class TenantObserver
{
    /**
     * Handle the Tenant "created" event.
     * Auto-generate an "Owner" role with all tenant permissions.
     */
    public function created(Tenant $tenant): void
    {
        try {
            // Get the system owner role to copy permissions from
            $systemOwnerRole = Role::where('name', 'owner')
                ->where('is_system_role', true)
                ->first();

            if (!$systemOwnerRole) {
                Log::warning("TenantObserver: System owner role not found. Creating Owner role for tenant {$tenant->id} with default tenant permissions.");
                
                // Fallback: Use tenant permissions from catalog
                $permissions = PermissionCatalogService::tenantPermissions();
            } else {
                // Copy permissions from system owner role
                $permissions = $systemOwnerRole->permissions->pluck('name')->toArray();
            }

            // Filter to only include tenant permissions (safety check)
            $platformPermissions = PermissionCatalogService::platformPermissions();
            $tenantPermissions = array_values(array_diff($permissions, $platformPermissions));

            // Create the Owner role for this tenant
            $ownerRole = Role::create([
                'name' => 'Owner',
                'guard_name' => 'web',
                'tenant_id' => $tenant->id,
                'is_system_role' => false,
                'description' => 'Full access to all tenant features. Auto-generated on tenant creation.',
            ]);

            // Assign tenant permissions only
            $ownerRole->syncPermissions($tenantPermissions);

            Log::info("TenantObserver: Created Owner role for tenant {$tenant->id} ({$tenant->name}) with " . count($tenantPermissions) . " permissions");

        } catch (\Exception $e) {
            Log::error("TenantObserver: Failed to create Owner role for tenant {$tenant->id}: " . $e->getMessage());
        }

        // Seed default leave types
        try {
            $leaveTypesCreated = HrLeaveType::createDefaultsForTenant($tenant->id);
            Log::info("TenantObserver: Created {$leaveTypesCreated} default leave types for tenant {$tenant->id} ({$tenant->name})");
        } catch (\Exception $e) {
            Log::error("TenantObserver: Failed to create leave types for tenant {$tenant->id}: " . $e->getMessage());
        }

        // Seed default departments (this also creates each department's positions,
        // so it must run before the standalone position defaults below)
        try {
            $departmentsCreated = HrDepartment::createDefaultsForTenant($tenant->id);
            Log::info("TenantObserver: Created {$departmentsCreated} default departments for tenant {$tenant->id} ({$tenant->name})");
        } catch (\Exception $e) {
            Log::error("TenantObserver: Failed to create departments for tenant {$tenant->id}: " . $e->getMessage());
        }

        // Seed default positions
        try {
            $positionsCreated = HrPosition::createDefaultsForTenant($tenant->id);
            Log::info("TenantObserver: Created {$positionsCreated} default positions for tenant {$tenant->id} ({$tenant->name})");
        } catch (\Exception $e) {
            Log::error("TenantObserver: Failed to create positions for tenant {$tenant->id}: " . $e->getMessage());
        }

        // Seed default salary components
        try {
            $componentsCreated = HrSalaryComponent::createDefaultsForTenant($tenant->id);
            Log::info("TenantObserver: Created {$componentsCreated} default salary components for tenant {$tenant->id} ({$tenant->name})");
        } catch (\Exception $e) {
            Log::error("TenantObserver: Failed to create salary components for tenant {$tenant->id}: " . $e->getMessage());
        }

        // Auto-create HR employee record for the tenant owner
        try {
            $owner = $tenant->owner();
            if ($owner) {
                $employee = HrEmployeeService::createForUser($owner, [
                    'tenant_id' => $tenant->id,
                    'date_hired' => $owner->created_at?->toDateString() ?? now()->toDateString(),
                ]);
                if ($employee) {
                    Log::info("TenantObserver: Created HR employee record for owner (user #{$owner->id}) of tenant {$tenant->id}");
                }
            }
        } catch (\Exception $e) {
            Log::error("TenantObserver: Failed to create HR record for tenant owner {$tenant->id}: " . $e->getMessage());
        }
    }

    /**
     * Handle the Tenant "deleted" event.
     * Log cleanup - cascade delete handles role removal via FK.
     */
    public function deleted(Tenant $tenant): void
    {
        $deletedCount = Role::where('tenant_id', $tenant->id)->count();
        Log::info("TenantObserver: Tenant {$tenant->id} ({$tenant->name}) deleted. {$deletedCount} tenant-scoped roles will be cascade deleted.");
    }

    /**
     * Handle the Tenant "restored" event (for soft deletes).
     */
    public function restored(Tenant $tenant): void
    {
        // Check if Owner role exists, recreate if missing
        $existingOwnerRole = Role::where('tenant_id', $tenant->id)
            ->where('name', 'Owner')
            ->first();

        if (!$existingOwnerRole) {
            Log::info("TenantObserver: Tenant {$tenant->id} restored but Owner role missing. Recreating...");
            $this->created($tenant);
        }
    }
}
