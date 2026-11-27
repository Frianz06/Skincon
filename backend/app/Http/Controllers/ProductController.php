<?php

namespace App\Http\Controllers;

use App\Http\Requests\StoreProductRequest;
use App\Http\Requests\UpdateProductRequest;
use App\Models\PlatformSetting;
use App\Models\Product;
use App\Models\Tenant;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Str;

class ProductController extends Controller
{
    /**
     * Display a listing of products.
     *
     * Tenant scoping is automatically applied via BelongsToTenant trait.
     * Super admins (access_level = 0) bypass tenant restrictions.
     */
    public function index(Request $request)
    {
        $user = $request->user();

        // Start query - BelongsToTenant trait automatically scopes by tenant
        // Super admins see all products (no tenant context bound)
        $query = Product::query();

        // Additional clinic-level filtering within tenant (optional)
        if ($request->filled('clinic_id')) {
            $query->where('clinic_id', $request->clinic_id);
        }

        // Public/patient users browse across all tenants — show only active products
        if (!$user || $user->hasRole('patient')) {
            $query->withoutGlobalScope('tenant')->where('is_active', true);
        } elseif (!$user->bypassesRbac() && !$user->hasRole('owner')) {
            // Staff, dermatologists, branch_manager see only their invited clinic's products
            if ($user->invited_by_clinic_id) {
                $query->where('clinic_id', $user->invited_by_clinic_id);
            } elseif ($user->hasRole('branch_manager')) {
                $clinicIds = $user->clinics()->pluck('clinics.id');
                if ($clinicIds->isNotEmpty()) {
                    $query->whereIn('clinic_id', $clinicIds);
                }
            }
        }

        // Filter by category
        if ($request->filled('category')) {
            $query->where('category', $request->category);
        }

        // Price range filter
        if ($request->filled('min_price')) {
            $query->where('price', '>=', $request->min_price);
        }
        if ($request->filled('max_price')) {
            $query->where('price', '<=', $request->max_price);
        }

        // Filter by active status
        if ($request->filled('is_active')) {
            $query->where('is_active', filter_var($request->is_active, FILTER_VALIDATE_BOOLEAN));
        }

        // Search functionality
        if ($request->filled('search')) {
            $search = $request->search;
            $query->where(function ($q) use ($search) {
                $q->where('name', 'like', "%{$search}%")
                    ->orWhere('description', 'like', "%{$search}%")
                    ->orWhere('brand', 'like', "%{$search}%")
                    ->orWhere('sku', 'like', "%{$search}%");
            });
        }

        // Filter by stock status
        if ($request->filled('stock_status')) {
            switch ($request->stock_status) {
                case 'in_stock':
                    $query->inStock();
                    break;
                case 'low_stock':
                    $query->lowStock();
                    break;
                case 'out_of_stock':
                    $query->where('stock_quantity', '<=', 0);
                    break;
            }
        }

        // Discovery boost: premium tenants first when browsing (patient view)
        try {
            $discoveryBoost = PlatformSetting::get('premium_discovery_boost', true);
        } catch (\Exception $e) {
            $discoveryBoost = false;
        }
        if ($discoveryBoost && $user && $user->hasRole('patient')) {
            // Get premium tenant IDs
            $premiumTenantIds = Tenant::whereIn('subscription_plan', ['premium', 'enterprise'])->pluck('id');

            if ($premiumTenantIds->isNotEmpty()) {
                $query->orderByRaw('FIELD(tenant_id, ' . $premiumTenantIds->implode(',') . ') DESC');
            }
            $query->orderBy('is_featured', 'desc')
                  ->orderBy('sort_order', 'asc');
        }

        // Sorting (applied after discovery boost)
        $sortBy = $request->get('sort_by', 'created_at');
        $sortOrder = $request->get('sort_order', 'desc');
        $query->orderBy($sortBy, $sortOrder);

        $perPage = $request->get('per_page', 15);
        $products = $query->with('clinic:id,name')->paginate($perPage);

        // Add is_premium flag to each product
        $premiumTenantIds = $premiumTenantIds ?? Tenant::whereIn('subscription_plan', ['premium', 'enterprise'])->pluck('id');
        $items = collect($products->items())->map(function ($product) use ($premiumTenantIds) {
            $product->is_premium = $premiumTenantIds->contains($product->tenant_id);
            return $product;
        });

        return response()->json([
            'success' => true,
            'data' => $items,
            'meta' => [
                'current_page' => $products->currentPage(),
                'from' => $products->firstItem(),
                'last_page' => $products->lastPage(),
                'per_page' => $products->perPage(),
                'to' => $products->lastItem(),
                'total' => $products->total(),
                'prev_page_url' => $products->previousPageUrl(),
                'next_page_url' => $products->nextPageUrl(),
            ],
        ]);
    }

