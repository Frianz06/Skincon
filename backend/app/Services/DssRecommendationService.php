<?php

namespace App\Services;

use App\Models\DermatologistProfile;
use App\Models\Diagnosis;
use App\Models\DssSkinCondition;
use App\Models\Patient;
use App\Models\Product;
use App\Models\Service;
use App\Models\User;

class DssRecommendationService
{
    /**
     * Get personalized product recommendations for a patient.
     */
    public function recommendProducts(User $user, int $limit = 12): array
    {
        $profile = $this->getPatientProfile($user);
        $conditions = $this->getPatientConditions($user);
        $allergens = $this->parseAllergens($profile['allergies'] ?? '');

        $query = Product::where('is_active', true)
            ->where('stock_quantity', '>', 0)
            ->with('clinic:id,name');

        $products = $query->get();

        $scored = $products->map(function ($product) use ($profile, $conditions, $allergens) {
            $score = 0;
            $reasons = [];
            $warnings = [];

            // 1. Skin type match
            $suitability = $product->skin_type_suitability ?? [];
            if (!empty($suitability) && !empty($profile['skin_type'])) {
                if (in_array('all', $suitability) || in_array($profile['skin_type'], $suitability)) {
                    $score += 30;
                    $reasons[] = "Suitable for {$profile['skin_type']} skin";
                } else {
                    $score -= 10;
                }
            }

            // 2. Condition-category match
            foreach ($conditions as $condition) {
                $recCategories = $condition->recommended_product_categories ?? [];
                if (!empty($recCategories) && $product->category && in_array(strtolower($product->category), array_map('strtolower', $recCategories))) {
                    $score += 25;
                    $reasons[] = "Recommended for {$condition->name}";
                }
            }

            // 3. Allergen check (critical safety)
            if (!empty($allergens) && $product->ingredients) {
                $ingredientsLower = strtolower($product->ingredients);
                foreach ($allergens as $allergen) {
                    if (str_contains($ingredientsLower, strtolower($allergen))) {
                        $warnings[] = "Contains {$allergen} (you listed this as an allergy)";
                        $score -= 50;
                    }
                }
            }

            // 4. Rating boost
            if ($product->review_rating && $product->review_rating >= 4) {
                $score += 10;
            }

            // 5. Featured boost
            if ($product->is_featured) {
                $score += 5;
            }

            return [
                'product' => $product,
                'score' => $score,
                'reasons' => $reasons,
                'warnings' => $warnings,
            ];
        })
        ->filter(fn($item) => $item['score'] > 0)
        ->sortByDesc('score')
        ->take($limit)
        ->values();

        return $scored->toArray();
    }

    /**
     * Get personalized service recommendations for a patient.
     */
    public function recommendServices(User $user, int $limit = 8): array
    {
        $profile = $this->getPatientProfile($user);
        $conditions = $this->getPatientConditions($user);

        $services = Service::where('is_active', true)->with('clinic:id,name')->get();

        $scored = $services->map(function ($service) use ($profile, $conditions) {
            $score = 0;
            $reasons = [];
            $warnings = [];

            // 1. Skin type match
            $suitability = $service->skin_type_suitability ?? [];
            if (!empty($suitability) && !empty($profile['skin_type'])) {
                if (in_array('all', $suitability) || in_array($profile['skin_type'], $suitability)) {
                    $score += 25;
                    $reasons[] = "Suitable for {$profile['skin_type']} skin";
                }
            }

            // 2. Condition-category match
            foreach ($conditions as $condition) {
                $recCategories = $condition->recommended_service_categories ?? [];
                if (!empty($recCategories) && $service->category && in_array(strtolower($service->category), array_map('strtolower', $recCategories))) {
                    $score += 30;
                    $reasons[] = "Recommended for {$condition->name}";
                }

                // Contraindication check
                if ($service->contraindications) {
                    $contraLower = strtolower($service->contraindications);
                    if (str_contains($contraLower, strtolower($condition->name))) {
                        $warnings[] = "May be contraindicated with {$condition->name}";
                        $score -= 40;
                    }
                }
            }

            // 3. Rating boost
            if ($service->average_rating > 0 && $service->average_rating >= 4) {
                $score += 10;
            }

            if ($service->is_featured) {
                $score += 5;
            }

            return [
                'service' => $service,
                'score' => $score,
                'reasons' => $reasons,
                'warnings' => $warnings,
            ];
        })
        ->filter(fn($item) => $item['score'] > 0)
        ->sortByDesc('score')
        ->take($limit)
        ->values();

        return $scored->toArray();
    }

