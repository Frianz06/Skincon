<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Cart;
use App\Models\Order;
use App\Models\OrderItem;
use App\Models\Product;
use App\Events\PaymentCompleted;
use App\Notifications\OrderStatusNotification;
use App\Services\StockManagementService;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class OrderController extends Controller
{
    public function __construct(
        private readonly StockManagementService $stockService
    ) {}

    /**
     * Get user's orders.
     */
    public function index(Request $request)
    {
        $query = Order::with(['items', 'clinic'])
            ->forUser($request->user()->id)
            ->orderBy('created_at', 'desc');

        // Filter by status
        if ($request->filled('status')) {
            $query->status($request->status);
        }

        $perPage = $request->get('per_page', 10);
        $orders = $query->paginate($perPage);

        return response()->json([
            'success' => true,
            'data' => $orders->map(function ($order) {
                return $this->formatOrder($order);
            }),
            'meta' => [
                'current_page' => $orders->currentPage(),
                'last_page' => $orders->lastPage(),
                'per_page' => $orders->perPage(),
                'total' => $orders->total(),
            ],
        ]);
    }

    /**
     * Get a single order.
     */
    public function show(Request $request, $orderNumber)
    {
        $order = Order::with(['items.product', 'clinic'])
            ->where('order_number', $orderNumber)
            ->forUser($request->user()->id)
            ->firstOrFail();

        return response()->json([
            'success' => true,
            'data' => $this->formatOrder($order, true),
        ]);
    }

    /**
     * Create order from cart (checkout).
     */
    public function checkout(Request $request)
    {
        $request->validate([
            'shipping_method' => 'required|in:pickup,delivery',
            'shipping_address' => 'required_if:shipping_method,delivery|nullable|string',
            'shipping_city' => 'required_if:shipping_method,delivery|nullable|string|max:100',
            'shipping_province' => 'required_if:shipping_method,delivery|nullable|string|max:100',
            'shipping_postal_code' => 'required_if:shipping_method,delivery|nullable|string|max:20',
            'shipping_phone' => 'required|string|max:20',
            'customer_notes' => 'nullable|string|max:500',
            'payment_method' => 'required|in:cash,card,gcash,paymaya',
            'cart_item_ids' => 'nullable|array',
            'cart_item_ids.*' => 'integer',
        ]);

        $user = $request->user();
        $cart = Cart::with(['items.product'])
            ->where('user_id', $user->id)
            ->active()
            ->first();

        if (!$cart || $cart->items->isEmpty()) {
            return response()->json([
                'success' => false,
                'message' => 'Your cart is empty',
            ], 422);
        }

        // Checkout only the selected items; default to the whole cart when none specified
        $selectedIds = $request->input('cart_item_ids');
        if (is_array($selectedIds) && count($selectedIds) > 0) {
            $checkoutItems = $cart->items->whereIn('id', $selectedIds)->values();

            if ($checkoutItems->isEmpty()) {
                return response()->json([
                    'success' => false,
                    'message' => 'None of the selected items are in your cart.',
                ], 422);
            }
        } else {
            $checkoutItems = $cart->items;
        }

        $isPartialCheckout = $checkoutItems->count() < $cart->items->count();

        // Validate stock for the items being ordered
        foreach ($checkoutItems as $item) {
            if ($item->product->stock_quantity < $item->quantity) {
                return response()->json([
                    'success' => false,
                    'message' => "Not enough stock for {$item->product->name}. Only {$item->product->stock_quantity} available.",
                ], 422);
            }

            if (!$item->product->is_active) {
                return response()->json([
                    'success' => false,
                    'message' => "{$item->product->name} is no longer available.",
                ], 422);
            }
        }

        DB::beginTransaction();
        try {
            // Calculate totals from the selected items only
            $subtotal = $checkoutItems->sum(fn ($item) => $item->subtotal);
            $shippingFee = $request->shipping_method === 'delivery' ? 100.00 : 0; // Flat rate for MVP
            $totalAmount = $subtotal + $shippingFee;

            // All orders start as pending — online payments confirmed after PayMongo verification
            $isOnlinePayment = in_array($request->payment_method, ['gcash', 'paymaya', 'card']);
            $initialStatus = 'pending';
            $initialPaymentStatus = 'unpaid';

            // Derive tenant_id from the clinic
            $clinic = \App\Models\Clinic::find($cart->clinic_id);
            $tenantId = $clinic->tenant_id;

            // Create order
            $order = Order::create([
                'user_id' => $user->id,
                'clinic_id' => $cart->clinic_id,
                'tenant_id' => $tenantId,
                'cart_id' => $cart->id,
                'subtotal' => $subtotal,
                'shipping_fee' => $shippingFee,
                'total_amount' => $totalAmount,
                'status' => $initialStatus,
                'payment_status' => $initialPaymentStatus,
                'payment_method' => $request->payment_method,
                'shipping_method' => $request->shipping_method,
                'shipping_address' => $request->shipping_address,
                'shipping_city' => $request->shipping_city,
                'shipping_province' => $request->shipping_province,
                'shipping_postal_code' => $request->shipping_postal_code,
                'shipping_phone' => $request->shipping_phone,
                'customer_notes' => $request->customer_notes,
            ]);

            // Create order items and reduce stock
            foreach ($checkoutItems as $item) {
                OrderItem::create([
                    'order_id' => $order->id,
                    'product_id' => $item->product_id,
                    'product_name' => $item->product->name,
                    'product_sku' => $item->product->sku,
                    'product_image' => $item->product->image_url,
                    'quantity' => $item->quantity,
                    'unit_price' => $item->unit_price,
                    'total_price' => $item->subtotal,
                ]);

                // Reduce stock through the service so the sale is recorded in the
                // stock movement history (and low-stock alerts fire from one place)
                $this->stockService->recordMovement(
                    $item->product,
                    \App\Models\ScmStockMovement::TYPE_SOLD,
                    -$item->quantity,
                    $user,
                    $order,
                    "Order {$order->order_number}"
                );
            }

            if ($isPartialCheckout) {
                // Keep the unselected items in the cart for a later order
                $cart->items()->whereIn('id', $checkoutItems->pluck('id'))->delete();
                $cart->load('items');
            } else {
                // Mark cart as converted
                $cart->markAsConverted();
            }

            DB::commit();

            $order->load(['items', 'clinic']);

            // Handle payment
            $paymentResponse = $this->handlePayment($order, $request->payment_method);

            return response()->json([
                'success' => true,
                'data' => [
                    'order' => $this->formatOrder($order, true),
                    'payment' => $paymentResponse,
                ],
                'message' => 'Order placed successfully',
            ], 201);
        } catch (\Exception $e) {
            DB::rollBack();
            return response()->json([
                'success' => false,
                'message' => 'Failed to place order: ' . $e->getMessage(),
            ], 500);
        }
    }

    /**
     * Buy now (direct purchase without cart).
     */
    public function buyNow(Request $request)
    {
        $request->validate([
            'product_id' => 'required|exists:products,id',
            'quantity' => 'integer|min:1|max:99',
            'shipping_method' => 'required|in:pickup,delivery',
            'shipping_address' => 'required_if:shipping_method,delivery|nullable|string',
            'shipping_city' => 'required_if:shipping_method,delivery|nullable|string|max:100',
            'shipping_province' => 'required_if:shipping_method,delivery|nullable|string|max:100',
            'shipping_postal_code' => 'required_if:shipping_method,delivery|nullable|string|max:20',
            'shipping_phone' => 'required|string|max:20',
            'customer_notes' => 'nullable|string|max:500',
            'payment_method' => 'required|in:cash,card,gcash,paymaya',
        ]);

        $user = $request->user();
        $product = Product::with('clinic')->findOrFail($request->product_id);
        $quantity = $request->quantity ?? 1;

        // Validate stock
        if ($product->stock_quantity < $quantity) {
            return response()->json([
                'success' => false,
                'message' => "Not enough stock. Only {$product->stock_quantity} available.",
            ], 422);
        }

        if (!$product->is_active) {
            return response()->json([
                'success' => false,
                'message' => 'This product is not available.',
            ], 422);
        }

        DB::beginTransaction();
        try {
            $unitPrice = $product->effectivePrice;
            $subtotal = $unitPrice * $quantity;
            $shippingFee = $request->shipping_method === 'delivery' ? 100.00 : 0;
            $totalAmount = $subtotal + $shippingFee;

            // All orders start as pending — online payments confirmed after PayMongo verification
            $isOnlinePayment = in_array($request->payment_method, ['gcash', 'paymaya', 'card']);
            $initialStatus = 'pending';
            $initialPaymentStatus = 'unpaid';

            // Derive tenant_id from the product's clinic
            $tenantId = $product->clinic ? $product->clinic->tenant_id : null;

            // Create order
            $order = Order::create([
                'user_id' => $user->id,
                'clinic_id' => $product->clinic_id,
                'tenant_id' => $tenantId,
                'subtotal' => $subtotal,
                'shipping_fee' => $shippingFee,
                'total_amount' => $totalAmount,
                'status' => $initialStatus,
                'payment_status' => $initialPaymentStatus,
                'payment_method' => $request->payment_method,
                'shipping_method' => $request->shipping_method,
                'shipping_address' => $request->shipping_address,
                'shipping_city' => $request->shipping_city,
                'shipping_province' => $request->shipping_province,
                'shipping_postal_code' => $request->shipping_postal_code,
                'shipping_phone' => $request->shipping_phone,
                'customer_notes' => $request->customer_notes,
            ]);

            // Create order item
            OrderItem::create([
                'order_id' => $order->id,
                'product_id' => $product->id,
                'product_name' => $product->name,
                'product_sku' => $product->sku,
                'product_image' => $product->image_url,
                'quantity' => $quantity,
                'unit_price' => $unitPrice,
                'total_price' => $subtotal,
            ]);

            // Reduce stock through the service so the sale appears in stock movements
            $this->stockService->recordMovement(
                $product,
                \App\Models\ScmStockMovement::TYPE_SOLD,
                -$quantity,
                $user,
                $order,
                "Order {$order->order_number}"
            );

            DB::commit();

            $order->load(['items', 'clinic']);

            // Handle payment
            $paymentResponse = $this->handlePayment($order, $request->payment_method);

            return response()->json([
                'success' => true,
                'data' => [
                    'order' => $this->formatOrder($order, true),
                    'payment' => $paymentResponse,
                ],
                'message' => 'Order placed successfully',
            ], 201);
        } catch (\Exception $e) {
            DB::rollBack();
            return response()->json([
                'success' => false,
                'message' => 'Failed to place order: ' . $e->getMessage(),
            ], 500);
        }
    }

    /**
     * Cancel an order.
     */
    public function cancel(Request $request, $orderNumber)
    {
        $request->validate([
            'reason' => 'nullable|string|max:500',
        ]);

        $order = Order::with('items.product')
            ->where('order_number', $orderNumber)
            ->forUser($request->user()->id)
            ->firstOrFail();

        if (!$order->canBeCancelled()) {
            return response()->json([
                'success' => false,
                'message' => 'This order cannot be cancelled.',
            ], 422);
        }

        $order->cancel($request->reason);

        return response()->json([
            'success' => true,
            'data' => $this->formatOrder($order->fresh(['items', 'clinic']), true),
            'message' => 'Order cancelled successfully',
        ]);
    }

    /**
     * Patient confirms delivery of a shipped order.
     */
    public function confirmDelivery(Request $request, $orderNumber)
    {
        $order = Order::where('order_number', $orderNumber)
            ->forUser($request->user()->id)
            ->firstOrFail();

        if ($order->status !== 'shipped') {
            return response()->json([
                'success' => false,
                'message' => 'Only shipped orders can be confirmed as delivered.',
            ], 422);
        }

        $order->status = 'delivered';
        $order->delivered_at = now();
        $order->save();

        return response()->json([
            'success' => true,
            'data' => $this->formatOrder($order->fresh(['items', 'clinic']), true),
            'message' => 'Delivery confirmed. Thank you!',
        ]);
    }

    /**
     * Patient submits a review for a delivered order.
     */
    public function submitReview(Request $request, $orderNumber)
    {
        $request->validate([
            'rating' => 'required|integer|min:1|max:5',
            'comment' => 'nullable|string|max:1000',
        ]);

        $order = Order::where('order_number', $orderNumber)
            ->forUser($request->user()->id)
            ->firstOrFail();

        if ($order->status !== 'delivered') {
            return response()->json([
                'success' => false,
                'message' => 'Only delivered orders can be reviewed.',
            ], 422);
        }

        $order->update([
            'status' => 'completed',
            'completed_at' => now(),
            'review_rating' => $request->rating,
            'review_comment' => $request->comment,
            'reviewed_at' => now(),
        ]);

        return response()->json([
            'success' => true,
            'data' => $this->formatOrder($order->fresh(['items', 'clinic']), true),
            'message' => 'Review submitted successfully. Thank you!',
        ]);
    }

    /**
     * Handle payment — creates PayMongo session for online payments.
     */
    private function handlePayment(Order $order, $paymentMethod)
    {
        if (in_array($paymentMethod, ['gcash', 'paymaya', 'card'])) {
            $paymongoService = new \App\Services\PayMongoService();
            $frontendUrl = config('app.frontend_url', 'http://localhost:5173');
            $user = auth()->user();

            $session = $paymongoService->createCheckoutSession([
                'amount' => (float) $order->total_amount,
                'description' => "Order {$order->order_number}",
                'payment_methods' => \App\Services\PayMongoService::mapPaymentMethods(
                    $paymentMethod === 'paymaya' ? 'maya' : $paymentMethod
                ),
                'success_url' => "{$frontendUrl}/my-orders/{$order->order_number}?status=success",
                'cancel_url' => "{$frontendUrl}/my-orders/{$order->order_number}?status=cancelled",
                'metadata' => [
                    'order_id' => $order->id,
                    'order_number' => $order->order_number,
                    'payment_method' => $paymentMethod,
                ],
                'billing' => [
                    'name' => $user->name,
                    'email' => $user->email,
                    'phone' => $this->formatPhoneForPayMongo($user->phone_number),
                ],
            ]);

            if ($session) {
                $order->update(['payment_reference' => $session['checkout_session_id']]);

                return [
                    'method' => $paymentMethod,
                    'status' => 'pending',
                    'checkout_url' => $session['checkout_url'],
                    'checkout_session_id' => $session['checkout_session_id'],
                ];
            }

            return [
                'method' => $paymentMethod,
                'status' => 'error',
                'instructions' => 'Failed to create payment session. Please try again.',
            ];
        }

        // Cash payment
        return [
            'method' => 'cash',
            'status' => 'pending',
            'instructions' => $order->shipping_method === 'pickup'
                ? 'Please pay at the clinic when you pick up your order.'
                : 'Please prepare exact amount for cash on delivery.',
        ];
    }

    /**
     * Verify order payment from PayMongo.
     */
    public function verifyPayment(Request $request, $orderNumber)
    {
        try {
            $user = $request->user();
            $order = Order::where('order_number', $orderNumber)
                ->where('user_id', $user->id)
                ->firstOrFail();

            if ($order->payment_status === 'paid') {
                return response()->json([
                    'success' => true,
                    'data' => $this->formatOrder($order->load(['items', 'clinic']), true),
                    'message' => 'Payment already confirmed.',
                ]);
            }

            $sessionId = $order->payment_reference;
            if (!$sessionId || !str_starts_with($sessionId, 'cs_')) {
                return response()->json([
                    'success' => false,
                    'message' => 'No payment session found.',
                ], 422);
            }

            $paymongoService = new \App\Services\PayMongoService();
            $session = $paymongoService->getCheckoutSession($sessionId);

            if (!$session) {
                return response()->json([
                    'success' => false,
                    'message' => 'Unable to verify payment.',
                ], 500);
            }

            if (empty($session['payments'])) {
                return response()->json([
                    'success' => false,
                    'message' => 'Payment not yet completed.',
                ], 422);
            }

            // Payment verified — mark order as paid and confirmed
            $order->update([
                'payment_status' => 'paid',
                'paid_at' => now(),
                'status' => 'confirmed',
                'confirmed_at' => now(),
                'payment_reference' => 'PM-' . strtoupper(substr($sessionId, -12)),
            ]);

            // Fire commission event
            if ($order->clinic_id) {
                $tenant = $order->clinic?->tenant;
                if ($tenant) {
                    \App\Events\PaymentCompleted::dispatch(
                        $tenant->id,
                        'order',
                        $order->id,
                        (float) $order->total_amount
                    );
                }
            }

            return response()->json([
                'success' => true,
                'data' => $this->formatOrder($order->fresh()->load(['items', 'clinic']), true),
                'message' => 'Payment confirmed! Your order is being processed.',
            ]);
        } catch (\Exception $e) {
            \Illuminate\Support\Facades\Log::error('Order verifyPayment failed', [
                'order_number' => $orderNumber,
                'error' => $e->getMessage(),
            ]);

            return response()->json([
                'success' => false,
                'message' => 'Payment verification failed: ' . $e->getMessage(),
            ], 500);
        }
    }

    /**
     * Retry payment for an unpaid order — creates a new PayMongo checkout session.
     */
    public function retryPayment(Request $request, $orderNumber)
    {
        try {
            $user = $request->user();
            $order = Order::where('order_number', $orderNumber)
                ->where('user_id', $user->id)
                ->firstOrFail();

            if ($order->payment_status === 'paid') {
                return response()->json([
                    'success' => true,
                    'data' => $this->formatOrder($order->load(['items', 'clinic']), true),
                    'message' => 'Payment already confirmed.',
                ]);
            }

            if ($order->status === 'cancelled') {
                return response()->json([
                    'success' => false,
                    'message' => 'Cannot pay for a cancelled order.',
                ], 422);
            }

            $paymentMethod = $order->payment_method;
            if (!in_array($paymentMethod, ['gcash', 'paymaya', 'card'])) {
                return response()->json([
                    'success' => false,
                    'message' => 'This order uses cash payment and does not require online payment.',
                ], 422);
            }

            $paymentResponse = $this->handlePayment($order, $paymentMethod);

            return response()->json([
                'success' => true,
                'data' => [
                    'order' => $this->formatOrder($order->fresh()->load(['items', 'clinic']), true),
                    'payment' => $paymentResponse,
                ],
                'message' => 'Payment session created.',
            ]);
        } catch (\Exception $e) {
            \Illuminate\Support\Facades\Log::error('Order retryPayment failed', [
                'order_number' => $orderNumber,
                'error' => $e->getMessage(),
            ]);

            return response()->json([
                'success' => false,
                'message' => 'Failed to create payment session: ' . $e->getMessage(),
            ], 500);
        }
    }

    /**
     * Format phone for PayMongo (+63 format).
     */
    private function formatPhoneForPayMongo(?string $phone): ?string
    {
        if (!$phone) return null;
        $phone = preg_replace('/[\s\-\(\)]/', '', $phone);
        if (str_starts_with($phone, '+63')) return $phone;
        if (str_starts_with($phone, '63') && strlen($phone) >= 12) return '+' . $phone;
        if (str_starts_with($phone, '09') && strlen($phone) >= 11) return '+63' . substr($phone, 1);
        if (str_starts_with($phone, '9') && strlen($phone) >= 10) return '+63' . $phone;
        return $phone;
    }

    /**
     * Format order for API response.
     */
    private function formatOrder(Order $order, $detailed = false)
    {
        $data = [
            'id' => $order->id,
            'order_number' => $order->order_number,
            'status' => $order->status,
            'payment_status' => $order->payment_status,
            'subtotal' => (float) $order->subtotal,
            'shipping_fee' => (float) $order->shipping_fee,
            'total_amount' => (float) $order->total_amount,
            'shipping_method' => $order->shipping_method,
            'item_count' => $order->items->sum('quantity'),
            'clinic' => $order->clinic ? [
                'id' => $order->clinic->id,
                'name' => $order->clinic->name,
            ] : null,
            'created_at' => $order->created_at->toISOString(),
        ];

        if ($detailed) {
            $data['items'] = $order->items->map(function ($item) {
                return [
                    'id' => $item->id,
                    'product_id' => $item->product_id,
                    'product_name' => $item->product_name,
                    'product_sku' => $item->product_sku,
                    'product_image' => $item->product_image,
                    'quantity' => $item->quantity,
                    'unit_price' => (float) $item->unit_price,
                    'total_price' => (float) $item->total_price,
                ];
            });
            $data['shipping_address'] = $order->shipping_address;
            $data['shipping_city'] = $order->shipping_city;
            $data['shipping_province'] = $order->shipping_province;
            $data['shipping_postal_code'] = $order->shipping_postal_code;
            $data['shipping_phone'] = $order->shipping_phone;
            $data['customer_notes'] = $order->customer_notes;
            $data['tracking_number'] = $order->tracking_number;
            $data['shipped_at'] = $order->shipped_at?->toISOString();
            $data['delivered_at'] = $order->delivered_at?->toISOString();
            $data['cancelled_at'] = $order->cancelled_at?->toISOString();
            $data['cancellation_reason'] = $order->cancellation_reason;
            $data['confirmed_at'] = $order->confirmed_at?->toISOString();
            $data['processing_at'] = $order->processing_at?->toISOString();
            $data['completed_at'] = $order->completed_at?->toISOString();
            $data['payment_method'] = $order->payment_method;
        }

        return $data;
    }

    // =========================================================================
    // ADMIN/CLINIC ORDER MANAGEMENT METHODS
    // =========================================================================

    /**
     * Get all orders for the clinic (admin).
     */
    public function clinicOrders(Request $request)
    {
        $user = $request->user();
        $query = Order::with(['items', 'clinic', 'user'])
            ->orderBy('created_at', 'desc');

        // Filter by clinic for owner/staff
        if ($user->hasRole('owner')) {
            $ownedClinic = $user->ownedClinic;
            if ($ownedClinic) {
                $query->where('clinic_id', $ownedClinic->id);
            } else {
                $query->whereRaw('1 = 0');
            }
        } elseif ($user->hasRole('staff')) {
            $invitedClinic = $user->invitedClinic;
            if ($invitedClinic) {
                $query->where('clinic_id', $invitedClinic->id);
            } else {
                $query->whereRaw('1 = 0');
            }
        } elseif ($user->hasRole('branch_manager')) {
            $clinicIds = $user->clinics()->pluck('clinics.id');
            if ($clinicIds->isNotEmpty()) {
                $query->whereIn('clinic_id', $clinicIds);
            } else {
                $query->whereRaw('1 = 0');
            }
        }
        // platform_admin sees all orders

        // Filter by status
        if ($request->filled('status')) {
            $query->where('status', $request->status);
        }

        // Filter by payment status
        if ($request->filled('payment_status')) {
            $query->where('payment_status', $request->payment_status);
        }

        // Filter by date range
        if ($request->filled('date_from')) {
            $query->whereDate('created_at', '>=', $request->date_from);
        }
        if ($request->filled('date_to')) {
            $query->whereDate('created_at', '<=', $request->date_to);
        }

        // Search by order number or customer name
        if ($request->filled('search')) {
            $search = $request->search;
            $query->where(function ($q) use ($search) {
                $q->where('order_number', 'like', "%{$search}%")
                  ->orWhereHas('user', function ($uq) use ($search) {
                      $uq->where('name', 'like', "%{$search}%")
                         ->orWhere('email', 'like', "%{$search}%");
                  });
            });
        }

        $perPage = $request->get('per_page', 15);
        $orders = $query->paginate($perPage);

        return response()->json([
            'success' => true,
            'data' => $orders->map(function ($order) {
                return $this->formatOrderForAdmin($order);
            }),
            'meta' => [
                'current_page' => $orders->currentPage(),
                'last_page' => $orders->lastPage(),
                'per_page' => $orders->perPage(),
                'total' => $orders->total(),
            ],
        ]);
    }

    /**
     * Get order statistics for dashboard.
     */
    public function orderStatistics(Request $request)
    {
        $user = $request->user();
        $clinicFilter = null;

        // Determine clinic filter based on role
        if ($user->hasRole('owner')) {
            $ownedClinic = $user->ownedClinic;
            $clinicFilter = $ownedClinic ? [$ownedClinic->id] : [];
        } elseif ($user->hasRole('staff')) {
            $invitedClinic = $user->invitedClinic;
            $clinicFilter = $invitedClinic ? [$invitedClinic->id] : [];
        } elseif ($user->hasRole('branch_manager')) {
            $clinicFilter = $user->clinics()->pluck('clinics.id')->toArray();
        }
        // platform_admin sees all (clinicFilter remains null)

        // Build base query with clinic filter
        $baseQuery = function () use ($clinicFilter) {
            $query = Order::query();
            if ($clinicFilter !== null) {
                if (empty($clinicFilter)) {
                    $query->whereRaw('1 = 0');
                } else {
                    $query->whereIn('clinic_id', $clinicFilter);
                }
            }
            return $query;
        };

        $pending = $baseQuery()->whereIn('status', ['pending', 'confirmed'])->count();
        $confirmed = $baseQuery()->where('status', 'confirmed')->count();
        $processing = $baseQuery()->where('status', 'processing')->count();
        $shipped = $baseQuery()->where('status', 'shipped')->count();

        $completedThisWeek = $baseQuery()->whereIn('status', ['completed', 'delivered'])
            ->where(function ($q) {
                $q->where('completed_at', '>=', now()->startOfWeek())
                  ->orWhere('updated_at', '>=', now()->startOfWeek());
            })
            ->count();

        $revenueThisMonth = $baseQuery()->whereIn('status', ['shipped', 'completed', 'delivered'])
            ->where('payment_status', 'paid')
            ->whereMonth('created_at', now()->month)
            ->whereYear('created_at', now()->year)
            ->sum('total_amount');

        $totalOrders = $baseQuery()->count();
        $unpaidOrders = $baseQuery()->where('payment_status', 'unpaid')
            ->whereNotIn('status', ['cancelled', 'refunded'])
            ->count();

        return response()->json([
            'success' => true,
            'data' => [
                'pending' => $pending,
                'confirmed' => $confirmed,
                'processing' => $processing,
                'shipped' => $shipped,
                'completed_this_week' => $completedThisWeek,
                'revenue_this_month' => (float) $revenueThisMonth,
                'total_orders' => $totalOrders,
                'unpaid_orders' => $unpaidOrders,
            ],
        ]);
    }

    /**
     * Get a single order for admin.
     */
    public function clinicShow(Request $request, $orderNumber)
    {
        $user = $request->user();
        $query = Order::with(['items.product', 'clinic', 'user'])
            ->where('order_number', $orderNumber);

        // Filter by clinic for owner/staff
        if ($user->hasRole('owner')) {
            $ownedClinic = $user->ownedClinic;
            if ($ownedClinic) {
                $query->where('clinic_id', $ownedClinic->id);
            } else {
                $query->whereRaw('1 = 0');
            }
        } elseif ($user->hasRole('staff')) {
            $invitedClinic = $user->invitedClinic;
            if ($invitedClinic) {
                $query->where('clinic_id', $invitedClinic->id);
            } else {
                $query->whereRaw('1 = 0');
            }
        } elseif ($user->hasRole('branch_manager')) {
            $clinicIds = $user->clinics()->pluck('clinics.id');
            if ($clinicIds->isNotEmpty()) {
                $query->whereIn('clinic_id', $clinicIds);
            } else {
                $query->whereRaw('1 = 0');
            }
        }

        $order = $query->firstOrFail();

        return response()->json([
            'success' => true,
            'data' => $this->formatOrderForAdmin($order, true),
        ]);
    }

    /**
     * Confirm a pending order.
     */
    public function confirmOrder(Request $request, $orderNumber)
    {
        $order = $this->getOrderForClinic($request->user(), $orderNumber);

        if (!$order) {
            return response()->json([
                'success' => false,
                'message' => 'Order not found or you do not have access.',
            ], 404);
        }

        if ($order->status !== 'pending') {
            return response()->json([
                'success' => false,
                'message' => 'Only pending orders can be confirmed.',
            ], 422);
        }

        $order->status = 'confirmed';
        $order->confirmed_at = now();
        $order->save();

        // Notify customer
        if ($order->user) {
            $order->user->notify(new OrderStatusNotification($order, 'confirmed'));
        }

        return response()->json([
            'success' => true,
            'data' => $this->formatOrderForAdmin($order->fresh(['items', 'clinic', 'user']), true),
            'message' => 'Order confirmed successfully.',
        ]);
    }

    /**
     * Start processing an order.
     */
    public function processOrder(Request $request, $orderNumber)
    {
        $order = $this->getOrderForClinic($request->user(), $orderNumber);

        if (!$order) {
            return response()->json([
                'success' => false,
                'message' => 'Order not found or you do not have access.',
            ], 404);
        }

        if (!in_array($order->status, ['pending', 'confirmed'])) {
            return response()->json([
                'success' => false,
                'message' => 'Only pending or confirmed orders can be processed.',
            ], 422);
        }

        $order->status = 'processing';
        $order->processing_at = now();
        if (!$order->confirmed_at) {
            $order->confirmed_at = now();
        }
        $order->save();

        // Notify customer
        if ($order->user) {
            $order->user->notify(new OrderStatusNotification($order, 'processing'));
        }

        return response()->json([
            'success' => true,
            'data' => $this->formatOrderForAdmin($order->fresh(['items', 'clinic', 'user']), true),
            'message' => 'Order is now being processed.',
        ]);
    }

    /**
     * Ship an order.
     */
    public function shipOrder(Request $request, $orderNumber)
    {
        $request->validate([
            'tracking_number' => 'nullable|string|max:100',
        ]);

        $order = $this->getOrderForClinic($request->user(), $orderNumber);

        if (!$order) {
            return response()->json([
                'success' => false,
                'message' => 'Order not found or you do not have access.',
            ], 404);
        }

        if (!in_array($order->status, ['confirmed', 'processing'])) {
            return response()->json([
                'success' => false,
                'message' => 'Only confirmed or processing orders can be shipped.',
            ], 422);
        }

        $order->status = 'shipped';
        $order->shipped_at = now();
        if ($request->filled('tracking_number')) {
            $order->tracking_number = $request->tracking_number;
        }
        $order->save();

        // Notify customer
        if ($order->user) {
            $order->user->notify(new OrderStatusNotification($order, 'shipped'));
        }

        return response()->json([
            'success' => true,
            'data' => $this->formatOrderForAdmin($order->fresh(['items', 'clinic', 'user']), true),
            'message' => 'Order has been shipped.',
        ]);
    }

    /**
     * Mark order as delivered.
     */
    public function deliverOrder(Request $request, $orderNumber)
    {
        $order = $this->getOrderForClinic($request->user(), $orderNumber);

        if (!$order) {
            return response()->json([
                'success' => false,
                'message' => 'Order not found or you do not have access.',
            ], 404);
        }

        if ($order->status !== 'shipped') {
            return response()->json([
                'success' => false,
                'message' => 'Only shipped orders can be marked as delivered.',
            ], 422);
        }

        $order->status = 'delivered';
        $order->delivered_at = now();
        $order->save();

        // Notify customer
        if ($order->user) {
            $order->user->notify(new OrderStatusNotification($order, 'delivered'));
        }

        return response()->json([
            'success' => true,
            'data' => $this->formatOrderForAdmin($order->fresh(['items', 'clinic', 'user']), true),
            'message' => 'Order has been delivered.',
        ]);
    }

    /**
     * Complete an order.
     */
    public function completeOrder(Request $request, $orderNumber)
    {
        $order = $this->getOrderForClinic($request->user(), $orderNumber);

        if (!$order) {
            return response()->json([
                'success' => false,
                'message' => 'Order not found or you do not have access.',
            ], 404);
        }

        if ($order->status !== 'delivered') {
            return response()->json([
                'success' => false,
                'message' => 'Order must be delivered before it can be completed.',
            ], 422);
        }

        $order->status = 'completed';
        $order->completed_at = now();
        if (!$order->delivered_at && $order->shipping_method === 'pickup') {
            $order->delivered_at = now();
        }
        $order->save();

        // Notify customer
        if ($order->user) {
            $order->user->notify(new OrderStatusNotification($order, 'completed'));
        }

        return response()->json([
            'success' => true,
            'data' => $this->formatOrderForAdmin($order->fresh(['items', 'clinic', 'user']), true),
            'message' => 'Order has been completed.',
        ]);
    }

    /**
     * Reject an order (clinic side cancellation).
     */
    public function rejectOrder(Request $request, $orderNumber)
    {
        $request->validate([
            'reason' => 'required|string|max:500',
        ]);

        $order = $this->getOrderForClinic($request->user(), $orderNumber);

        if (!$order) {
            return response()->json([
                'success' => false,
                'message' => 'Order not found or you do not have access.',
            ], 404);
        }

        $order->load('items.product');

        if (in_array($order->status, ['completed', 'cancelled', 'refunded'])) {
            return response()->json([
                'success' => false,
                'message' => 'This order cannot be rejected.',
            ], 422);
        }

        // Restore stock if order was already processed
        if (in_array($order->status, ['confirmed', 'processing'])) {
            foreach ($order->items as $item) {
                if ($item->product) {
                    $item->product->increment('stock_quantity', $item->quantity);
                }
            }
        }

        $order->status = 'cancelled';
        $order->cancelled_at = now();
        $order->cancellation_reason = $request->reason;
        $order->save();

        // Notify customer
        if ($order->user) {
            $order->user->notify(new OrderStatusNotification($order, 'rejected', $request->reason));
        }

        return response()->json([
            'success' => true,
            'data' => $this->formatOrderForAdmin($order->fresh(['items', 'clinic', 'user']), true),
            'message' => 'Order has been rejected.',
        ]);
    }

    /**
     * Update payment status.
     */
    public function updatePaymentStatus(Request $request, $orderNumber)
    {
        $request->validate([
            'payment_status' => 'required|in:unpaid,paid,refunded,partial_refund',
        ]);

        $order = $this->getOrderForClinic($request->user(), $orderNumber);

        if (!$order) {
            return response()->json([
                'success' => false,
                'message' => 'Order not found or you do not have access.',
            ], 404);
        }

        $order->payment_status = $request->payment_status;
        if ($request->payment_status === 'paid' && !$order->paid_at) {
            $order->paid_at = now();
        }
        $order->save();

        // Fire commission event when order is marked as paid
        if ($request->payment_status === 'paid' && $order->tenant_id) {
            PaymentCompleted::dispatch(
                $order->tenant_id,
                'order',
                $order->id,
                (float) $order->total_amount
            );
        }

        return response()->json([
            'success' => true,
            'data' => $this->formatOrderForAdmin($order->fresh(['items', 'clinic', 'user']), true),
            'message' => 'Payment status updated successfully.',
        ]);
    }

    /**
     * Format order for admin API response.
     */
    private function formatOrderForAdmin(Order $order, $detailed = false)
    {
        $data = [
            'id' => $order->id,
            'order_number' => $order->order_number,
            'status' => $order->status,
            'payment_status' => $order->payment_status,
            'payment_method' => $order->payment_method,
            'subtotal' => (float) $order->subtotal,
            'shipping_fee' => (float) $order->shipping_fee,
            'total_amount' => (float) $order->total_amount,
            'shipping_method' => $order->shipping_method,
            'item_count' => $order->items->sum('quantity'),
            'customer' => $order->user ? [
                'id' => $order->user->id,
                'name' => $order->user->name,
                'email' => $order->user->email,
            ] : null,
            'clinic' => $order->clinic ? [
                'id' => $order->clinic->id,
                'name' => $order->clinic->name,
            ] : null,
            'created_at' => $order->created_at->toISOString(),
        ];

        if ($detailed) {
            $data['items'] = $order->items->map(function ($item) {
                return [
                    'id' => $item->id,
                    'product_id' => $item->product_id,
                    'product_name' => $item->product_name,
                    'product_sku' => $item->product_sku,
                    'product_image' => $item->product_image,
                    'quantity' => $item->quantity,
                    'unit_price' => (float) $item->unit_price,
                    'total_price' => (float) $item->total_price,
                ];
            });
            $data['shipping_address'] = $order->shipping_address;
            $data['shipping_city'] = $order->shipping_city;
            $data['shipping_province'] = $order->shipping_province;
            $data['shipping_postal_code'] = $order->shipping_postal_code;
            $data['shipping_phone'] = $order->shipping_phone;
            $data['customer_notes'] = $order->customer_notes;
            $data['tracking_number'] = $order->tracking_number;
            $data['confirmed_at'] = $order->confirmed_at?->toISOString();
            $data['processing_at'] = $order->processing_at?->toISOString();
            $data['shipped_at'] = $order->shipped_at?->toISOString();
            $data['delivered_at'] = $order->delivered_at?->toISOString();
            $data['completed_at'] = $order->completed_at?->toISOString();
            $data['cancelled_at'] = $order->cancelled_at?->toISOString();
            $data['cancellation_reason'] = $order->cancellation_reason;
            $data['paid_at'] = $order->paid_at?->toISOString();
        }

        return $data;
    }

    /**
     * Get order for clinic management with access control.
     */
    private function getOrderForClinic($user, $orderNumber)
    {
        $query = Order::where('order_number', $orderNumber);

        if ($user->hasRole('owner')) {
            $ownedClinic = $user->ownedClinic;
            if ($ownedClinic) {
                $query->where('clinic_id', $ownedClinic->id);
            } else {
                return null;
            }
        } elseif ($user->hasRole('staff')) {
            $invitedClinic = $user->invitedClinic;
            if ($invitedClinic) {
                $query->where('clinic_id', $invitedClinic->id);
            } else {
                return null;
            }
        } elseif ($user->hasRole('branch_manager')) {
            $clinicIds = $user->clinics()->pluck('clinics.id');
            if ($clinicIds->isNotEmpty()) {
                $query->whereIn('clinic_id', $clinicIds);
            } else {
                return null;
            }
        }
        // platform_admin can access all

        return $query->first();
    }
}