    /**
     * Store a newly created product.
     */
    public function store(StoreProductRequest $request)
    {
        $validated = $request->validated();

        // Handle image upload
        if ($request->hasFile('image')) {
            $validated['image_path'] = $request->file('image')->store('products', 'public');
        }

        // Handle additional images
        if ($request->hasFile('additional_images')) {
            $additionalImagesPaths = [];
            foreach ($request->file('additional_images') as $image) {
                $additionalImagesPaths[] = $image->store('products', 'public');
            }
            $validated['additional_images'] = $additionalImagesPaths;
        }

        // Auto-generate SKU if not provided
        if (empty($validated['sku'])) {
            $validated['sku'] = 'PRD-' . strtoupper(Str::random(8));
        }

        // Ensure tenant_id is set
        if (empty($validated['tenant_id'])) {
            $validated['tenant_id'] = $request->user()->tenant_id;
        }

        $product = Product::create($validated);

        return response()->json([
            'success' => true,
            'message' => 'Product created successfully',
            'data' => $product->load('clinic'),
        ], 201);
    }

    /**
     * Display the specified product.
     */
    public function show(Product $product)
    {
        return response()->json([
            'success' => true,
            'data' => $product->load('clinic'),
        ]);
    }

    /**
     * Update the specified product.
     */
    public function update(UpdateProductRequest $request, Product $product)
    {
        $validated = $request->validated();

        // Handle image upload
        if ($request->hasFile('image')) {
            // Delete old image
            if ($product->image_path) {
                Storage::disk('public')->delete($product->image_path);
            }
            $validated['image_path'] = $request->file('image')->store('products', 'public');
        }

        // Handle additional images
        if ($request->hasFile('additional_images')) {
            // Delete old additional images
            if ($product->additional_images) {
                foreach ($product->additional_images as $oldImage) {
                    Storage::disk('public')->delete($oldImage);
                }
            }
            $additionalImagesPaths = [];
            foreach ($request->file('additional_images') as $image) {
                $additionalImagesPaths[] = $image->store('products', 'public');
            }
            $validated['additional_images'] = $additionalImagesPaths;
        }

        // Handle clearing discounted_price when sent as empty string or zero
        if ($request->has('discounted_price')) {
            $dp = $request->input('discounted_price');
            if ($dp === '' || $dp === null || $dp === '0' || $dp === '0.00' || (is_numeric($dp) && floatval($dp) == 0)) {
                $validated['discounted_price'] = null;
            }
        }

        $product->update($validated);

        return response()->json([
            'success' => true,
            'message' => 'Product updated successfully',
            'data' => $product->fresh()->load('clinic'),
        ]);
    }

    /**
     * Remove the specified product.
     */
    public function destroy(Product $product)
    {
        // Soft delete
        $product->delete();

        return response()->json([
            'success' => true,
            'message' => 'Product deleted successfully',
        ]);
    }

    /**
     * Get product categories.
     *
     * Tenant scoping is automatically applied via BelongsToTenant trait.
     */
    public function categories(Request $request)
    {
        $user = $request->user();

        // BelongsToTenant trait automatically scopes by tenant
        $query = Product::select('category')->distinct();

        // Public/patient users browse across all tenants
        if (!$user || $user->hasRole('patient')) {
            $query->withoutGlobalScope('tenant')->where('is_active', true);
        } elseif (!$user->bypassesRbac() && !$user->hasRole('owner')) {
            if ($user->invited_by_clinic_id) {
                $query->where('clinic_id', $user->invited_by_clinic_id);
            } elseif ($user->hasRole('branch_manager')) {
                $clinicIds = $user->clinics()->pluck('clinics.id');
                if ($clinicIds->isNotEmpty()) {
                    $query->whereIn('clinic_id', $clinicIds);
                }
            }
        }

        $categories = $query->whereNotNull('category')
            ->pluck('category')
            ->filter()
            ->sort()
            ->values();

        return response()->json([
            'success' => true,
            'data' => $categories,
        ]);
    }

    /**
     * Get reviews for a product (from completed orders).
     */
    public function reviews(Request $request, $productId)
    {
        $reviews = \App\Models\Order::whereHas('items', function ($q) use ($productId) {
                $q->where('product_id', $productId);
            })
            ->whereNotNull('review_rating')
            ->whereNotNull('reviewed_at')
            ->with('user:id,name,profile_photo_path')
            ->select('id', 'user_id', 'review_rating', 'review_comment', 'reviewed_at')
            ->orderByDesc('reviewed_at')
            ->paginate(10);

        $avgRating = \App\Models\Order::whereHas('items', function ($q) use ($productId) {
                $q->where('product_id', $productId);
            })
            ->whereNotNull('review_rating')
            ->avg('review_rating');

        $totalReviews = \App\Models\Order::whereHas('items', function ($q) use ($productId) {
                $q->where('product_id', $productId);
            })
            ->whereNotNull('review_rating')
            ->count();

        return response()->json([
            'success' => true,
            'data' => [
                'reviews' => $reviews->items(),
                'average_rating' => round($avgRating ?? 0, 1),
                'total_reviews' => $totalReviews,
                'pagination' => [
                    'current_page' => $reviews->currentPage(),
                    'last_page' => $reviews->lastPage(),
                    'total' => $reviews->total(),
                ],
            ],
        ]);
    }
}
