<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Product;
use App\Models\ScmPurchaseOrder;
use App\Models\ScmPurchaseOrderItem;
use App\Models\ScmStockMovement;
use App\Models\ScmSupplier;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class ScmReportController extends Controller
{
    public function stockValuation(Request $request): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('view_scm_stock_movements')) {
            return response()->json(['success' => false, 'message' => 'Forbidden'], 403);
        }

        $tenantId = $user->tenant_id;

        $products = Product::where('tenant_id', $tenantId)
            ->select('id', 'name', 'sku', 'stock_quantity', 'price', 'low_stock_threshold')
            ->orderByDesc('stock_quantity')
            ->get()
            ->map(function ($p) {
                $p->stock_value = (float) $p->stock_quantity * (float) $p->price;
                $p->is_low_stock = $p->low_stock_threshold && $p->stock_quantity <= $p->low_stock_threshold;
                return $p;
            });

        $totalValue = $products->sum('stock_value');
        $lowStockCount = $products->where('is_low_stock', true)->count();

        return response()->json([
            'success' => true,
            'data' => [
                'products' => $products,
                'total_value' => $totalValue,
                'low_stock_count' => $lowStockCount,
                'total_products' => $products->count(),
            ],
        ]);
    }

    public function supplierSummary(Request $request): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('view_scm_suppliers')) {
            return response()->json(['success' => false, 'message' => 'Forbidden'], 403);
        }

        $tenantId = $user->tenant_id;

        $suppliers = ScmSupplier::where('scm_suppliers.tenant_id', $tenantId)
            ->leftJoin('scm_purchase_orders', 'scm_suppliers.id', '=', 'scm_purchase_orders.supplier_id')
            ->select(
                'scm_suppliers.id',
                'scm_suppliers.name',
                'scm_suppliers.code',
                'scm_suppliers.rating',
                'scm_suppliers.lead_time_days',
                'scm_suppliers.is_active',
                DB::raw('COUNT(scm_purchase_orders.id) as po_count'),
                DB::raw('COALESCE(SUM(scm_purchase_orders.total_amount), 0) as total_spent'),
                DB::raw('COALESCE(AVG(scm_suppliers.lead_time_days), 0) as avg_lead_time')
            )
            ->groupBy('scm_suppliers.id', 'scm_suppliers.name', 'scm_suppliers.code', 'scm_suppliers.rating', 'scm_suppliers.lead_time_days', 'scm_suppliers.is_active')
            ->orderByDesc('total_spent')
            ->get();

        return response()->json([
            'success' => true,
            'data' => $suppliers,
        ]);
    }

    public function movementSummary(Request $request): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('view_scm_stock_movements')) {
            return response()->json(['success' => false, 'message' => 'Forbidden'], 403);
        }

        $tenantId = $user->tenant_id;
        $months = (int) $request->get('months', 6);

        $data = ScmStockMovement::where('tenant_id', $tenantId)
            ->where('created_at', '>=', now()->subMonths($months)->startOfMonth())
            ->select(
                DB::raw("DATE_FORMAT(created_at, '%Y-%m') as month"),
                'movement_type',
                DB::raw('COUNT(*) as count'),
                DB::raw('SUM(ABS(quantity)) as total_quantity')
            )
            ->groupBy('month', 'movement_type')
            ->orderBy('month')
            ->get();

        return response()->json([
            'success' => true,
            'data' => $data,
        ]);
    }

    /**
     * Low-stock summary with reorder suggestions, so staff can raise one
     * purchase order for everything that needs restocking instead of
     * ordering product by product.
     */
    public function lowStockSummary(Request $request): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('view_scm_stock_movements')) {
            return response()->json(['success' => false, 'message' => 'Forbidden'], 403);
        }

        $products = Product::where('tenant_id', $user->tenant_id)
            ->where('is_active', true)
            ->whereColumn('stock_quantity', '<=', 'low_stock_threshold')
            ->orderBy('stock_quantity')
            ->get(['id', 'name', 'sku', 'unit_of_measure', 'stock_quantity', 'low_stock_threshold', 'price']);

        // Last purchase (cost + supplier) per product, for prefilling the PO
        $lastPurchases = ScmPurchaseOrderItem::whereIn('product_id', $products->pluck('id'))
            ->whereHas('purchaseOrder', fn ($q) => $q->where('tenant_id', $user->tenant_id))
            ->with('purchaseOrder:id,supplier_id')
            ->orderByDesc('id')
            ->get()
            ->unique('product_id')
            ->keyBy('product_id');

        $items = $products->map(function ($product) use ($lastPurchases) {
            $threshold = (int) $product->low_stock_threshold;
            $stock = (int) $product->stock_quantity;
            $lastPurchase = $lastPurchases->get($product->id);

            // Restock to twice the threshold so the product clears the alert line
            $suggestedQuantity = max(($threshold * 2) - $stock, 1);
            $unitCost = $lastPurchase ? (float) $lastPurchase->unit_cost : (float) $product->price;

            return [
                'product_id' => $product->id,
                'name' => $product->name,
                'sku' => $product->sku,
                'unit_of_measure' => $product->unit_of_measure,
                'stock_quantity' => $stock,
                'low_stock_threshold' => $threshold,
                'is_out_of_stock' => $stock <= 0,
                'suggested_quantity' => $suggestedQuantity,
                'last_unit_cost' => $unitCost,
                'estimated_cost' => round($suggestedQuantity * $unitCost, 2),
                'suggested_supplier_id' => $lastPurchase?->purchaseOrder?->supplier_id,
            ];
        });

        return response()->json([
            'success' => true,
            'data' => [
                'items' => $items,
                'total_products' => $items->count(),
                'out_of_stock_count' => $items->where('is_out_of_stock', true)->count(),
                'estimated_total_cost' => round($items->sum('estimated_cost'), 2),
            ],
        ]);
    }

    /**
     * Defective/damaged stock summary: quantity and value lost per product.
     */
    public function defectSummary(Request $request): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('view_scm_stock_movements')) {
            return response()->json(['success' => false, 'message' => 'Forbidden'], 403);
        }

        $tenantId = $user->tenant_id;
        $months = (int) $request->get('months', 6);

        $data = ScmStockMovement::where('scm_stock_movements.tenant_id', $tenantId)
            ->where('movement_type', ScmStockMovement::TYPE_DAMAGED)
            ->where('scm_stock_movements.created_at', '>=', now()->subMonths($months)->startOfMonth())
            ->join('products', 'products.id', '=', 'scm_stock_movements.product_id')
            ->select(
                'products.id as product_id',
                'products.name as product_name',
                'products.sku',
                DB::raw('SUM(ABS(scm_stock_movements.quantity)) as total_defective'),
                DB::raw('SUM(ABS(scm_stock_movements.quantity) * products.price) as estimated_loss')
            )
            ->groupBy('products.id', 'products.name', 'products.sku')
            ->orderByDesc('total_defective')
            ->get();

        return response()->json([
            'success' => true,
            'data' => [
                'items' => $data,
                'total_defective' => (int) $data->sum('total_defective'),
                'total_estimated_loss' => round((float) $data->sum('estimated_loss'), 2),
            ],
        ]);
    }
}
