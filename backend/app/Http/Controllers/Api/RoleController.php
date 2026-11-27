<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Role;
use App\Models\User;
use App\Services\PermissionCatalogService;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;
use Spatie\Permission\Models\Permission;

/**
 * RoleController
 * 
 * Manages roles and permissions for Dual RBAC architecture.
 * - Platform RBAC: Super admin manages DermaApp employee roles (tenant_id = NULL)
 * - Tenant RBAC: Owners manage clinic staff roles (tenant_id = X)
 */
class RoleController extends Controller
{
    /**
     * List roles accessible by the authenticated user.
     * Super admin: all roles (platform + all tenants)
     * Tenant owner: system roles + their custom roles
     */
    public function index(Request $request): JsonResponse
    {
        $user = $request->user();

        if ($user->bypassesRbac()) {
            // Super admin sees ALL roles (platform + all tenants)
            $roles = Role::with(['permissions', 'tenant'])
                ->orderBy('is_system_role', 'desc')
                ->orderBy('tenant_id')
                ->orderBy('name')
                ->get();
        } elseif ($user->tenant_id) {
            // Tenant users see system roles + their tenant's custom roles
            $roles = Role::accessibleByTenant($user->tenant_id)
                ->with('permissions')
                ->orderBy('is_system_role', 'desc')
                ->orderBy('name')
                ->get();
        } else {
            // Users without tenant see only system roles
            $roles = Role::systemRoles()
                ->with('permissions')
                ->orderBy('name')
                ->get();
        }

        return response()->json([
            'success' => true,
            'data' => $roles->map(function ($role) {
                return [
                    'id' => $role->id,
                    'name' => $role->name,
                    'guard_name' => $role->guard_name,
                    'tenant_id' => $role->tenant_id,
                    'is_system_role' => $role->is_system_role,
                    'description' => $role->description,
                    'permissions' => $role->permissions->pluck('name'),
                    'permissions_count' => $role->permissions->count(),
                    'is_editable' => $role->isEditable(),
                    'is_deletable' => $role->isDeletable(),
                    'users_count' => $role->users()->count(),
                    'created_at' => $role->created_at,
                    'updated_at' => $role->updated_at,
                ];
            }),
        ]);
    }

    /**
     * Get a single role with permissions.
     */
    public function show(Request $request, int $id): JsonResponse
    {
        $user = $request->user();
        $role = Role::with('permissions')->findOrFail($id);

        // Authorization: Super admin can view any role
        // Tenant users can only view system roles or their own tenant's roles
        if (!$user->bypassesRbac()) {
            if (!$role->is_system_role && $role->tenant_id !== $user->tenant_id) {
                return response()->json([
                    'success' => false,
                    'message' => 'Unauthorized. You can only view your own tenant\'s roles.',
                ], 403);
            }
        }

        return response()->json([
            'success' => true,
            'data' => [
                'id' => $role->id,
                'name' => $role->name,
                'guard_name' => $role->guard_name,
                'tenant_id' => $role->tenant_id,
                'is_system_role' => $role->is_system_role,
                'description' => $role->description,
                'permissions' => $role->permissions->pluck('name'),
                'permissions_count' => $role->permissions->count(),
                'is_editable' => $role->isEditable(),
                'is_deletable' => $role->isDeletable(),
                'users_count' => $role->users()->count(),
                'created_at' => $role->created_at,
                'updated_at' => $role->updated_at,
            ],
        ]);
    }

