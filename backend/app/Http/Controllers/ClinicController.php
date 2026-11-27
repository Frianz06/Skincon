<?php

namespace App\Http\Controllers;

use App\Models\Clinic;
use App\Models\CredentialSubmission;
use App\Support\CaviteCities;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Str;
use Illuminate\Validation\Rule;

class ClinicController extends Controller
{
    /**
     * Display a listing of clinics.
     */
    public function index(Request $request)
    {
        $user = $request->user();
        $query = Clinic::query();

        // Public users see all active clinics
        if (!$user) {
            $query->where('is_active', true);
        } elseif (!$user->bypassesRbac()) {
            if ($user->hasRole('owner')) {
                // Owners see all clinics in their tenant + any they own directly
                $clinicIds = $user->clinics()->pluck('clinics.id');
                $ownedIds = Clinic::where('owner_id', $user->id)->pluck('id');
                $allIds = $clinicIds->merge($ownedIds)->unique();
                if ($user->tenant_id) {
                    $tenantIds = Clinic::where('tenant_id', $user->tenant_id)->pluck('id');
                    $allIds = $allIds->merge($tenantIds)->unique();
                }
                $query->whereIn('id', $allIds);
            } elseif ($user->hasRole('branch_manager')) {
                // Branch managers see clinics they're assigned to via pivot
                $userClinicIds = $user->clinics()->pluck('clinics.id');
                $query->whereIn('id', $userClinicIds);
            } elseif ($user->hasRole('staff') || $user->hasRole('dermatologist')) {
                // Staff/dermatologists see only their invited clinic
                if ($user->invited_by_clinic_id) {
                    $query->where('id', $user->invited_by_clinic_id);
                } else {
                    $userClinicIds = $user->clinics()->pluck('clinics.id');
                    if ($userClinicIds->isNotEmpty()) {
                        $query->whereIn('id', $userClinicIds);
                    } else {
                        $query->whereRaw('1 = 0');
                    }
                }
            } else {
                // Other roles see clinics via pivot
                $userClinicIds = $user->clinics()->pluck('clinics.id');
                $query->whereIn('id', $userClinicIds);
            }
        }

        // Search
        if ($request->filled('search')) {
            $search = $request->search;
            $query->where(function ($q) use ($search) {
                $q->where('name', 'like', "%{$search}%")
                    ->orWhere('description', 'like', "%{$search}%")
                    ->orWhere('city', 'like', "%{$search}%")
                    ->orWhere('province', 'like', "%{$search}%");
            });
        }

        // Filter by active status
        if ($request->filled('is_active')) {
            $query->where('is_active', $request->is_active);
        }

        // Filter by subscription plan
        if ($request->filled('subscription_plan')) {
            $query->where('subscription_plan', $request->subscription_plan);
        }

        // Filter by city
        if ($request->filled('city')) {
            $query->where('city', $request->city);
        }

        // Filter by province
        if ($request->filled('province')) {
            $query->where('province', $request->province);
        }

        // Sort (whitelist columns to prevent SQL injection)
        $allowedSortColumns = ['name', 'city', 'province', 'created_at', 'is_active', 'subscription_plan'];
        $sortBy = in_array($request->get('sort_by'), $allowedSortColumns) ? $request->get('sort_by') : 'created_at';
        $sortOrder = $request->get('sort_order') === 'asc' ? 'asc' : 'desc';
        $query->orderBy($sortBy, $sortOrder);

        // Pagination
        $perPage = $request->get('per_page', 15);
        $clinics = $query->paginate($perPage);

        return response()->json([
            'success' => true,
            'data' => $clinics->items(),
            'meta' => [
                'current_page' => $clinics->currentPage(),
                'last_page' => $clinics->lastPage(),
                'per_page' => $clinics->perPage(),
                'total' => $clinics->total(),
                'from' => $clinics->firstItem(),
                'to' => $clinics->lastItem(),
            ],
        ]);
    }

