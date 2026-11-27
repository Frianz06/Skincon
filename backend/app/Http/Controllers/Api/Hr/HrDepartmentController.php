<?php

namespace App\Http\Controllers\Api\Hr;

use App\Http\Controllers\Controller;
use App\Models\HrDepartment;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class HrDepartmentController extends Controller
{
    /**
     * List departments.
     */
    public function index(Request $request): JsonResponse
    {
        $user = $request->user();

        if (! $user->bypassesRbac() && ! $user->can('view_hr_departments')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $query = HrDepartment::with(['clinic:id,name', 'headEmployee.user:id,name'])
            ->withCount(['positions', 'employees']);

        // Super admin without tenant sees all; with tenant scope sees filtered
        // For super admin, also include internal (tenant_id=null) departments
        if ($user->bypassesRbac() && ! app()->bound('current_tenant') || (app()->bound('current_tenant') && app('current_tenant') === null)) {
            // Super admin without X-Tenant-ID: show all departments
            $query->withoutGlobalScope('tenant');

            // Optionally filter to internal-only
            if ($request->filled('internal') && filter_var($request->internal, FILTER_VALIDATE_BOOLEAN)) {
                $query->whereNull('tenant_id');
            }
        }

        // Apply filters
        if ($request->filled('clinic_id')) {
            $query->forClinic($request->clinic_id);
        }

        if ($request->filled('is_active')) {
            $query->where('is_active', filter_var($request->is_active, FILTER_VALIDATE_BOOLEAN));
        }

        if ($request->filled('search')) {
            $search = $request->search;
            $query->where(function ($q) use ($search) {
                $q->where('name', 'like', "%{$search}%")
                  ->orWhere('code', 'like', "%{$search}%");
            });
        }

        $departments = $query->orderBy('name')
            ->paginate($request->get('per_page', 15));

        return response()->json([
            'success' => true,
            'data' => $departments->items(),
            'meta' => [
                'current_page' => $departments->currentPage(),
                'last_page' => $departments->lastPage(),
                'per_page' => $departments->perPage(),
                'total' => $departments->total(),
            ],
        ]);
    }

    /**
     * Create a department.
     */
    public function store(Request $request): JsonResponse
    {
        $user = $request->user();

        if (! $user->bypassesRbac() && ! $user->can('manage_hr_departments')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'code' => 'required|string|max:50',
            'description' => 'nullable|string',
            'clinic_id' => 'nullable|exists:clinics,id',
            'head_employee_id' => 'nullable|exists:hr_employees,id',
            'is_active' => 'boolean',
        ]);

        // Determine tenant_id: platform_admin can create internal (null) departments
        $tenantId = $user->tenant_id;
        if ($user->bypassesRbac() && ! $user->tenant_id) {
            $tenantId = null; // internal department
        }

        // Check unique code within the same tenant scope
        $exists = HrDepartment::withoutGlobalScopes()
            ->when(is_null($tenantId), fn($q) => $q->whereNull('tenant_id'), fn($q) => $q->where('tenant_id', $tenantId))
            ->where('code', $validated['code'])
            ->exists();

        if ($exists) {
            return response()->json([
                'success' => false,
                'message' => 'Department code already exists.',
            ], 422);
        }

        $department = HrDepartment::create(array_merge($validated, [
            'tenant_id' => $tenantId,
        ]));
        $department->load(['clinic:id,name', 'headEmployee.user:id,name']);

        return response()->json([
            'success' => true,
            'data' => $department,
            'message' => 'Department created successfully.',
        ], 201);
    }

    /**
     * Show a department.
     */
    public function show(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        if (! $user->bypassesRbac() && ! $user->can('view_hr_departments')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $query = HrDepartment::with([
            'clinic:id,name',
            'headEmployee.user:id,name',
            'positions' => fn($q) => $q->active(),
            'employees' => fn($q) => $q->active()->with('user:id,name'),
        ]);

        if ($user->bypassesRbac()) {
            $query->withoutGlobalScope('tenant');
        }

        $department = $query->findOrFail($id);

        return response()->json([
            'success' => true,
            'data' => $department,
        ]);
    }

    /**
     * Update a department.
     */
    public function update(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        if (! $user->bypassesRbac() && ! $user->can('manage_hr_departments')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $query = HrDepartment::query();
        if ($user->bypassesRbac()) {
            $query->withoutGlobalScope('tenant');
        }
        $department = $query->findOrFail($id);

        $validated = $request->validate([
            'name' => 'sometimes|required|string|max:255',
            'code' => 'sometimes|required|string|max:50',
            'description' => 'nullable|string',
            'clinic_id' => 'nullable|exists:clinics,id',
            'head_employee_id' => 'nullable|exists:hr_employees,id',
            'is_active' => 'boolean',
        ]);

        // Check unique code within tenant (exclude self)
        if (isset($validated['code']) && $validated['code'] !== $department->code) {
            $deptTenantId = $department->tenant_id;
            $exists = HrDepartment::withoutGlobalScopes()
                ->when(is_null($deptTenantId), fn($q) => $q->whereNull('tenant_id'), fn($q) => $q->where('tenant_id', $deptTenantId))
                ->where('code', $validated['code'])
                ->where('id', '!=', $id)
                ->exists();

            if ($exists) {
                return response()->json([
                    'success' => false,
                    'message' => 'Department code already exists.',
                ], 422);
            }
        }

        $department->update($validated);
        $department->load(['clinic:id,name', 'headEmployee.user:id,name']);

        return response()->json([
            'success' => true,
            'data' => $department,
            'message' => 'Department updated successfully.',
        ]);
    }

    /**
     * Delete a department (soft delete).
     */
    public function destroy(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        if (! $user->bypassesRbac() && ! $user->can('manage_hr_departments')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $query = HrDepartment::query();
        if ($user->bypassesRbac()) {
            $query->withoutGlobalScope('tenant');
        }
        $department = $query->findOrFail($id);

        // Check if department has active employees
        $activeEmployees = $department->employees()->active()->count();
        if ($activeEmployees > 0) {
            return response()->json([
                'success' => false,
                'message' => "Cannot delete department with {$activeEmployees} active employee(s). Reassign them first.",
            ], 422);
        }

        $department->delete();

        return response()->json([
            'success' => true,
            'message' => 'Department deleted successfully.',
        ]);
    }
}
