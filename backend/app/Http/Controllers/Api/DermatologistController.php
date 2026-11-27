<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Consultation;
use App\Models\DermatologistProfile;
use App\Models\User;
use Illuminate\Http\Request;

class DermatologistController extends Controller
{
    /**
     * Display a listing of dermatologists.
     */
    public function index(Request $request)
    {
        $perPage = $request->query('per_page', 15);
        $search = $request->query('search');
        $specialty = $request->query('specialty');
        $minFee = $request->query('min_fee');
        $maxFee = $request->query('max_fee');
        $city = $request->query('city');
        $minRating = $request->query('rating');
        $sort = $request->query('sort', 'rating'); // rating, reviews, fee, experience

        $query = DermatologistProfile::with(['user', 'user.clinics'])
            ->verified()
            ->acceptingPatients();

        // Search by name or specialty
        if ($search) {
            $query->where(function ($q) use ($search) {
                $q->whereHas('user', function ($userQuery) use ($search) {
                    $userQuery->where('name', 'like', "%{$search}%");
                })
                ->orWhere(function ($specialtyQuery) use ($search) {
                    $specialtyQuery->whereRaw("JSON_SEARCH(specialties, 'one', ?) IS NOT NULL", ["%{$search}%"]);
                });
            });
        }

        // Filter by specialty
        if ($specialty) {
            $query->withSpecialty($specialty);
        }

        // Filter by consultation fee range
        if ($minFee) {
            $query->where('consultation_fee', '>=', $minFee);
        }
        if ($maxFee) {
            $query->where('consultation_fee', '<=', $maxFee);
        }

        // Filter by minimum rating
        if ($minRating) {
            $query->minRating($minRating);
        }

        // Filter by city (through clinic)
        if ($city) {
            $query->whereHas('user.clinics', function ($q) use ($city) {
                $q->where('city', 'like', "%{$city}%");
            });
        }

        // Discovery boost: premium clinic dermatologists first
        $discoveryBoost = \App\Models\PlatformSetting::get('premium_discovery_boost', true);
        $premiumTenantIds = [];
        if ($discoveryBoost) {
            $premiumTenantIds = \App\Models\Tenant::whereIn('subscription_plan', ['premium', 'enterprise'])->pluck('id')->toArray();
            if (!empty($premiumTenantIds)) {
                $premiumClinicIds = \App\Models\Clinic::whereIn('tenant_id', $premiumTenantIds)->pluck('id')->toArray();
                if (!empty($premiumClinicIds)) {
                    $ids = implode(',', array_map('intval', $premiumClinicIds));
                    $query->orderByRaw("CASE WHEN user_id IN (SELECT user_id FROM clinic_users WHERE clinic_id IN ({$ids})) THEN 0 ELSE 1 END");
                }
            }
        }

        // Sorting
        switch ($sort) {
            case 'reviews':
                $query->orderBy('total_reviews', 'desc');
                break;
            case 'fee':
                $query->orderBy('consultation_fee', 'asc');
                break;
            case 'experience':
                $query->orderBy('years_of_experience', 'desc');
                break;
            case 'rating':
            default:
                $query->orderBy('average_rating', 'desc')
                    ->orderBy('total_reviews', 'desc');
                break;
        }

        $dermatologists = $query->paginate($perPage);

        // Transform the data
        $data = $dermatologists->map(function ($profile) use ($premiumTenantIds) {
            $user = $profile->user;
            $clinic = $user->clinics->first();
            $isPremium = $clinic && in_array($clinic->tenant_id, $premiumTenantIds);

            return [
                'id' => $profile->id,
                'user_id' => $user->id,
                'name' => $user->name,
                'email' => $user->email,
                'profile_picture' => $user->profile_photo_path
                    ? url('storage/' . $user->profile_photo_path)
                    : null,
                'specialties' => $profile->specialties ?? [],
                'years_of_experience' => $profile->years_of_experience,
                'consultation_fee' => (float) $profile->consultation_fee,
                'bio' => $profile->bio,
                'average_rating' => (float) $profile->average_rating,
                'total_reviews' => $profile->total_reviews,
                'is_verified' => $user->is_approved,
                'is_premium' => $isPremium,
                'is_accepting_patients' => $profile->is_accepting_patients,
                'clinic' => $clinic ? [
                    'id' => $clinic->id,
                    'name' => $clinic->name,
                    'city' => $clinic->city,
                    'province' => $clinic->province,
                ] : null,
            ];
        });

        return response()->json([
            'success' => true,
            'data' => $data,
            'meta' => [
                'current_page' => $dermatologists->currentPage(),
                'last_page' => $dermatologists->lastPage(),
                'per_page' => $dermatologists->perPage(),
                'total' => $dermatologists->total(),
            ],
        ]);
    }