    /**
     * Store a newly created clinic.
     */
    public function store(Request $request)
    {
        // Owners creating a clinic via this endpoint must upload all three business documents.
        // Super admins creating clinics do not upload docs here (done separately).
        $creator = $request->user();
        $creatorIsOwner = $creator && $creator->hasRole('owner') && !$creator->bypassesRbac();
        $docRule = $creatorIsOwner ? 'required' : 'nullable';

        if ($request->has('phone_number')) {
            $request->merge(['phone_number' => \App\Support\PhoneNumber::normalize($request->input('phone_number'))]);
        }
        if ($request->has('landline_number')) {
            $request->merge(['landline_number' => \App\Support\PhoneNumber::normalizeLandline($request->input('landline_number'))]);
        }

        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'description' => 'nullable|string',
            'logo' => 'nullable|file|mimes:jpg,jpeg,png,webp,avif|max:5120',
            'email' => 'nullable|email|max:255',
            'phone_number' => ['nullable', 'string', 'regex:/^09\d{9}$/'],
            'landline_number' => ['nullable', 'string', 'regex:' . \App\Support\PhoneNumber::LANDLINE_REGEX],
            'address' => 'nullable|string',
            'city' => ['required', 'string', 'max:100', Rule::in(CaviteCities::cities())],
            'province' => ['required', 'string', 'max:100', Rule::in([CaviteCities::PROVINCE])],
            'postal_code' => 'required|string|max:20',
            'latitude' => 'required|numeric|between:-90,90',
            'longitude' => 'required|numeric|between:-180,180',
            'operating_hours' => 'nullable|json',
            'is_active' => 'boolean',
            'subscription_plan' => 'nullable|in:free,basic,premium',
            'settings' => 'nullable|json',
            // Business documents (for owner clinic registration)
            'business_permit' => "$docRule|file|mimes:pdf,jpg,jpeg,png|max:5120",
            'dti_registration' => "$docRule|file|mimes:pdf,jpg,jpeg,png|max:5120",
            'bir_registration' => "$docRule|file|mimes:pdf,jpg,jpeg,png|max:5120",
            'doh_lto' => "$docRule|file|mimes:pdf,jpg,jpeg,png|max:5120",
        ], [
            'province.in' => 'Invalid province.',
            'city.in' => 'Please select a valid Cavite city.',
            'latitude.required' => 'Please pin your clinic location on the map.',
            'longitude.required' => 'Please pin your clinic location on the map.',
            'business_permit.required' => 'Business Registration / SEC Certificate is required.',
            'dti_registration.required' => "Mayor's Permit / Business Permit is required.",
            'bir_registration.required' => 'BIR Registration is required.',
            'doh_lto.required' => 'DOH License to Operate (LTO) is required.',
        ]);

        // Handle logo upload
        if ($request->hasFile('logo')) {
            $logoPath = $request->file('logo')->store('clinics/logos', 'public');
            $validated['logo_path'] = $logoPath;
        }

        // Parse JSON fields if they're strings
        if (isset($validated['operating_hours']) && is_string($validated['operating_hours'])) {
            $validated['operating_hours'] = json_decode($validated['operating_hours'], true);
        }
        if (isset($validated['settings']) && is_string($validated['settings'])) {
            $validated['settings'] = json_decode($validated['settings'], true);
        }

        // Convert is_active to boolean
        if (isset($validated['is_active'])) {
            $validated['is_active'] = filter_var($validated['is_active'], FILTER_VALIDATE_BOOLEAN);
        }

        // Remove file fields from validated data (not clinic columns)
        unset($validated['logo'], $validated['business_permit'], $validated['dti_registration'], $validated['bir_registration'], $validated['doh_lto']);

        // Create slug
        if (!isset($validated['slug'])) {
            $validated['slug'] = Str::slug($validated['name']);
        }

        // Auto-assign owner_id if the creating user is an owner
        $user = $request->user();
        $isOwner = $user && $user->hasRole('owner') && !$user->bypassesRbac();

        if ($isOwner) {
            $validated['owner_id'] = $user->id;
            // Owners must go through approval — force pending status
            $validated['setup_status'] = 'pending_review';
            $validated['is_active'] = false;
            $validated['submitted_at'] = now();
            // Use owner's existing tenant
            if ($user->tenant_id) {
                $validated['tenant_id'] = $user->tenant_id;
            }
        }

        $clinic = Clinic::create($validated);

        // Attach owner to clinic pivot table
        if ($isOwner) {
            $clinic->users()->attach($user->id, ['role_in_clinic' => 'owner']);

            // Create a CredentialSubmission with uploaded business documents
            $credentialData = [
                'user_id' => $user->id,
                'credential_type' => 'clinic',
                'clinic_id' => $clinic->id,
                'status' => 'under_review',
                'submitted_at' => now(),
            ];

            // Store business documents
            $storagePath = "credentials/clinic/{$clinic->id}";
            if ($request->hasFile('business_permit')) {
                $credentialData['business_permit_path'] = $request->file('business_permit')->store($storagePath, 'public');
            }
            if ($request->hasFile('dti_registration')) {
                $credentialData['dti_registration_path'] = $request->file('dti_registration')->store($storagePath, 'public');
            }
            if ($request->hasFile('bir_registration')) {
                $credentialData['bir_registration_path'] = $request->file('bir_registration')->store($storagePath, 'public');
            }
            if ($request->hasFile('doh_lto')) {
                $credentialData['doh_lto_path'] = $request->file('doh_lto')->store($storagePath, 'public');
            }

            CredentialSubmission::create($credentialData);
        }

        $message = $isOwner
            ? 'Clinic created and submitted for approval. You will be notified once approved.'
            : 'Clinic created successfully.';

        return response()->json([
            'success' => true,
            'data' => $clinic,
            'message' => $message,
            'requires_approval' => $isOwner,
        ], 201);
    }

    /**
     * Display the specified clinic.
     */
    public function show(Request $request, Clinic $clinic)
    {
        $user = $request->user();

        // If not super admin, check access
        if (!$user->bypassesRbac()) {
            $hasAccess = false;

            // Owner can access any clinic they own or are linked to
            if ($user->hasRole('owner')) {
                $hasAccess = $clinic->owner_id === $user->id
                    || $user->clinics()->where('clinics.id', $clinic->id)->exists()
                    || ($user->tenant_id && $clinic->tenant_id === $user->tenant_id);
            }
            // Staff / branch managers can access their invited clinic
            elseif ($user->hasRole('staff') || $user->hasRole('branch_manager')) {
                $invitedClinic = $user->invitedClinic;
                $hasAccess = $invitedClinic && $invitedClinic->id === $clinic->id;
            }
            // Clinic admins via pivot table
            else {
                $hasAccess = $user->clinics()->where('clinics.id', $clinic->id)->exists();
            }

            if (!$hasAccess) {
                return response()->json([
                    'success' => false,
                    'message' => 'You do not have access to this clinic.',
                ], 403);
            }
        }

        $clinic->load(['users', 'products', 'services']);

        return response()->json([
            'success' => true,
            'data' => $clinic,
        ]);
    }

    /**
     * Update the specified clinic.
     */
    public function update(Request $request, Clinic $clinic)
    {
        $user = $request->user();

        // If not super admin, check access
        if (!$user->bypassesRbac()) {
            $hasAccess = false;

            // Owner can update any clinic they own or are linked to
            if ($user->hasRole('owner')) {
                $hasAccess = $clinic->owner_id === $user->id
                    || $user->clinics()->where('clinics.id', $clinic->id)->exists()
                    || ($user->tenant_id && $clinic->tenant_id === $user->tenant_id);
            }
            // Branch managers can update their assigned clinic
            elseif ($user->hasRole('branch_manager')) {
                $invitedClinic = $user->invitedClinic;
                $hasAccess = $invitedClinic && $invitedClinic->id === $clinic->id;
            }
            // Staff cannot update clinic
            elseif ($user->hasRole('staff')) {
                $hasAccess = false;
            }
            // Clinic admins via pivot table
            else {
                $hasAccess = $user->clinics()->where('clinics.id', $clinic->id)->exists();
            }

            if (!$hasAccess) {
                return response()->json([
                    'success' => false,
                    'message' => 'You do not have access to update this clinic.',
                ], 403);
            }
        }

        if ($request->has('phone_number')) {
            $request->merge(['phone_number' => \App\Support\PhoneNumber::normalize($request->input('phone_number'))]);
        }
        if ($request->has('landline_number')) {
            $request->merge(['landline_number' => \App\Support\PhoneNumber::normalizeLandline($request->input('landline_number'))]);
        }

        $validated = $request->validate([
            'name' => 'sometimes|required|string|max:255',
            'description' => 'nullable|string',
            'logo' => 'nullable|file|mimes:jpg,jpeg,png,webp,avif|max:5120',
            'email' => 'nullable|email|max:255',
            'phone_number' => ['nullable', 'string', 'regex:/^09\d{9}$/'],
            'landline_number' => ['nullable', 'string', 'regex:' . \App\Support\PhoneNumber::LANDLINE_REGEX],
            'address' => 'nullable|string',
            'city' => ['sometimes', 'required', 'string', 'max:100', Rule::in(CaviteCities::cities())],
            'province' => ['sometimes', 'required', 'string', 'max:100', Rule::in([CaviteCities::PROVINCE])],
            'postal_code' => 'sometimes|required|string|max:20',
            'latitude' => 'sometimes|required|numeric|between:-90,90',
            'longitude' => 'sometimes|required|numeric|between:-180,180',
            'operating_hours' => 'nullable|json',
            'is_active' => 'boolean',
            'subscription_plan' => 'nullable|in:free,basic,premium',
            'settings' => 'nullable|json',
            'booking_policies' => 'nullable|array',
            'booking_policies.downpayment_percentage' => 'nullable|numeric|min:0|max:100',
            'booking_policies.min_advance_booking_hours' => 'nullable|integer|min:0|max:720',
            'booking_policies.cancellation_window_hours' => 'nullable|integer|min:0|max:720',
            'booking_policies.policy_notes' => 'nullable|string|max:2000',
        ], [
            'province.in' => 'Invalid province.',
            'city.in' => 'Please select a valid Cavite city.',
        ]);

        // Handle logo upload
        if ($request->hasFile('logo')) {
            // Delete old logo
            if ($clinic->logo_path) {
                Storage::disk('public')->delete($clinic->logo_path);
            }
            $logoPath = $request->file('logo')->store('clinics/logos', 'public');
            $validated['logo_path'] = $logoPath;
        }

        // Parse JSON fields if they're strings
        if (isset($validated['operating_hours']) && is_string($validated['operating_hours'])) {
            $validated['operating_hours'] = json_decode($validated['operating_hours'], true);
        }
        if (isset($validated['settings']) && is_string($validated['settings'])) {
            $validated['settings'] = json_decode($validated['settings'], true);
        }

        // Convert is_active to boolean
        if (isset($validated['is_active'])) {
            $validated['is_active'] = filter_var($validated['is_active'], FILTER_VALIDATE_BOOLEAN);
        }

        // Owners cannot activate unapproved clinics
        if (!$user->bypassesRbac() && !$clinic->isApproved() && isset($validated['is_active']) && $validated['is_active']) {
            unset($validated['is_active']); // Silently ignore — only admin can activate
        }

        // Remove 'logo' from validated data
        unset($validated['logo']);

        // Update slug if name changed
        if (isset($validated['name']) && $validated['name'] !== $clinic->name) {
            $validated['slug'] = Str::slug($validated['name']);
        }

        $clinic->update($validated);

        return response()->json([
            'success' => true,
            'data' => $clinic,
            'message' => 'Clinic updated successfully',
        ]);
    }

    /**
     * Remove the specified clinic.
     */
    public function destroy(Request $request, Clinic $clinic)
    {
        $user = $request->user();

        // If not super admin, check access
        if (!$user->bypassesRbac()) {
            $hasAccess = false;

            // Only owner can delete their clinic
            if ($user->hasRole('owner')) {
                $hasAccess = $clinic->owner_id === $user->id
                    || ($user->tenant_id && $clinic->tenant_id === $user->tenant_id);
            }
            // Staff and clinic admins cannot delete
            else {
                $hasAccess = false;
            }

            if (!$hasAccess) {
                return response()->json([
                    'success' => false,
                    'message' => 'You do not have access to delete this clinic.',
                ], 403);
            }
        }

        // Delete logo
        if ($clinic->logo_path) {
            Storage::disk('public')->delete($clinic->logo_path);
        }

        $clinic->delete();

        return response()->json([
            'success' => true,
            'message' => 'Clinic deleted successfully',
        ]);
    }

    /**
     * Get the effective booking policy for a clinic (public, for the booking page).
     */
    public function bookingPolicy(Clinic $clinic)
    {
        return response()->json([
            'success' => true,
            'data' => array_merge(
                Clinic::defaultBookingPolicies(),
                $clinic->booking_policies ?? []
            ),
        ]);
    }

    /**
     * Get list of cities where clinics are located.
     */
    public function cities()
    {
        $cities = Clinic::whereNotNull('city')
            ->distinct()
            ->pluck('city')
            ->sort()
            ->values();

        return response()->json([
            'success' => true,
            'data' => $cities,
        ]);
    }

    /**
     * Get list of provinces where clinics are located.
     */
    public function provinces()
    {
        $provinces = Clinic::whereNotNull('province')
            ->distinct()
            ->pluck('province')
            ->sort()
            ->values();

        return response()->json([
            'success' => true,
            'data' => $provinces,
        ]);
    }

    /**
     * Get all active clinics for dropdown/select.
     */
    public function active()
    {
        $clinics = Clinic::where('is_active', true)
            ->select('id', 'tenant_id', 'name', 'city', 'province')
            ->orderBy('name')
            ->get();

        return response()->json([
            'success' => true,
            'data' => $clinics,
        ]);
    }

    /**
     * Public clinic storefront — all products, services, and dermatologists for a clinic.
     */
    public function storefront(Clinic $clinic)
    {
        if (!$clinic->is_active) {
            return response()->json(['success' => false, 'message' => 'Clinic not found.'], 404);
        }

        // Load products (active, in stock)
        $products = $clinic->products()
            ->withoutGlobalScope('tenant')
            ->where('is_active', true)
            ->where('stock_quantity', '>', 0)
            ->orderBy('is_featured', 'desc')
            ->orderBy('sort_order', 'asc')
            ->get()
            ->map(fn($p) => [
                'id' => $p->id,
                'name' => $p->name,
                'slug' => $p->slug,
                'brand' => $p->brand,
                'category' => $p->category,
                'price' => (float) $p->price,
                'discounted_price' => $p->discounted_price ? (float) $p->discounted_price : null,
                'image_url' => $p->image_url,
                'stock_quantity' => $p->stock_quantity,
                'is_featured' => (bool) $p->is_featured,
                'rating' => $p->review_rating,
            ]);

        // Load services (active)
        $services = $clinic->services()
            ->withoutGlobalScope('tenant')
            ->where('is_active', true)
            ->orderBy('is_featured', 'desc')
            ->orderBy('sort_order', 'asc')
            ->get()
            ->map(fn($s) => [
                'id' => $s->id,
                'name' => $s->name,
                'slug' => $s->slug,
                'category' => $s->category,
                'description' => $s->description,
                'price' => (float) $s->price,
                'discounted_price' => $s->discounted_price ? (float) $s->discounted_price : null,
                'duration_minutes' => $s->duration_minutes,
                'image_url' => $s->image_url,
                'is_featured' => (bool) $s->is_featured,
                'rating' => $s->review_rating,
            ]);

        // Load dermatologists (verified, accepting patients)
        $dermatologists = $clinic->users()
            ->whereHas('roles', fn($q) => $q->where('name', 'dermatologist'))
            ->where('is_approved', true)
            ->get()
            ->map(function ($user) {
                $profile = \App\Models\DermatologistProfile::where('user_id', $user->id)->first();
                return [
                    'id' => $profile?->id ?? $user->id,
                    'user_id' => $user->id,
                    'name' => $user->name,
                    'profile_picture' => $user->profile_photo_path ? url('storage/' . $user->profile_photo_path) : null,
                    'specialties' => $profile?->specialties ?? [],
                    'consultation_fee' => (float) ($profile?->consultation_fee ?? 0),
                    'average_rating' => (float) ($profile?->average_rating ?? 0),
                    'total_reviews' => $profile?->total_reviews ?? 0,
                    'years_of_experience' => $profile?->years_of_experience,
                    'is_accepting_patients' => $profile?->is_accepting_patients ?? false,
                ];
            })
            ->filter(fn($d) => $d['is_accepting_patients']);

        // Clinic info
        $tenant = $clinic->tenant;
        $isPremium = $tenant?->isPremium() ?? false;

        return response()->json([
            'success' => true,
            'data' => [
                'clinic' => [
                    'id' => $clinic->id,
                    'name' => $clinic->name,
                    'slug' => $clinic->slug,
                    'description' => $clinic->description,
                    'logo_url' => $clinic->logo_path ? url('storage/' . $clinic->logo_path) : null,
                    'email' => $clinic->email,
                    'phone_number' => $clinic->phone_number,
                    'landline_number' => $clinic->landline_number,
                    'address' => $clinic->address,
                    'city' => $clinic->city,
                    'province' => $clinic->province,
                    'postal_code' => $clinic->postal_code,
                    'latitude' => $clinic->latitude !== null ? (float) $clinic->latitude : null,
                    'longitude' => $clinic->longitude !== null ? (float) $clinic->longitude : null,
                    'operating_hours' => $clinic->operating_hours,
                    'is_premium' => $isPremium,
                    'verified_at' => $clinic->verified_at,
                ],
                'products' => $products->values(),
                'services' => $services->values(),
                'dermatologists' => $dermatologists->values(),
                'stats' => [
                    'total_products' => $products->count(),
                    'total_services' => $services->count(),
                    'total_dermatologists' => $dermatologists->count(),
                ],
            ],
        ]);
    }
}
