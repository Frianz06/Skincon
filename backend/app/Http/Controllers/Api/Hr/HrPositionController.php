<?php

namespace App\Http\Controllers\Api\Hr;

use App\Http\Controllers\Controller;
use App\Models\HrPosition;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class HrPositionController extends Controller
{
    /**
     * List positions.
     */
    public function index(Request $request): JsonResponse
    {
        $user = $request->user();

        if (! $user->bypassesRbac() && ! $user->can('view_hr_positions')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $query = HrPosition::with(['department:id,name'])
            ->withCount('employees');

        // Super admin without tenant scope: show all positions
        if ($user->bypassesRbac() && (! app()->bound('current_tenant') || app('current_tenant') === null)) {
            $query->withoutGlobalScope('tenant');

            if ($request->filled('internal') && filter_var($request->internal, FILTER_VALIDATE_BOOLEAN)) {
                $query->whereNull('tenant_id');
            }
        }

        // Apply filters
        if ($request->filled('department_id')) {
            $query->forDepartment($request->department_id);
        }

        if ($request->filled('is_active')) {
            $query->where('is_active', filter_var($request->is_active, FILTER_VALIDATE_BOOLEAN));
        }

        if ($request->filled('search')) {
            $search = $request->search;
            $query->where(function ($q) use ($search) {
                $q->where('title', 'like', "%{$search}%")
                  ->orWhere('code', 'like', "%{$search}%");
            });
        }

        $positions = $query->orderBy('title')
            ->paginate($request->get('per_page', 15));

        return response()->json([
            'success' => true,
            'data' => $positions->items(),
            'meta' => [
                'current_page' => $positions->currentPage(),
                'last_page' => $positions->lastPage(),
                'per_page' => $positions->perPage(),
                'total' => $positions->total(),
            ],
        ]);
    }

    /**
     * Create a position.
     */
    public function store(Request $request): JsonResponse
    {
        $user = $request->user();

        if (! $user->bypassesRbac() && ! $user->can('manage_hr_positions')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $validated = $request->validate([
            'title' => 'required|string|max:255',
            'code' => 'required|string|max:50',
            'description' => 'nullable|string',
            'department_id' => 'nullable|exists:hr_departments,id',
            'salary_grade' => 'nullable|string|max:20',
            'is_active' => 'boolean',
        ]);

        // Determine tenant_id: platform_admin can create internal (null) positions
        $tenantId = $user->tenant_id;
        if ($user->bypassesRbac() && ! $user->tenant_id) {
            $tenantId = null;
        }

        // Check unique code within same tenant scope
        $exists = HrPosition::withoutGlobalScopes()
            ->when(is_null($tenantId), fn($q) => $q->whereNull('tenant_id'), fn($q) => $q->where('tenant_id', $tenantId))
            ->where('code', $validated['code'])
            ->exists();

        if ($exists) {
            return response()->json([
                'success' => false,
                'message' => 'Position code already exists.',
            ], 422);
        }

        $position = HrPosition::create(array_merge($validated, [
            'tenant_id' => $tenantId,
        ]));
        $position->load('department:id,name');

        return response()->json([
            'success' => true,
            'data' => $position,
            'message' => 'Position created successfully.',
        ], 201);
    }

    /**
     * Show a position.
     */
    public function show(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        if (! $user->bypassesRbac() && ! $user->can('view_hr_positions')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $query = HrPosition::with([
            'department:id,name',
            'employees' => fn($q) => $q->active()->with('user:id,name'),
        ]);

        if ($user->bypassesRbac()) {
            $query->withoutGlobalScope('tenant');
        }

        $position = $query->findOrFail($id);

        return response()->json([
            'success' => true,
            'data' => $position,
        ]);
    }

    /**
     * Update a position.
     */
    public function update(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        if (! $user->bypassesRbac() && ! $user->can('manage_hr_positions')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $query = HrPosition::query();
        if ($user->bypassesRbac()) {
            $query->withoutGlobalScope('tenant');
        }
        $position = $query->findOrFail($id);

        $validated = $request->validate([
            'title' => 'sometimes|required|string|max:255',
            'code' => 'sometimes|required|string|max:50',
            'description' => 'nullable|string',
            'department_id' => 'nullable|exists:hr_departments,id',
            'salary_grade' => 'nullable|string|max:20',
            'is_active' => 'boolean',
        ]);

        // Check unique code within tenant (exclude self)
        if (isset($validated['code']) && $validated['code'] !== $position->code) {
            $posTenantId = $position->tenant_id;
            $exists = HrPosition::withoutGlobalScopes()
                ->when(is_null($posTenantId), fn($q) => $q->whereNull('tenant_id'), fn($q) => $q->where('tenant_id', $posTenantId))
                ->where('code', $validated['code'])
                ->where('id', '!=', $id)
                ->exists();

            if ($exists) {
                return response()->json([
                    'success' => false,
                    'message' => 'Position code already exists.',
                ], 422);
            }
        }

        $position->update($validated);
        $position->load('department:id,name');

        return response()->json([
            'success' => true,
            'data' => $position,
            'message' => 'Position updated successfully.',
        ]);
    }

    /**
     * Delete a position (soft delete).
     */
    public function destroy(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        if (! $user->bypassesRbac() && ! $user->can('manage_hr_positions')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $query = HrPosition::query();
        if ($user->bypassesRbac()) {
            $query->withoutGlobalScope('tenant');
        }
        $position = $query->findOrFail($id);

        // Check if position has active employees
        $activeEmployees = $position->employees()->active()->count();
        if ($activeEmployees > 0) {
            return response()->json([
                'success' => false,
                'message' => "Cannot delete position with {$activeEmployees} active employee(s). Reassign them first.",
            ], 422);
        }

        $position->delete();

        return response()->json([
            'success' => true,
            'message' => 'Position deleted successfully.',
        ]);
    }
}
