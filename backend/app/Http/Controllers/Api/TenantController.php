<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Tenant;
use App\Models\Clinic;
use App\Models\User;
use App\Models\HrEmployee;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

/**
 * Tenant Controller
 *
 * Manages tenant CRUD operations for super admins.
 * Provides endpoints for the frontend tenant selector and tenant management.
 */
class TenantController extends Controller
{
    /**
     * List all tenants with pagination and filtering.
     * Used by super admin for tenant management and tenant selector dropdown.
     *
     * @param Request $request
     * @return JsonResponse
     */
    public function index(Request $request): JsonResponse
    {
        $query = Tenant::query();

        // Filter by search term (name or slug)
        if ($request->has('search') && !empty($request->search)) {
            $search = $request->search;
            $query->where(function ($q) use ($search) {
                $q->where('name', 'like', "%{$search}%")
                  ->orWhere('slug', 'like', "%{$search}%")
                  ->orWhere('billing_email', 'like', "%{$search}%");
            });
        }

        // Filter by subscription plan
        if ($request->has('subscription_plan') && !empty($request->subscription_plan)) {
            $query->where('subscription_plan', $request->subscription_plan);
        }

        // Filter by active status
        if ($request->has('is_active')) {
            $query->where('is_active', filter_var($request->is_active, FILTER_VALIDATE_BOOLEAN));
        }

        // Include counts if requested
        if ($request->boolean('with_counts', false)) {
            $query->withCount(['clinics', 'users']);
        }

        // Sort order
        $sortBy = $request->get('sort_by', 'created_at');
        $sortOrder = $request->get('sort_order', 'desc');
        $query->orderBy($sortBy, $sortOrder);

        // Pagination
        $perPage = $request->get('per_page', 15);
        $tenants = $query->paginate($perPage);

        return response()->json([
            'success' => true,
            'data' => $tenants->items(),
            'meta' => [
                'current_page' => $tenants->currentPage(),
                'last_page' => $tenants->lastPage(),
                'per_page' => $tenants->perPage(),
                'total' => $tenants->total(),
            ],
        ]);
    }

    /**
     * Get all tenants as a simple list for dropdown/selector.
     * Returns minimal data for performance.
     *
     * @param Request $request
     * @return JsonResponse
     */
    public function list(Request $request): JsonResponse
    {
        $tenants = Tenant::where('is_active', true)
            ->select(['id', 'name', 'slug', 'subscription_plan'])
            ->orderBy('name')
            ->get();

        return response()->json([
            'success' => true,
            'data' => $tenants,
        ]);
    }

    /**
     * Get a specific tenant with full details.
     *
     * @param int $id
     * @return JsonResponse
     */
    public function show(int $id): JsonResponse
    {
        $tenant = Tenant::with(['clinics:id,tenant_id,name,city,is_active'])
            ->withCount(['clinics', 'users', 'products', 'services'])
            ->findOrFail($id);

        return response()->json([
            'success' => true,
            'data' => $tenant,
        ]);
    }

