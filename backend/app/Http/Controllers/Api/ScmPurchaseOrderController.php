<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\ScmPurchaseOrder;
use App\Models\ScmPurchaseOrderItem;
use App\Services\StockManagementService;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class ScmPurchaseOrderController extends Controller
{
    public function __construct(
        private readonly StockManagementService $stockService
    ) {}

    public function index(Request $request): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('view_scm_purchase_orders')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $query = ScmPurchaseOrder::with(['supplier', 'creator'])
            ->where('tenant_id', $user->tenant_id);

        if ($request->filled('status')) {
            $query->byStatus($request->status);
        }
        if ($request->filled('supplier_id')) {
            $query->forSupplier($request->supplier_id);
        }
        if ($request->filled('date_from')) {
            $query->where('order_date', '>=', $request->date_from);
        }
        if ($request->filled('date_to')) {
            $query->where('order_date', '<=', $request->date_to);
        }

        $pos = $query->orderByDesc('created_at')
            ->paginate($request->get('per_page', 15));

        return response()->json([
            'success' => true,
            'data' => $pos->items(),
            'meta' => [
                'current_page' => $pos->currentPage(),
                'last_page' => $pos->lastPage(),
                'per_page' => $pos->perPage(),
                'total' => $pos->total(),
            ],
        ]);
    }

    public function store(Request $request): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('manage_scm_purchase_orders')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $validated = $request->validate([
            'supplier_id' => 'required|exists:scm_suppliers,id',
            'clinic_id' => 'nullable|exists:clinics,id',
            'order_date' => 'required|date',
            'expected_delivery_date' => 'nullable|date',
            'tax_type' => 'nullable|in:none,vat_12',
            'shipping_cost' => 'nullable|numeric|min:0',
            'notes' => 'nullable|string',
            'items' => 'required|array|min:1',
            'items.*.product_id' => 'required|exists:products,id',
            'items.*.quantity_ordered' => 'required|integer|min:1',
            'items.*.unit_cost' => 'required|numeric|min:0',
        ]);

        try {
            $po = ScmPurchaseOrder::create([
                'tenant_id' => $user->tenant_id,
                'supplier_id' => $validated['supplier_id'],
                'clinic_id' => $validated['clinic_id'] ?? null,
                'order_date' => $validated['order_date'],
                'expected_delivery_date' => ($validated['expected_delivery_date'] ?? null) ?: null,
                'tax_type' => $validated['tax_type'] ?? ScmPurchaseOrder::TAX_NONE,
                'shipping_cost' => $validated['shipping_cost'] ?? 0,
                'notes' => ($validated['notes'] ?? null) ?: null,
                'created_by' => $user->id,
                'status' => 'draft',
            ]);

            foreach ($validated['items'] as $item) {
                $po->items()->create([
                    'product_id' => $item['product_id'],
                    'quantity_ordered' => $item['quantity_ordered'],
                    'unit_cost' => $item['unit_cost'],
                    'total_cost' => $item['quantity_ordered'] * $item['unit_cost'],
                ]);
            }

            $po->recalculateTotals();
        } catch (\Exception $e) {
            \Illuminate\Support\Facades\Log::error('PO creation failed', [
                'user_id' => $user->id,
                'error' => $e->getMessage(),
                'trace' => $e->getTraceAsString(),
            ]);
            return response()->json(['success' => false, 'message' => 'Failed to create purchase order: ' . $e->getMessage()], 500);
        }

        return response()->json([
            'success' => true,
            'data' => $po->load(['supplier', 'items.product', 'creator']),
            'message' => 'Purchase order created.',
        ], 201);
    }

    public function show(Request $request, int $id): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('view_scm_purchase_orders')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $po = ScmPurchaseOrder::with(['supplier', 'items.product', 'creator', 'approver', 'clinic'])
            ->where('tenant_id', $user->tenant_id)
            ->findOrFail($id);

        // Surface the approval chain so the UI can show who still has to sign off
        $chain = $po->approvalChain();
        $po->setAttribute('approval_chain', $chain->map(fn ($step) => [
            'level' => $step->level,
            'approver_id' => $step->approver_id,
            'approver_name' => $step->approver?->name,
            'is_completed' => $step->level <= $po->current_approval_level,
            'is_current' => $po->status === ScmPurchaseOrder::STATUS_SUBMITTED
                && $step->level === $po->current_approval_level + 1,
        ])->values());
        $po->setAttribute('can_current_user_approve', $po->canBeApprovedBy($user));

        return response()->json(['success' => true, 'data' => $po]);
    }

    public function update(Request $request, int $id): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('manage_scm_purchase_orders')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $po = ScmPurchaseOrder::where('tenant_id', $user->tenant_id)->findOrFail($id);

        if (!$po->canBeEdited()) {
            return response()->json(['success' => false, 'message' => 'Only draft POs can be edited.'], 422);
        }

        $validated = $request->validate([
            'supplier_id' => 'sometimes|exists:scm_suppliers,id',
            'clinic_id' => 'nullable|exists:clinics,id',
            'order_date' => 'sometimes|date',
            'expected_delivery_date' => 'nullable|date',
            'tax_type' => 'sometimes|in:none,vat_12',
            'shipping_cost' => 'nullable|numeric|min:0',
            'notes' => 'nullable|string',
            'items' => 'sometimes|array|min:1',
            'items.*.product_id' => 'required_with:items|exists:products,id',
            'items.*.quantity_ordered' => 'required_with:items|integer|min:1',
            'items.*.unit_cost' => 'required_with:items|numeric|min:0',
        ]);

        $items = $validated['items'] ?? null;
        unset($validated['items']);

        $po->update($validated);

        if ($items !== null) {
            $po->items()->delete();
            foreach ($items as $item) {
                $po->items()->create([
                    'product_id' => $item['product_id'],
                    'quantity_ordered' => $item['quantity_ordered'],
                    'unit_cost' => $item['unit_cost'],
                    'total_cost' => $item['quantity_ordered'] * $item['unit_cost'],
                ]);
            }
        }

        // Always recalculate: changing only tax_type or shipping_cost must
        // still move the total.
        $po->recalculateTotals();

        return response()->json([
            'success' => true,
            'data' => $po->load(['supplier', 'items.product', 'creator']),
            'message' => 'Purchase order updated.',
        ]);
    }

    public function submit(Request $request, int $id): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('manage_scm_purchase_orders')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $po = ScmPurchaseOrder::where('tenant_id', $user->tenant_id)->findOrFail($id);

        if ($po->items()->count() === 0) {
            return response()->json(['success' => false, 'message' => 'PO must have at least one item.'], 422);
        }

        try {
            $po->submit();
        } catch (\RuntimeException $e) {
            return response()->json(['success' => false, 'message' => $e->getMessage()], 422);
        }

        // When an approval chain is configured (e.g. finance sign-off), the PO must
        // travel through it — nobody skips straight to approved.
        $hasApprovalChain = $po->approvalChain()->isNotEmpty();

        // Auto-approve if user is an owner (owners don't need separate approval)
        if (!$hasApprovalChain && ($user->hasRole('owner') || $user->bypassesRbac())) {
            try {
                $po->approve($user);
                return response()->json([
                    'success' => true,
                    'data' => $po->fresh(),
                    'message' => 'Purchase order submitted and automatically approved.',
                ]);
            } catch (\RuntimeException $e) {
                // If auto-approve fails, still return success for the submit
            }
        }

        return response()->json(['success' => true, 'data' => $po->fresh(), 'message' => 'Purchase order submitted for approval.']);
    }

    public function approve(Request $request, int $id): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('approve_scm_purchase_orders')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $po = ScmPurchaseOrder::where('tenant_id', $user->tenant_id)->findOrFail($id);

        try {
            $po->approve($user);
        } catch (\RuntimeException $e) {
            return response()->json(['success' => false, 'message' => $e->getMessage()], 422);
        }

        $po->refresh();
        $isFullyApproved = $po->status === ScmPurchaseOrder::STATUS_APPROVED;

        return response()->json([
            'success' => true,
            'data' => $po,
            'message' => $isFullyApproved
                ? 'Purchase order approved.'
                : 'Approval recorded. The purchase order now awaits the next approver.',
        ]);
    }

    public function reject(Request $request, int $id): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('approve_scm_purchase_orders')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $validated = $request->validate([
            'rejection_reason' => 'required|string|max:1000',
        ]);

        $po = ScmPurchaseOrder::where('tenant_id', $user->tenant_id)->findOrFail($id);

        try {
            $po->reject($user, $validated['rejection_reason']);
        } catch (\RuntimeException $e) {
            return response()->json(['success' => false, 'message' => $e->getMessage()], 422);
        }

        return response()->json(['success' => true, 'data' => $po->fresh(), 'message' => 'Purchase order rejected.']);
    }

    public function receive(Request $request, int $id): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('receive_scm_stock')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $po = ScmPurchaseOrder::where('tenant_id', $user->tenant_id)->findOrFail($id);

        if (!$po->canReceiveStock()) {
            return response()->json(['success' => false, 'message' => 'This PO cannot receive stock.'], 422);
        }

        $validated = $request->validate([
            'items' => 'required|array|min:1',
            'items.*.item_id' => 'required|exists:scm_purchase_order_items,id',
            'items.*.quantity_received' => 'required|integer|min:0',
            'items.*.discrepancy_reason' => 'nullable|string|max:500',
        ]);

        $this->stockService->receiveFromPurchaseOrder($po, $validated['items'], $user);

        return response()->json([
            'success' => true,
            'data' => $po->fresh()->load(['items.product']),
            'message' => 'Stock received.',
        ]);
    }

    public function destroy(Request $request, int $id): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('manage_scm_purchase_orders')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $po = ScmPurchaseOrder::where('tenant_id', $user->tenant_id)->findOrFail($id);

        if (!$po->canBeEdited()) {
            return response()->json(['success' => false, 'message' => 'Only draft POs can be deleted.'], 422);
        }

        $po->delete();

        return response()->json(['success' => true, 'message' => 'Purchase order deleted.']);
    }
}
