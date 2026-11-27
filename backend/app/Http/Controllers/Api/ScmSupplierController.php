<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\ScmSupplier;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class ScmSupplierController extends Controller
{
    public function index(Request $request): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('view_scm_suppliers')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $query = ScmSupplier::where('tenant_id', $user->tenant_id);

        if ($request->filled('search')) {
            $query->search($request->search);
        }
        if ($request->filled('is_active')) {
            $query->where('is_active', $request->boolean('is_active'));
        }

        $suppliers = $query->orderBy('name')
            ->paginate($request->get('per_page', 15));

        return response()->json([
            'success' => true,
            'data' => $suppliers->items(),
            'meta' => [
                'current_page' => $suppliers->currentPage(),
                'last_page' => $suppliers->lastPage(),
                'per_page' => $suppliers->perPage(),
                'total' => $suppliers->total(),
            ],
        ]);
    }

    public function store(Request $request): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('manage_scm_suppliers')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'code' => 'nullable|string|max:50',
            'contact_person' => 'nullable|string|max:255',
            'email' => 'nullable|email|max:255',
            'phone' => 'nullable|string|max:50',
            'address' => 'nullable|string',
            'city' => 'nullable|string|max:100',
            'province' => 'nullable|string|max:100',
            'payment_terms' => 'nullable|string|max:100',
            'is_vat_registered' => 'sometimes|boolean',
            'lead_time_days' => 'nullable|integer|min:0',
            'notes' => 'nullable|string',
        ]);

        $validated['tenant_id'] = $user->tenant_id;
        $supplier = ScmSupplier::create($validated);

        return response()->json([
            'success' => true,
            'data' => $supplier,
            'message' => 'Supplier created.',
        ], 201);
    }

    public function show(Request $request, int $id): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('view_scm_suppliers')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $supplier = ScmSupplier::where('tenant_id', $user->tenant_id)
            ->withCount('purchaseOrders')
            ->findOrFail($id);

        return response()->json(['success' => true, 'data' => $supplier]);
    }

    public function update(Request $request, int $id): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('manage_scm_suppliers')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $supplier = ScmSupplier::where('tenant_id', $user->tenant_id)->findOrFail($id);

        $validated = $request->validate([
            'name' => 'sometimes|string|max:255',
            'contact_person' => 'nullable|string|max:255',
            'email' => 'nullable|email|max:255',
            'phone' => 'nullable|string|max:50',
            'address' => 'nullable|string',
            'city' => 'nullable|string|max:100',
            'province' => 'nullable|string|max:100',
            'payment_terms' => 'nullable|string|max:100',
            'is_vat_registered' => 'sometimes|boolean',
            'lead_time_days' => 'nullable|integer|min:0',
            'rating' => 'nullable|numeric|min:0|max:5',
            'is_active' => 'nullable|boolean',
            'notes' => 'nullable|string',
        ]);

        $supplier->update($validated);

        return response()->json(['success' => true, 'data' => $supplier, 'message' => 'Supplier updated.']);
    }

    public function destroy(Request $request, int $id): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('manage_scm_suppliers')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $supplier = ScmSupplier::where('tenant_id', $user->tenant_id)->findOrFail($id);

        $openPOs = $supplier->purchaseOrders()
            ->whereNotIn('status', ['received', 'cancelled'])
            ->exists();

        if ($openPOs) {
            return response()->json(['success' => false, 'message' => 'Cannot delete supplier with open purchase orders.'], 422);
        }

        $supplier->delete();

        return response()->json(['success' => true, 'message' => 'Supplier deleted.']);
    }
}
