<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\DssSkinCondition;
use App\Services\DssRecommendationService;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class DssController extends Controller
{
    private DssRecommendationService $dssService;

    public function __construct(DssRecommendationService $dssService)
    {
        $this->dssService = $dssService;
    }

    /**
     * Get personalized recommendations (products, services, dermatologists).
     */
    public function recommendations(Request $request): JsonResponse
    {
        $user = $request->user();
        $type = $request->get('type', 'all');
        $limit = min((int) $request->get('limit', 8), 20);

        $data = [];

        if ($type === 'all' || $type === 'products') {
            $data['products'] = collect($this->dssService->recommendProducts($user, $limit))
                ->map(fn($item) => [
                    'id' => $item['product']->id,
                    'name' => $item['product']->name,
                    'price' => (float) $item['product']->price,
                    'discounted_price' => $item['product']->discounted_price ? (float) $item['product']->discounted_price : null,
                    'image_url' => $item['product']->image_url,
                    'category' => $item['product']->category,
                    'clinic' => $item['product']->clinic,
                    'score' => $item['score'],
                    'reasons' => $item['reasons'],
                    'warnings' => $item['warnings'],
                ]);
        }

        if ($type === 'all' || $type === 'services') {
            $data['services'] = collect($this->dssService->recommendServices($user, $limit))
                ->map(fn($item) => [
                    'id' => $item['service']->id,
                    'name' => $item['service']->name,
                    'price' => (float) $item['service']->price,
                    'duration_minutes' => $item['service']->duration_minutes,
                    'image_url' => $item['service']->image_url,
                    'category' => $item['service']->category,
                    'clinic' => $item['service']->clinic,
                    'score' => $item['score'],
                    'reasons' => $item['reasons'],
                    'warnings' => $item['warnings'],
                ]);
        }

        if ($type === 'all' || $type === 'dermatologists') {
            $data['dermatologists'] = collect($this->dssService->recommendDermatologists($user, 6))
                ->map(function ($item) {
                    $profile = $item['profile'];
                    $user = $profile->user;
                    $clinic = $user?->clinics?->first();
                    return [
                        'id' => $profile->id,
                        'name' => $user?->name,
                        'specialties' => $profile->specialties,
                        'consultation_fee' => (float) $profile->consultation_fee,
                        'average_rating' => (float) $profile->average_rating,
                        'total_reviews' => $profile->total_reviews,
                        'clinic' => $clinic ? ['id' => $clinic->id, 'name' => $clinic->name] : null,
                        'score' => $item['score'],
                        'reasons' => $item['reasons'],
                    ];
                });
        }

        return response()->json([
            'success' => true,
            'data' => $data,
        ]);
    }

    /**
     * List all skin conditions.
     */
    public function conditions(Request $request): JsonResponse
    {
        $query = DssSkinCondition::active();

        if ($request->filled('category')) {
            $query->byCategory($request->category);
        }

        if ($request->filled('search')) {
            $search = $request->search;
            $query->where(function ($q) use ($search) {
                $q->where('name', 'like', "%{$search}%")
                    ->orWhere('description', 'like', "%{$search}%");
            });
        }

        $conditions = $query->orderBy('name')->get();

        return response()->json([
            'success' => true,
            'data' => $conditions,
        ]);
    }

    /**
     * Symptom checker — patient enters symptoms, returns possible conditions.
     */
    public function symptomCheck(Request $request): JsonResponse
    {
        $validated = $request->validate([
            'symptoms' => 'required|array|min:1',
            'symptoms.*' => 'string|max:100',
            'body_area' => 'nullable|string|max:50',
        ]);

        $results = DssSkinCondition::matchSymptoms($validated['symptoms']);

        // Filter by body area if provided
        if (!empty($validated['body_area'])) {
            $bodyArea = strtolower($validated['body_area']);
            $results = array_filter($results, function ($r) use ($bodyArea) {
                $areas = array_map('strtolower', $r['condition']->body_areas ?? []);
                return in_array($bodyArea, $areas) || in_array('body', $areas);
            });
            $results = array_values($results);
        }

        $data = array_map(fn($r) => [
            'condition' => [
                'id' => $r['condition']->id,
                'name' => $r['condition']->name,
                'description' => $r['condition']->description,
                'category' => $r['condition']->category,
                'severity_levels' => $r['condition']->severity_levels,
                'icd_code' => $r['condition']->icd_code,
            ],
            'matched_symptoms' => $r['matched_symptoms'],
            'match_count' => $r['match_count'],
            'confidence' => $r['confidence'],
        ], array_slice($results, 0, 10));

        return response()->json([
            'success' => true,
            'data' => $data,
            'message' => count($data) > 0
                ? 'Possible conditions found. Please consult a dermatologist for proper diagnosis.'
                : 'No matching conditions found. Please consult a dermatologist.',
        ]);
    }

    /**
     * Get all available symptoms for the symptom checker UI.
     */
    public function symptoms(): JsonResponse
    {
        $conditions = DssSkinCondition::active()->get();

        $allSymptoms = $conditions->pluck('common_symptoms')
            ->flatten()
            ->map(fn($s) => strtolower($s))
            ->unique()
            ->sort()
            ->values();

        $allBodyAreas = $conditions->pluck('body_areas')
            ->flatten()
            ->filter()
            ->map(fn($s) => strtolower($s))
            ->unique()
            ->sort()
            ->values();

        return response()->json([
            'success' => true,
            'data' => [
                'symptoms' => $allSymptoms,
                'body_areas' => $allBodyAreas,
            ],
        ]);
    }
}