    /**
     * Display the specified dermatologist profile.
     */
    public function show($id)
    {
        // First try to find by profile ID (listing returns profile IDs), then by user_id
        $profile = DermatologistProfile::with(['user', 'user.clinics'])
            ->where('id', $id)
            ->first();

        // If not found by profile ID, try by user_id (for booking flow)
        if (!$profile) {
            $profile = DermatologistProfile::with(['user', 'user.clinics'])
                ->where('user_id', $id)
                ->firstOrFail();
        }

        $user = $profile->user;
        $clinic = $user->clinics->first();

        $data = [
            'id' => $profile->id,
            'user_id' => $user->id,
            'name' => $user->name,
            'email' => $user->email,
            'profile_picture' => $user->profile_photo_path
                ? url('storage/' . $user->profile_photo_path)
                : null,
            'specialties' => $profile->specialties ?? [],
            'years_of_experience' => $profile->years_of_experience,
            'consultation_fee' => (float) $profile->consultation_fee,
            'bio' => $profile->bio,
            'education' => $profile->education ?? [],
            'certifications' => $profile->certifications ?? [],
            'average_rating' => (float) $profile->average_rating,
            'total_reviews' => $profile->total_reviews,
            'is_verified' => $user->is_approved,
            'is_accepting_patients' => $profile->is_accepting_patients,
            'clinic' => $clinic ? [
                'id' => $clinic->id,
                'name' => $clinic->name,
                'address' => $clinic->address,
                'city' => $clinic->city,
                'province' => $clinic->province,
                'phone_number' => $clinic->phone_number,
                'email' => $clinic->email,
            ] : null,
        ];

        return response()->json([
            'success' => true,
            'data' => $data,
        ]);
    }

    /**
     * Get reviews for a dermatologist.
     */
    public function reviews(Request $request, $id)
    {
        $perPage = $request->query('per_page', 15);

        $profile = DermatologistProfile::findOrFail($id);

        // Get completed consultations with ratings (across all tenants)
        $reviews = Consultation::withoutGlobalScope('tenant')
            ->where('dermatologist_id', $profile->user_id)
            ->whereNotNull('rating')
            ->whereNotNull('reviewed_at')
            ->with('patient:id,name')
            ->orderBy('reviewed_at', 'desc')
            ->paginate($perPage);

        $data = $reviews->map(function ($consultation) {
            return [
                'id' => $consultation->id,
                'patient_name' => $consultation->patient->name,
                'rating' => $consultation->rating,
                'review' => $consultation->review,
                'created_at' => $consultation->reviewed_at->toISOString(),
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
                'average_rating' => (float) $profile->average_rating,
            ],
        ]);
    }

    /**
     * Get list of specialties.
     */
    public function specialties()
    {
        $specialties = [
            'Acne',
            'Anti-aging',
            'Cosmetic Dermatology',
            'Dermatologic Surgery',
            'Eczema',
            'Hair Disorders',
            'Melanoma',
            'Pediatric Dermatology',
            'Psoriasis',
            'Rosacea',
            'Skin Cancer',
            'Vitiligo',
        ];

        return response()->json([
            'success' => true,
            'data' => $specialties,
        ]);
    }
}
