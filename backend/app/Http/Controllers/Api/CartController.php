<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Cart;
use App\Models\CartItem;
use App\Models\Product;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class CartController extends Controller
{
    /**
     * Get the current user's cart.
     */
    public function index(Request $request)
    {
        $cart = Cart::getOrCreateForUser($request->user());
        $cart->load(['items.product.clinic', 'clinic']);

        return response()->json([
            'success' => true,
            'data' => $this->formatCart($cart),
        ]);
    }

    /**
     * Add a product to cart.
     */
    public function addItem(Request $request)
    {
        $request->validate([
            'product_id' => 'required|exists:products,id',
            'quantity' => 'integer|min:1|max:99',
        ]);

        $product = Product::with('clinic')->findOrFail($request->product_id);
        $quantity = $request->quantity ?? 1;

        // Check stock
        if ($product->stock_quantity < $quantity) {
            return response()->json([
                'success' => false,
                'message' => 'Not enough stock available. Only ' . $product->stock_quantity . ' left.',
            ], 422);
        }

        // Check if product is active
        if (!$product->is_active) {
            return response()->json([
                'success' => false,
                'message' => 'This product is not available.',
            ], 422);
        }

        $cart = Cart::getOrCreateForUser($request->user());

        // Check if cart is locked to a different clinic
        if ($cart->clinic_id && $cart->clinic_id !== $product->clinic_id) {
            return response()->json([
                'success' => false,
                'message' => 'Your cart contains items from another clinic. Please clear your cart first or checkout before adding items from a different clinic.',
                'current_clinic' => $cart->clinic->name ?? 'Unknown',
            ], 422);
        }

        DB::beginTransaction();
        try {
            // Set clinic if not set
            if (!$cart->clinic_id) {
                $cart->update(['clinic_id' => $product->clinic_id]);
            }

            // Check if product already in cart
            $existingItem = $cart->items()->where('product_id', $product->id)->first();

            if ($existingItem) {
                $newQuantity = $existingItem->quantity + $quantity;

                // Check stock for total quantity
                if ($product->stock_quantity < $newQuantity) {
                    DB::rollBack();
                    return response()->json([
                        'success' => false,
                        'message' => 'Cannot add more. Only ' . $product->stock_quantity . ' available.',
                    ], 422);
                }

                $existingItem->update(['quantity' => $newQuantity]);
            } else {
                $cart->items()->create([
                    'product_id' => $product->id,
                    'quantity' => $quantity,
                    'unit_price' => $product->effectivePrice,
                ]);
            }

            DB::commit();

            $cart->load(['items.product.clinic', 'clinic']);

            return response()->json([
                'success' => true,
                'data' => $this->formatCart($cart),
                'message' => 'Product added to cart',
            ], 201);
        } catch (\Exception $e) {
            DB::rollBack();
            return response()->json([
                'success' => false,
                'message' => 'Failed to add product to cart',
            ], 500);
        }
    }

    /**
     * Update cart item quantity.
     */
    public function updateItem(Request $request, $itemId)
    {
        $request->validate([
            'quantity' => 'required|integer|min:1|max:99',
        ]);

        $cart = Cart::getOrCreateForUser($request->user());
        $item = $cart->items()->findOrFail($itemId);

        // Check stock
        if ($item->product->stock_quantity < $request->quantity) {
            return response()->json([
                'success' => false,
                'message' => 'Not enough stock. Only ' . $item->product->stock_quantity . ' available.',
            ], 422);
        }

        $item->update(['quantity' => $request->quantity]);

        $cart->load(['items.product.clinic', 'clinic']);

        return response()->json([
            'success' => true,
            'data' => $this->formatCart($cart),
            'message' => 'Cart updated',
        ]);
    }

    /**
     * Remove an item from cart.
     */
    public function removeItem(Request $request, $itemId)
    {
        $cart = Cart::getOrCreateForUser($request->user());
        $item = $cart->items()->findOrFail($itemId);

        $item->delete();

        // Clear clinic if cart is empty
        if ($cart->items()->count() === 0) {
            $cart->update(['clinic_id' => null]);
        }

        $cart->load(['items.product.clinic', 'clinic']);

        return response()->json([
            'success' => true,
            'data' => $this->formatCart($cart),
            'message' => 'Item removed from cart',
        ]);
    }

    /**
     * Clear the cart.
     */
    public function clear(Request $request)
    {
        $cart = Cart::getOrCreateForUser($request->user());
        $cart->clear();

        return response()->json([
            'success' => true,
            'data' => $this->formatCart($cart),
            'message' => 'Cart cleared',
        ]);
    }

    /**
     * Get cart item count for badge.
     */
    public function count(Request $request)
    {
        $cart = Cart::where('user_id', $request->user()->id)
            ->active()
            ->first();

        $count = $cart ? $cart->items->sum('quantity') : 0;

        return response()->json([
            'success' => true,
            'data' => [
                'count' => $count,
            ],
        ]);
    }

    /**
     * Format cart for API response.
     */
    private function formatCart(Cart $cart)
    {
        return [
            'id' => $cart->id,
            'items' => $cart->items->map(function ($item) {
                return [
                    'id' => $item->id,
                    'product' => [
                        'id' => $item->product->id,
                        'name' => $item->product->name,
                        'sku' => $item->product->sku,
                        'image_url' => $item->product->image_url,
                        'price' => (float) $item->product->price,
                        'effective_price' => (float) $item->product->effectivePrice,
                        'stock_quantity' => $item->product->stock_quantity,
                        'is_active' => $item->product->is_active,
                    ],
                    'quantity' => $item->quantity,
                    'unit_price' => (float) $item->unit_price,
                    'subtotal' => (float) $item->subtotal,
                ];
            }),
            'item_count' => $cart->item_count,
            'subtotal' => (float) $cart->subtotal,
            'clinic' => $cart->clinic ? [
                'id' => $cart->clinic->id,
                'name' => $cart->clinic->name,
            ] : null,
        ];
    }
}