    /**
     * Create a new custom role.
     * Super admin: Creates platform roles (tenant_id = NULL) or tenant roles
     * Tenant owner: Creates only tenant-scoped roles
     */
    public function store(Request $request): JsonResponse
    {
        $user = $request->user();

        // Authorization check
        if (!$user->bypassesRbac() && !$user->hasAnyRole(['owner', 'branch_manager'])) {
            return response()->json([
                'success' => false,
                'message' => 'Unauthorized. Only owners and branch managers can create roles.',
            ], 403);
        }

        $validator = Validator::make($request->all(), [
            'name' => 'required|string|max:255',
            'description' => 'nullable|string|max:1000',
            'permissions' => 'required|array|min:1',
            'permissions.*' => 'string|exists:permissions,name',
            'tenant_id' => 'nullable|exists:tenants,id', // Super admin can specify tenant
        ]);

        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'message' => 'Validation failed',
                'errors' => $validator->errors(),
            ], 422);
        }

        // Determine tenant_id for the new role
        if ($user->bypassesRbac()) {
            // Super admin can create platform roles (NULL) or tenant roles (specific tenant_id)
            $tenantId = $request->tenant_id ?? null;
        } else {
            // Tenant users can only create roles for their own tenant
            $tenantId = $user->tenant_id;
        }

        // Check for duplicate role name within same scope
        $existingRole = Role::where('name', $request->name)
            ->where('tenant_id', $tenantId)
            ->first();

        if ($existingRole) {
            return response()->json([
                'success' => false,
                'message' => 'A role with this name already exists.',
            ], 422);
        }

        // Validate permissions using PermissionCatalogService
        $requestedPermissions = $request->permissions ?? [];
        $assignablePermissions = PermissionCatalogService::assignablePermissions($user);

        $invalidPermissions = array_diff($requestedPermissions, $assignablePermissions);
        if (!empty($invalidPermissions)) {
            return response()->json([
                'success' => false,
                'message' => 'You cannot assign these permissions: ' . implode(', ', $invalidPermissions),
                'unauthorized_permissions' => array_values($invalidPermissions),
            ], 403);
        }

        // Create the role
        $role = Role::create([
            'name' => $request->name,
            'guard_name' => 'web',
            'tenant_id' => $tenantId,
            'is_system_role' => false, // Custom roles are never system roles
            'description' => $request->description,
        ]);

        // Assign permissions
        if (!empty($requestedPermissions)) {
            $role->syncPermissions($requestedPermissions);
        }

        // Clear permission cache
        app()[\Spatie\Permission\PermissionRegistrar::class]->forgetCachedPermissions();

        return response()->json([
            'success' => true,
            'data' => [
                'id' => $role->id,
                'name' => $role->name,
                'tenant_id' => $role->tenant_id,
                'is_system_role' => $role->is_system_role,
                'description' => $role->description,
                'permissions' => $role->permissions->pluck('name'),
            ],
            'message' => 'Role created successfully.',
        ], 201);
    }

    /**
     * Update an existing role.
     */
    public function update(Request $request, int $id): JsonResponse
    {
        $user = $request->user();
        $role = Role::findOrFail($id);

        // System roles cannot be edited
        if (!$role->isEditable()) {
            return response()->json([
                'success' => false,
                'message' => 'System roles cannot be modified.',
            ], 403);
        }

        // Authorization: Tenant users can only update their own tenant's roles
        if (!$user->bypassesRbac()) {
            if ($role->tenant_id !== $user->tenant_id) {
                return response()->json([
                    'success' => false,
                    'message' => 'Unauthorized. You can only update your own tenant\'s roles.',
                ], 403);
            }
        }

        $validator = Validator::make($request->all(), [
            'name' => "sometimes|string|max:255",
            'description' => 'nullable|string|max:1000',
            'permissions' => 'sometimes|array',
            'permissions.*' => 'string|exists:permissions,name',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'message' => 'Validation failed',
                'errors' => $validator->errors(),
            ], 422);
        }

        // Check for duplicate name (excluding current role)
        if ($request->has('name') && $request->name !== $role->name) {
            $existingRole = Role::where('name', $request->name)
                ->where('tenant_id', $role->tenant_id)
                ->where('id', '!=', $role->id)
                ->first();

            if ($existingRole) {
                return response()->json([
                    'success' => false,
                    'message' => 'A role with this name already exists.',
                ], 422);
            }
        }

        // Validate permissions
        if ($request->has('permissions')) {
            $assignablePermissions = PermissionCatalogService::assignablePermissions($user);
            $invalidPermissions = array_diff($request->permissions, $assignablePermissions);
            
            if (!empty($invalidPermissions)) {
                return response()->json([
                    'success' => false,
                    'message' => 'You cannot assign these permissions: ' . implode(', ', $invalidPermissions),
                    'unauthorized_permissions' => array_values($invalidPermissions),
                ], 403);
            }
        }

        // Update role
        if ($request->has('name')) {
            $role->name = $request->name;
        }
        if ($request->has('description')) {
            $role->description = $request->description;
        }
        $role->save();

        // Update permissions
        if ($request->has('permissions')) {
            $role->syncPermissions($request->permissions);
        }

        // Clear permission cache
        app()[\Spatie\Permission\PermissionRegistrar::class]->forgetCachedPermissions();

        return response()->json([
            'success' => true,
            'data' => [
                'id' => $role->id,
                'name' => $role->name,
                'tenant_id' => $role->tenant_id,
                'is_system_role' => $role->is_system_role,
                'description' => $role->description,
                'permissions' => $role->fresh()->permissions->pluck('name'),
            ],
            'message' => 'Role updated successfully.',
        ]);
    }

    /**
     * Delete a role.
     */
    public function destroy(Request $request, int $id): JsonResponse
    {
        $user = $request->user();
        $role = Role::findOrFail($id);

        // System roles cannot be deleted
        if ($role->is_system_role) {
            return response()->json([
                'success' => false,
                'message' => 'System roles cannot be deleted.',
            ], 403);
        }

        // Authorization: Tenant users can only delete their own tenant's roles
        if (!$user->bypassesRbac()) {
            if ($role->tenant_id !== $user->tenant_id) {
                return response()->json([
                    'success' => false,
                    'message' => 'Unauthorized. You can only delete your own tenant\'s roles.',
                ], 403);
            }
        }

        // Remove all users from this role before deleting
        $usersCount = $role->users()->count();
        if ($usersCount > 0) {
            foreach ($role->users as $user) {
                $user->removeRole($role);
            }
        }

        $role->delete();

        // Clear permission cache
        app()[\Spatie\Permission\PermissionRegistrar::class]->forgetCachedPermissions();

        return response()->json([
            'success' => true,
            'message' => 'Role deleted successfully.',
        ]);
    }

    /**
     * Get assignable permissions for the current user.
     * Returns permissions grouped by category with id/name objects.
     */
    public function assignablePermissions(Request $request): JsonResponse
    {
        $user = $request->user();
        
        $groupedPermissions = PermissionCatalogService::assignableGroupedPermissions($user);
        $allAssignable = PermissionCatalogService::assignablePermissions($user);

        // Fetch permission models keyed by name for id lookup
        $permissionModels = Permission::whereIn('name', $allAssignable)
            ->get()
            ->keyBy('name');

        // Convert grouped permission name strings to objects with id and name
        $groupedWithIds = [];
        foreach ($groupedPermissions as $category => $permissions) {
            $groupedWithIds[$category] = array_map(function ($name) use ($permissionModels) {
                return [
                    'id' => $permissionModels->has($name) ? $permissionModels[$name]->id : null,
                    'name' => $name,
                ];
            }, $permissions);
        }

        // Build all/labeled arrays with id, name, and label
        $withLabels = [];
        foreach ($allAssignable as $permission) {
            $withLabels[] = [
                'id' => $permissionModels->has($permission) ? $permissionModels[$permission]->id : null,
                'name' => $permission,
                'label' => PermissionCatalogService::getPermissionLabel($permission),
            ];
        }

        return response()->json([
            'success' => true,
            'data' => [
                'grouped' => $groupedWithIds,
                'all' => $withLabels,
                'labeled' => $withLabels,
            ],
        ]);
    }

    /**
     * List all permissions (grouped by category).
     * For backwards compatibility.
     */
    public function permissions(Request $request): JsonResponse
    {
        $user = $request->user();
        
        $groupedPermissions = PermissionCatalogService::assignableGroupedPermissions($user);
        $allAssignable = PermissionCatalogService::assignablePermissions($user);

        // Fetch permission models keyed by name for id lookup
        $permissionModels = Permission::whereIn('name', $allAssignable)
            ->get()
            ->keyBy('name');

        // Convert grouped permission name strings to objects with id and name
        $groupedWithIds = [];
        foreach ($groupedPermissions as $category => $permissions) {
            $groupedWithIds[$category] = array_map(function ($name) use ($permissionModels) {
                return [
                    'id' => $permissionModels->has($name) ? $permissionModels[$name]->id : null,
                    'name' => $name,
                ];
            }, $permissions);
        }

        // Build all array with id and name
        $allWithIds = [];
        foreach ($allAssignable as $permission) {
            $allWithIds[] = [
                'id' => $permissionModels->has($permission) ? $permissionModels[$permission]->id : null,
                'name' => $permission,
            ];
        }

        return response()->json([
            'success' => true,
            'data' => [
                'grouped' => $groupedWithIds,
                'all' => $allWithIds,
            ],
        ]);
    }

    /**
     * Get dashboard widget visibility for current user.
     * Dashboard visibility is DERIVED from resource permissions.
     */
    public function dashboardWidgets(Request $request): JsonResponse
    {
        $user = $request->user();
        $widgets = PermissionCatalogService::dashboardWidgets($user);

        return response()->json([
            'success' => true,
            'data' => $widgets,
        ]);
    }

    /**
     * Assign a role to a user.
     */
    public function assignToUser(Request $request): JsonResponse
    {
        $currentUser = $request->user();

        $validator = Validator::make($request->all(), [
            'user_id' => 'required|exists:users,id',
            'role_id' => 'required|exists:roles,id',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'message' => 'Validation failed',
                'errors' => $validator->errors(),
            ], 422);
        }

        $targetUser = User::findOrFail($request->user_id);
        $role = Role::findOrFail($request->role_id);

        // Authorization checks
        if (!$currentUser->bypassesRbac()) {
            // Tenant users can only assign roles within their tenant
            if ($targetUser->tenant_id !== $currentUser->tenant_id) {
                return response()->json([
                    'success' => false,
                    'message' => 'Unauthorized. You can only assign roles to users in your tenant.',
                ], 403);
            }

            // Tenant users can only assign custom tenant roles (not system roles)
            if ($role->is_system_role) {
                return response()->json([
                    'success' => false,
                    'message' => 'Unauthorized. You cannot assign system roles.',
                ], 403);
            }

            // Tenant users can only assign their own tenant's roles
            if ($role->tenant_id !== $currentUser->tenant_id) {
                return response()->json([
                    'success' => false,
                    'message' => 'Unauthorized. You can only assign your own tenant\'s roles.',
                ], 403);
            }
        }

        $targetUser->assignRole($role);

        // Clear permission cache
        app()[\Spatie\Permission\PermissionRegistrar::class]->forgetCachedPermissions();

        return response()->json([
            'success' => true,
            'message' => "Role '{$role->name}' assigned to user successfully.",
            'data' => [
                'user_id' => $targetUser->id,
                'user_name' => $targetUser->name,
                'roles' => $targetUser->roles->pluck('name'),
            ],
        ]);
    }

    /**
     * Remove a role from a user.
     */
    public function removeFromUser(Request $request): JsonResponse
    {
        $currentUser = $request->user();

        $validator = Validator::make($request->all(), [
            'user_id' => 'required|exists:users,id',
            'role_id' => 'required|exists:roles,id',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'message' => 'Validation failed',
                'errors' => $validator->errors(),
            ], 422);
        }

        $targetUser = User::findOrFail($request->user_id);
        $role = Role::findOrFail($request->role_id);

        // Authorization checks (same as assign)
        if (!$currentUser->bypassesRbac()) {
            if ($targetUser->tenant_id !== $currentUser->tenant_id) {
                return response()->json([
                    'success' => false,
                    'message' => 'Unauthorized. You can only modify roles for users in your tenant.',
                ], 403);
            }

            if ($role->is_system_role) {
                return response()->json([
                    'success' => false,
                    'message' => 'Unauthorized. You cannot remove system roles.',
                ], 403);
            }

            if ($role->tenant_id !== $currentUser->tenant_id) {
                return response()->json([
                    'success' => false,
                    'message' => 'Unauthorized. You can only modify your own tenant\'s roles.',
                ], 403);
            }
        }

        $targetUser->removeRole($role);

        // Clear permission cache
        app()[\Spatie\Permission\PermissionRegistrar::class]->forgetCachedPermissions();

        return response()->json([
            'success' => true,
            'message' => "Role '{$role->name}' removed from user successfully.",
            'data' => [
                'user_id' => $targetUser->id,
                'user_name' => $targetUser->name,
                'roles' => $targetUser->roles->pluck('name'),
            ],
        ]);
    }

    /**
     * Get users with their roles.
     */
    public function users(Request $request): JsonResponse
    {
        $currentUser = $request->user();
        $query = User::with('roles');

        // Tenant users can only see their own tenant's users
        if (!$currentUser->bypassesRbac() && $currentUser->tenant_id) {
            $query->where('tenant_id', $currentUser->tenant_id);
        }

        // Filter by role
        if ($request->has('role')) {
            $query->role($request->role);
        }

        // Search by name or email
        if ($request->has('search')) {
            $search = $request->search;
            $query->where(function ($q) use ($search) {
                $q->where('name', 'like', "%{$search}%")
                  ->orWhere('email', 'like', "%{$search}%");
            });
        }

        $users = $query->orderBy('name')
            ->paginate($request->get('per_page', 20));

        $transformedUsers = collect($users->items())->map(function ($user) {
            return [
                'id' => $user->id,
                'name' => $user->name,
                'email' => $user->email,
                'tenant_id' => $user->tenant_id,
                'roles' => $user->roles->pluck('name')->values()->toArray(),
            ];
        });

        return response()->json([
            'success' => true,
            'data' => $transformedUsers,
            'meta' => [
                'current_page' => $users->currentPage(),
                'last_page' => $users->lastPage(),
                'per_page' => $users->perPage(),
                'total' => $users->total(),
            ],
        ]);
    }
}