    /**
     * Create a new tenant.
     *
     * @param Request $request
     * @return JsonResponse
     */
    public function store(Request $request): JsonResponse
    {
        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'slug' => 'required|string|max:255|unique:tenants,slug',
            'subscription_plan' => 'required|in:free,basic,premium,enterprise',
            'billing_email' => 'nullable|email|max:255',
            'billing_address' => 'nullable|string|max:500',
            'trial_ends_at' => 'nullable|date|after:now',
            'subscription_expires_at' => 'nullable|date|after:now',
            'settings' => 'nullable|array',
        ]);

        // Set defaults
        $validated['is_active'] = true;
        $validated['settings'] = $validated['settings'] ?? [
            'timezone' => 'Asia/Manila',
            'currency' => 'PHP',
            'date_format' => 'Y-m-d',
            'time_format' => 'H:i',
        ];

        $tenant = Tenant::create($validated);

        return response()->json([
            'success' => true,
            'data' => $tenant,
            'message' => 'Tenant created successfully.',
        ], 201);
    }

    /**
     * Update an existing tenant.
     *
     * @param Request $request
     * @param int $id
     * @return JsonResponse
     */
    public function update(Request $request, int $id): JsonResponse
    {
        $tenant = Tenant::findOrFail($id);

        $validated = $request->validate([
            'name' => 'sometimes|string|max:255',
            'slug' => 'sometimes|string|max:255|unique:tenants,slug,' . $id,
            'subscription_plan' => 'sometimes|in:free,basic,premium,enterprise',
            'billing_email' => 'nullable|email|max:255',
            'billing_address' => 'nullable|string|max:500',
            'is_active' => 'sometimes|boolean',
            'trial_ends_at' => 'nullable|date',
            'subscription_expires_at' => 'nullable|date',
            'settings' => 'nullable|array',
        ]);

        $tenant->update($validated);

        return response()->json([
            'success' => true,
            'data' => $tenant->fresh(),
            'message' => 'Tenant updated successfully.',
        ]);
    }

    /**
     * Delete a tenant (soft delete).
     * Warning: This will affect all associated clinics, users, products, etc.
     *
     * @param int $id
     * @return JsonResponse
     */
    public function destroy(int $id): JsonResponse
    {
        $tenant = Tenant::withCount(['clinics', 'users'])->findOrFail($id);

        // Safety check - don't delete tenants with active data
        if ($tenant->clinics_count > 0 || $tenant->users_count > 0) {
            return response()->json([
                'success' => false,
                'message' => 'Cannot delete tenant with active clinics or users. Please deactivate the tenant instead.',
                'data' => [
                    'clinics_count' => $tenant->clinics_count,
                    'users_count' => $tenant->users_count,
                ],
            ], 400);
        }

        $tenant->delete();

        return response()->json([
            'success' => true,
            'message' => 'Tenant deleted successfully.',
        ]);
    }

    /**
     * Deactivate a tenant (soft disable).
     * All users in this tenant will lose access.
     *
     * @param int $id
     * @return JsonResponse
     */
    public function deactivate(int $id): JsonResponse
    {
        $tenant = Tenant::findOrFail($id);
        $tenant->update(['is_active' => false]);

        return response()->json([
            'success' => true,
            'message' => 'Tenant deactivated successfully.',
            'data' => $tenant->fresh(),
        ]);
    }

    /**
     * Activate a tenant.
     *
     * @param int $id
     * @return JsonResponse
     */
    public function activate(int $id): JsonResponse
    {
        $tenant = Tenant::findOrFail($id);
        $tenant->update(['is_active' => true]);

        return response()->json([
            'success' => true,
            'message' => 'Tenant activated successfully.',
            'data' => $tenant->fresh(),
        ]);
    }

    /**
     * Get tenant statistics for dashboard.
     *
     * @return JsonResponse
     */
    public function statistics(): JsonResponse
    {
        return response()->json([
            'success' => true,
            'data' => [
                'total' => Tenant::count(),
                'active' => Tenant::where('is_active', true)->count(),
                'inactive' => Tenant::where('is_active', false)->count(),
                'by_plan' => [
                    'free' => Tenant::where('subscription_plan', 'free')->count(),
                    'basic' => Tenant::where('subscription_plan', 'basic')->count(),
                    'premium' => Tenant::where('subscription_plan', 'premium')->count(),
                    'enterprise' => Tenant::where('subscription_plan', 'enterprise')->count(),
                ],
                'trial_ending_soon' => Tenant::where('trial_ends_at', '<=', now()->addDays(7))
                    ->where('trial_ends_at', '>', now())
                    ->count(),
                'subscription_expiring_soon' => Tenant::where('subscription_expires_at', '<=', now()->addDays(7))
                    ->where('subscription_expires_at', '>', now())
                    ->count(),
            ],
        ]);
    }

    /**
     * List all users belonging to a tenant with their HR employee data.
     */
    public function users(Request $request, int $id): JsonResponse
    {
        $tenant = Tenant::findOrFail($id);

        $query = User::where('tenant_id', $tenant->id)
            ->with([
                'hrEmployee:id,user_id,position_id,employment_type,employment_status,date_hired,employee_number',
                'hrEmployee.position:id,title',
            ])
            ->select('id', 'name', 'email', 'user_type', 'status', 'created_at', 'profile_photo_path');

        // Filter by role
        if ($request->has('user_type') && $request->user_type) {
            $query->where('user_type', $request->user_type);
        }

        // Search
        if ($request->has('search') && $request->search) {
            $search = $request->search;
            $query->where(function ($q) use ($search) {
                $q->where('name', 'like', "%{$search}%")
                  ->orWhere('email', 'like', "%{$search}%");
            });
        }

        $users = $query->orderBy('name')->paginate($request->get('per_page', 25));

        return response()->json([
            'success' => true,
            'data' => $users->items(),
            'meta' => [
                'current_page' => $users->currentPage(),
                'last_page' => $users->lastPage(),
                'per_page' => $users->perPage(),
                'total' => $users->total(),
            ],
        ]);
    }

}
