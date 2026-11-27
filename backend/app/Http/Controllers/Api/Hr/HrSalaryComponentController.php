<?php

namespace App\Http\Controllers\Api\Hr;

use App\Http\Controllers\Controller;
use App\Models\HrSalaryComponent;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class HrSalaryComponentController extends Controller
{
    /**
     * List salary components.
     */
    public function index(Request $request): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('view_hr_salary_components')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized'], 403);
        }

        $query = HrSalaryComponent::query();

        if ($request->filled('type')) {
            $query->where('type', $request->type);
        }

        if ($request->filled('category')) {
            $query->where('category', $request->category);
        }

        if ($request->filled('is_active')) {
            $query->where('is_active', filter_var($request->is_active, FILTER_VALIDATE_BOOLEAN));
        }

        $components = $query->ordered()->get();

        return response()->json([
            'success' => true,
            'data' => $components,
        ]);
    }

    /**
     * Create a salary component.
     */
    public function store(Request $request): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('manage_hr_salary_components')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized'], 403);
        }

        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'code' => 'required|string|max:30',
            'type' => 'required|in:earning,deduction',
            'category' => 'required|in:basic,allowance,overtime,bonus,government,tax,loan,attendance,other',
            'is_taxable' => 'boolean',
            'is_mandatory' => 'boolean',
            'apply_frequency' => 'sometimes|in:every_run,first_cutoff,second_cutoff,monthly,yearly',
            'computation_type' => 'required|in:fixed,percentage,formula',
            'default_amount' => 'nullable|numeric|min:0',
            'percentage_base' => 'nullable|string|max:255',
            'percentage_value' => 'nullable|numeric|min:0|max:1',
            'formula' => 'nullable|string',
            'sort_order' => 'nullable|integer|min:0',
            'is_active' => 'boolean',
        ]);

        $exists = HrSalaryComponent::where('code', $validated['code'])
            ->where('tenant_id', $user->tenant_id)
            ->exists();
        if ($exists) {
            return response()->json([
                'success' => false,
                'message' => 'Component code already exists.',
            ], 422);
        }

        $component = HrSalaryComponent::create($validated);

        return response()->json([
            'success' => true,
            'data' => $component,
            'message' => 'Salary component created successfully.',
        ], 201);
    }

    /**
     * Show a salary component.
     */
    public function show(Request $request, int $id): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('view_hr_salary_components')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized'], 403);
        }

        $component = HrSalaryComponent::findOrFail($id);

        return response()->json([
            'success' => true,
            'data' => $component,
        ]);
    }

    /**
     * Update a salary component.
     */
    public function update(Request $request, int $id): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('manage_hr_salary_components')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized'], 403);
        }

        $component = HrSalaryComponent::findOrFail($id);

        $validated = $request->validate([
            'name' => 'sometimes|required|string|max:255',
            'code' => 'sometimes|required|string|max:30',
            'type' => 'sometimes|in:earning,deduction',
            'category' => 'sometimes|in:basic,allowance,overtime,bonus,government,tax,loan,attendance,other',
            'is_taxable' => 'boolean',
            'is_mandatory' => 'boolean',
            'apply_frequency' => 'sometimes|in:every_run,first_cutoff,second_cutoff,monthly,yearly',
            'computation_type' => 'sometimes|in:fixed,percentage,formula',
            'default_amount' => 'nullable|numeric|min:0',
            'percentage_base' => 'nullable|string|max:255',
            'percentage_value' => 'nullable|numeric|min:0|max:1',
            'formula' => 'nullable|string',
            'sort_order' => 'nullable|integer|min:0',
            'is_active' => 'boolean',
        ]);

        if (isset($validated['code']) && $validated['code'] !== $component->code) {
            $exists = HrSalaryComponent::where('code', $validated['code'])
                ->where('tenant_id', $user->tenant_id)
                ->where('id', '!=', $id)
                ->exists();
            if ($exists) {
                return response()->json([
                    'success' => false,
                    'message' => 'Component code already exists.',
                ], 422);
            }
        }

        $component->update($validated);

        return response()->json([
            'success' => true,
            'data' => $component,
            'message' => 'Salary component updated successfully.',
        ]);
    }

    /**
     * Delete a salary component.
     */
    public function destroy(Request $request, int $id): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('manage_hr_salary_components')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized'], 403);
        }

        $component = HrSalaryComponent::findOrFail($id);
        $component->delete();

        return response()->json([
            'success' => true,
            'message' => 'Salary component deleted successfully.',
        ]);
    }
}
