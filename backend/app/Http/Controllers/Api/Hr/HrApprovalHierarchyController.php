<?php

namespace App\Http\Controllers\Api\Hr;

use App\Http\Controllers\Controller;
use App\Models\HrApprovalHierarchy;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class HrApprovalHierarchyController extends Controller
{
    /**
     * List approval hierarchies for the tenant.
     */
    public function index(Request $request): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('manage_hr_payroll')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized'], 403);
        }

        $tenantId = $user->tenant_id;

        $query = HrApprovalHierarchy::where('tenant_id', $tenantId)
            ->with('approver:id,name,email')
            ->ordered();

        if ($request->has('approval_type')) {
            $query->forType($request->approval_type);
        }

        $hierarchies = $query->get();

        return response()->json([
            'success' => true,
            'data' => $hierarchies,
        ]);
    }

    /**
     * Create a new approval hierarchy entry.
     */
    public function store(Request $request): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('manage_hr_payroll')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized'], 403);
        }

        $validated = $request->validate([
            'approval_type' => 'required|string|in:leave,payroll,overtime,purchase_order',
            'level' => 'required|integer|min:1|max:10',
            'approver_id' => 'required|exists:users,id',
            'is_active' => 'boolean',
        ]);

        $validated['tenant_id'] = $user->tenant_id;

        // Check for duplicate level+type
        $exists = HrApprovalHierarchy::where('tenant_id', $user->tenant_id)
            ->where('approval_type', $validated['approval_type'])
            ->where('level', $validated['level'])
            ->exists();

        if ($exists) {
            return response()->json([
                'success' => false,
                'message' => 'An approver already exists at this level for this type.',
            ], 422);
        }

        $hierarchy = HrApprovalHierarchy::create($validated);
        $hierarchy->load('approver:id,name,email');

        return response()->json([
            'success' => true,
            'data' => $hierarchy,
            'message' => 'Approval hierarchy entry created.',
        ], 201);
    }

    /**
     * Show a single approval hierarchy entry.
     */
    public function show(Request $request, int $id): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('manage_hr_payroll')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized'], 403);
        }

        $hierarchy = HrApprovalHierarchy::where('tenant_id', $request->user()->tenant_id)
            ->with('approver:id,name,email')
            ->findOrFail($id);

        return response()->json([
            'success' => true,
            'data' => $hierarchy,
        ]);
    }

    /**
     * Update an approval hierarchy entry.
     */
    public function update(Request $request, int $id): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('manage_hr_payroll')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized'], 403);
        }

        $hierarchy = HrApprovalHierarchy::where('tenant_id', $request->user()->tenant_id)
            ->findOrFail($id);

        $validated = $request->validate([
            'approval_type' => 'sometimes|string|in:leave,payroll,overtime,purchase_order',
            'level' => 'sometimes|integer|min:1|max:10',
            'approver_id' => 'sometimes|exists:users,id',
            'is_active' => 'sometimes|boolean',
        ]);

        // Check for duplicate level+type if changing
        if (isset($validated['level']) || isset($validated['approval_type'])) {
            $type = $validated['approval_type'] ?? $hierarchy->approval_type;
            $level = $validated['level'] ?? $hierarchy->level;

            $exists = HrApprovalHierarchy::where('tenant_id', $request->user()->tenant_id)
                ->where('approval_type', $type)
                ->where('level', $level)
                ->where('id', '!=', $id)
                ->exists();

            if ($exists) {
                return response()->json([
                    'success' => false,
                    'message' => 'An approver already exists at this level for this type.',
                ], 422);
            }
        }

        $hierarchy->update($validated);
        $hierarchy->load('approver:id,name,email');

        return response()->json([
            'success' => true,
            'data' => $hierarchy,
            'message' => 'Approval hierarchy entry updated.',
        ]);
    }

    /**
     * Delete an approval hierarchy entry.
     */
    public function destroy(Request $request, int $id): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('manage_hr_payroll')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized'], 403);
        }

        $hierarchy = HrApprovalHierarchy::where('tenant_id', $request->user()->tenant_id)
            ->findOrFail($id);

        $hierarchy->delete();

        return response()->json([
            'success' => true,
            'message' => 'Approval hierarchy entry deleted.',
        ]);
    }
}
