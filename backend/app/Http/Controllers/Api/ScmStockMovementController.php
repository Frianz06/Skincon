<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Product;
use App\Models\ScmStockMovement;
use App\Services\StockManagementService;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class ScmStockMovementController extends Controller
{
    public function __construct(
        private readonly StockManagementService $stockService
    ) {}

    public function index(Request $request): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('view_scm_stock_movements')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $query = ScmStockMovement::with(['product', 'performer'])
            ->where('tenant_id', $user->tenant_id);

        if ($request->filled('product_id')) {
            $query->forProduct($request->product_id);
        }
        if ($request->filled('movement_type')) {
            $query->byType($request->movement_type);
        }
        if ($request->filled('date_from')) {
            $query->where('created_at', '>=', $request->date_from);
        }
        if ($request->filled('date_to')) {
            $query->where('created_at', '<=', $request->date_to . ' 23:59:59');
        }

        $movements = $query->orderByDesc('created_at')
            ->paginate($request->get('per_page', 15));

        return response()->json([
            'success' => true,
            'data' => $movements->items(),
            'meta' => [
                'current_page' => $movements->currentPage(),
                'last_page' => $movements->lastPage(),
                'per_page' => $movements->perPage(),
                'total' => $movements->total(),
            ],
        ]);
    }

    public function productHistory(Request $request, int $productId): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('view_scm_stock_movements')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $movements = ScmStockMovement::with('performer')
            ->where('tenant_id', $user->tenant_id)
            ->forProduct($productId)
            ->orderByDesc('created_at')
            ->paginate($request->get('per_page', 20));

        return response()->json([
            'success' => true,
            'data' => $movements->items(),
            'meta' => [
                'current_page' => $movements->currentPage(),
                'last_page' => $movements->lastPage(),
                'per_page' => $movements->perPage(),
                'total' => $movements->total(),
            ],
        ]);
    }

    public function createAdjustment(Request $request): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('manage_scm_stock_adjustments')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $validated = $request->validate([
            'product_id' => 'required|exists:products,id',
            'quantity' => 'required|integer',
            'reason' => 'required|string|max:1000',
        ]);

        $product = Product::where('tenant_id', $user->tenant_id)->findOrFail($validated['product_id']);

        $movement = $this->stockService->adjustStock(
            $product,
            $validated['quantity'],
            $user,
            $validated['reason']
        );

        return response()->json([
            'success' => true,
            'data' => $movement->load('product'),
            'message' => 'Stock adjustment recorded.',
        ], 201);
    }

    /**
     * Report defective/damaged stock. Deducts the quantity and records a 'damaged' movement.
     */
    public function reportDefective(Request $request): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('manage_scm_stock_adjustments')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $validated = $request->validate([
            'product_id' => 'required|exists:products,id',
            'quantity' => 'required|integer|min:1',
            'reason' => 'required|string|max:1000',
        ]);

        $product = Product::where('tenant_id', $user->tenant_id)->findOrFail($validated['product_id']);

        if ($validated['quantity'] > $product->stock_quantity) {
            return response()->json([
                'success' => false,
                'message' => "Defective quantity cannot exceed current stock ({$product->stock_quantity}).",
            ], 422);
        }

        $movement = $this->stockService->recordMovement(
            $product,
            ScmStockMovement::TYPE_DAMAGED,
            -$validated['quantity'],
            $user,
            null,
            $validated['reason']
        );

        return response()->json([
            'success' => true,
            'data' => $movement->load('product'),
            'message' => 'Defective stock recorded.',
        ], 201);
    }
}
