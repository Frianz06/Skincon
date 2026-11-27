<?php

namespace App\Http\Controllers;

use App\Http\Requests\StoreServiceRequest;
use App\Http\Requests\UpdateServiceRequest;
use App\Models\PlatformSetting;
use App\Models\Service;
use App\Models\Tenant;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;

class ServiceController extends Controller
{
    /**
     * Display a listing of services.
     *
     * Tenant scoping is automatically applied via BelongsToTenant trait.
     * Super admins (access_level = 0) bypass tenant restrictions.
     */
    public function index(Request $request)
    {
        $user = $request->user();

        // Start query - BelongsToTenant trait automatically scopes by tenant
        $query = Service::query();

        // Additional clinic-level filtering within tenant (optional)
        if ($request->filled('clinic_id')) {
            $query->where('clinic_id', $request->clinic_id);
        }

        // Public/patient users browse across all tenants — show only active services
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

        // Filter by category
        if ($request->filled('category')) {
            $query->where('category', $request->category);
        }

        // Filter by specialty
        if ($request->filled('specialty')) {
            $query->where('specialty', $request->specialty);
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
                    ->orWhere('category', 'like', "%{$search}%");
            });
        }

        // Price range filter
        if ($request->filled('min_price')) {
            $query->where('price', '>=', $request->min_price);
        }
        if ($request->filled('max_price')) {
            $query->where('price', '<=', $request->max_price);
        }

        // Filter by featured
        if ($request->has('is_featured')) {
            $query->where('is_featured', filter_var($request->is_featured, FILTER_VALIDATE_BOOLEAN));
        }

        // Discovery boost: premium tenants first when browsing (patient view)
        try {
            $discoveryBoost = PlatformSetting::get('premium_discovery_boost', true);
        } catch (\Exception $e) {
            $discoveryBoost = false;
        }
        if ($discoveryBoost && $user && $user->hasRole('patient')) {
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
        $services = $query->with('clinic:id,name')->paginate($perPage);

        // Add is_premium flag to each service
        $premiumTenantIds = $premiumTenantIds ?? Tenant::whereIn('subscription_plan', ['premium', 'enterprise'])->pluck('id');
        $items = collect($services->items())->map(function ($service) use ($premiumTenantIds) {
            $service->is_premium = $premiumTenantIds->contains($service->tenant_id);
            return $service;
        });

        return response()->json([
            'success' => true,
            'data' => $items,
            'meta' => [
                'current_page' => $services->currentPage(),
                'from' => $services->firstItem(),
                'last_page' => $services->lastPage(),
                'per_page' => $services->perPage(),
                'to' => $services->lastItem(),
                'total' => $services->total(),
                'prev_page_url' => $services->previousPageUrl(),
                'next_page_url' => $services->nextPageUrl(),
            ],
        ]);
    }

    /**
     * Store a newly created service.
     */
    public function store(StoreServiceRequest $request)
    {
        $validated = $request->validated();

        // Handle image upload
        if ($request->hasFile('image')) {
            $validated['image_path'] = $request->file('image')->store('services', 'public');
        }

        $service = Service::create($validated);

        return response()->json([
            'success' => true,
            'message' => 'Service created successfully',
            'data' => $service->load('clinic'),
        ], 201);
    }

    /**
     * Display the specified service.
     */
    public function show(Service $service)
    {
        return response()->json([
            'success' => true,
            'data' => $service->load('clinic'),
        ]);
    }

    /**
     * Update the specified service.
     */
    public function update(UpdateServiceRequest $request, Service $service)
    {
        $validated = $request->validated();

        // Handle image upload
        if ($request->hasFile('image')) {
            // Delete old image
            if ($service->image_path) {
                Storage::disk('public')->delete($service->image_path);
            }
            $validated['image_path'] = $request->file('image')->store('services', 'public');
        }

        $service->update($validated);

        return response()->json([
            'success' => true,
            'message' => 'Service updated successfully',
            'data' => $service->fresh()->load('clinic'),
        ]);
    }

    /**
     * Remove the specified service.
     */
    public function destroy(Service $service)
    {
        // Soft delete
        $service->delete();

        return response()->json([
            'success' => true,
            'message' => 'Service deleted successfully',
        ]);
    }

    /**
     * Get service categories.
     *
     * Tenant scoping is automatically applied via BelongsToTenant trait.
     */
    public function categories(Request $request)
    {
        $user = $request->user();

        // BelongsToTenant trait automatically scopes by tenant
        $query = Service::select('category')->distinct();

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
     * Get the shared dermatology specialty list.
     */
    public function specialties()
    {
        return response()->json([
            'success' => true,
            'data' => \App\Support\DermatologySpecialties::all(),
        ]);
    }

    /**
     * Get reviews for a service (from completed appointments).
     */
    public function reviews(Request $request, $id)
    {
        $service = Service::findOrFail($id);
        $perPage = $request->get('per_page', 10);

        $reviews = \App\Models\Appointment::where('service_id', $service->id)
            ->whereNotNull('rating')
            ->whereNotNull('reviewed_at')
            ->with('patient:id,name')
            ->orderBy('reviewed_at', 'desc')
            ->paginate($perPage);

        $data = $reviews->map(function ($appt) {
            return [
                'id' => $appt->id,
                'patient_name' => $appt->patient?->name ?? 'Patient',
                'rating' => $appt->rating,
                'review' => $appt->review,
                'created_at' => $appt->reviewed_at?->toISOString(),
            ];
        });

        return response()->json([
            'success' => true,
            'data' => $data,
            'meta' => [
                'current_page' => $reviews->currentPage(),
                'last_page' => $reviews->lastPage(),
                'per_page' => $reviews->perPage(),
                'total' => $reviews->total(),
                'average_rating' => (float) $service->average_rating,
            ],
        ]);
    }
}