    /**
     * Get recommended dermatologists based on patient conditions.
     */
    public function recommendDermatologists(User $user, int $limit = 6): array
    {
        $conditions = $this->getPatientConditions($user);
        if (empty($conditions)) {
            // No conditions — return top-rated dermatologists
            return DermatologistProfile::with(['user', 'user.clinics'])
                ->where('is_accepting_patients', true)
                ->orderByDesc('average_rating')
                ->take($limit)
                ->get()
                ->map(fn($p) => ['profile' => $p, 'score' => 0, 'reasons' => ['Top rated']])
                ->toArray();
        }

        $profiles = DermatologistProfile::with(['user', 'user.clinics'])
            ->where('is_accepting_patients', true)
            ->get();

        $scored = $profiles->map(function ($profile) use ($conditions) {
            $score = 0;
            $reasons = [];
            $raw = $profile->specialties ?? [];
            $specialties = is_array($raw) ? array_map('strtolower', $raw) : (is_string($raw) ? array_map('strtolower', json_decode($raw, true) ?: []) : []);

            foreach ($conditions as $condition) {
                $condCategory = strtolower($condition->category);
                $condName = strtolower($condition->name);

                foreach ($specialties as $specialty) {
                    if (str_contains($specialty, $condCategory) || str_contains($specialty, $condName) || str_contains($condName, $specialty)) {
                        $score += 30;
                        $reasons[] = "Specializes in {$condition->name}";
                        break;
                    }
                }
            }

            // Rating boost
            if ($profile->average_rating >= 4) {
                $score += 15;
            }
            if ($profile->years_of_experience >= 5) {
                $score += 10;
            }

            return ['profile' => $profile, 'score' => $score, 'reasons' => $reasons];
        })
        ->filter(fn($item) => $item['score'] > 0)
        ->sortByDesc('score')
        ->take($limit)
        ->values();

        return $scored->toArray();
    }

    /**
     * Get patient conditions from their diagnosis history.
     */
    private function getPatientConditions(User $user): array
    {
        // Get unique condition names from past diagnoses
        $diagnosedNames = Diagnosis::whereHas('consultation', fn($q) => $q->withoutGlobalScope('tenant')->where('patient_id', $user->id))
            ->pluck('condition_name')
            ->unique()
            ->filter()
            ->toArray();

        // Also check patient profile skin_conditions
        $patient = Patient::where('user_id', $user->id)->first();
        $profileConditions = $patient?->medical_conditions ? explode(',', $patient->medical_conditions) : [];

        $allNames = array_unique(array_merge($diagnosedNames, array_map('trim', $profileConditions)));

        if (empty($allNames)) return [];

        // Match against DSS knowledge base
        return DssSkinCondition::active()
            ->where(function ($q) use ($allNames) {
                foreach ($allNames as $name) {
                    $q->orWhere('name', 'like', "%{$name}%");
                }
            })
            ->get()
            ->all();
    }

    /**
     * Get patient profile data.
     */
    private function getPatientProfile(User $user): array
    {
        $patient = Patient::where('user_id', $user->id)->first();

        return [
            'skin_type' => $patient?->skin_type,
            'allergies' => $patient?->allergies,
            'medications' => $patient?->current_medications,
            'conditions' => $patient?->medical_conditions,
            'age' => $user->date_of_birth ? now()->diffInYears($user->date_of_birth) : null,
            'gender' => $user->gender,
        ];
    }

    /**
     * Parse comma-separated allergens into an array.
     */
    private function parseAllergens(?string $allergies): array
    {
        if (!$allergies || strtolower(trim($allergies)) === 'none') return [];
        return array_filter(array_map('trim', explode(',', $allergies)));
    }
}
