<?php

namespace App\Http\Controllers\Api\Hr;

use App\Http\Controllers\Controller;
use App\Models\HrLeaveType;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class HrLeaveTypeController extends Controller
{
    /**
     * List leave types.
     */
    public function index(Request $request): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('view_hr_leave_types')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized'], 403);
        }

        $query = HrLeaveType::query();

        if ($request->filled('is_active')) {
            $query->where('is_active', filter_var($request->is_active, FILTER_VALIDATE_BOOLEAN));
        }

        $leaveTypes = $query->orderBy('name')->get();

        return response()->json([
            'success' => true,
            'data' => $leaveTypes,
        ]);
    }

    /**
     * Create a leave type.
     */
    public function store(Request $request): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('manage_hr_leave_types')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized'], 403);
        }

        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'code' => 'required|string|max:20',
            'description' => 'nullable|string',
            'default_days_per_year' => 'required|numeric|min:0',
            'is_paid' => 'boolean',
            'is_carry_over' => 'boolean',
            'max_carry_over_days' => 'nullable|numeric|min:0',
            'requires_document' => 'boolean',
            'is_active' => 'boolean',
        ]);

        // Check unique code within tenant
        $exists = HrLeaveType::where('code', $validated['code'])->exists();
        if ($exists) {
            return response()->json([
                'success' => false,
                'message' => 'Leave type code already exists.',
            ], 422);
        }

        $leaveType = HrLeaveType::create($validated);

        return response()->json([
            'success' => true,
            'data' => $leaveType,
            'message' => 'Leave type created successfully.',
        ], 201);
    }

    /**
     * Show a leave type.
     */
    public function show(Request $request, int $id): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('view_hr_leave_types')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized'], 403);
        }

        $leaveType = HrLeaveType::findOrFail($id);

        return response()->json([
            'success' => true,
            'data' => $leaveType,
        ]);
    }

    /**
     * Update a leave type.
     */
    public function update(Request $request, int $id): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('manage_hr_leave_types')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized'], 403);
        }

        $leaveType = HrLeaveType::findOrFail($id);

        $validated = $request->validate([
            'name' => 'sometimes|required|string|max:255',
            'code' => 'sometimes|required|string|max:20',
            'description' => 'nullable|string',
            'default_days_per_year' => 'sometimes|numeric|min:0',
            'is_paid' => 'boolean',
            'is_carry_over' => 'boolean',
            'max_carry_over_days' => 'nullable|numeric|min:0',
            'requires_document' => 'boolean',
            'is_active' => 'boolean',
        ]);

        if (isset($validated['code']) && $validated['code'] !== $leaveType->code) {
            $exists = HrLeaveType::where('code', $validated['code'])->where('id', '!=', $id)->exists();
            if ($exists) {
                return response()->json([
                    'success' => false,
                    'message' => 'Leave type code already exists.',
                ], 422);
            }
        }

        $leaveType->update($validated);

        return response()->json([
            'success' => true,
            'data' => $leaveType,
            'message' => 'Leave type updated successfully.',
        ]);
    }

    /**
     * Delete a leave type.
     */
    public function destroy(Request $request, int $id): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('manage_hr_leave_types')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized'], 403);
        }

        $leaveType = HrLeaveType::findOrFail($id);

        // Check if leave type has any approved requests
        $activeRequests = $leaveType->leaveRequests()->where('status', 'approved')->count();
        if ($activeRequests > 0) {
            return response()->json([
                'success' => false,
                'message' => 'Cannot delete leave type with active approved requests.',
            ], 422);
        }

        $leaveType->delete();

        return response()->json([
            'success' => true,
            'message' => 'Leave type deleted successfully.',
        ]);
    }
}
