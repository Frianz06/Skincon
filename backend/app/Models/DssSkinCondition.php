<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsToMany;

class DssSkinCondition extends Model
{
    use HasFactory;

    protected $table = 'dss_skin_conditions';

    protected $fillable = [
        'name',
        'slug',
        'description',
        'category',
        'common_symptoms',
        'body_areas',
        'severity_levels',
        'risk_factors',
        'icd_code',
        'recommended_product_categories',
        'recommended_service_categories',
        'skin_types_affected',
        'contraindicated_ingredients',
        'is_active',
    ];

    protected $casts = [
        'common_symptoms' => 'array',
        'body_areas' => 'array',
        'severity_levels' => 'array',
        'risk_factors' => 'array',
        'recommended_product_categories' => 'array',
        'recommended_service_categories' => 'array',
        'skin_types_affected' => 'array',
        'contraindicated_ingredients' => 'array',
        'is_active' => 'boolean',
    ];

    // ─── Relationships ──────────────────────────────────────

    public function products(): BelongsToMany
    {
        return $this->belongsToMany(Product::class, 'dss_product_conditions', 'condition_id', 'product_id')
            ->withPivot('relevance_score', 'is_contraindicated')
            ->withTimestamps();
    }

    public function services(): BelongsToMany
    {
        return $this->belongsToMany(Service::class, 'dss_service_conditions', 'condition_id', 'service_id')
            ->withPivot('relevance_score', 'is_contraindicated')
            ->withTimestamps();
    }

    // ─── Scopes ─────────────────────────────────────────────

    public function scopeActive($query)
    {
        return $query->where('is_active', true);
    }

    public function scopeByCategory($query, string $category)
    {
        return $query->where('category', $category);
    }

    /**
     * Find conditions matching a set of symptoms.
     * Returns conditions ordered by match score (number of matching symptoms).
     */
    public static function matchSymptoms(array $symptoms): array
    {
        $conditions = self::active()->get();
        $results = [];

        foreach ($conditions as $condition) {
            $conditionSymptoms = array_map('strtolower', $condition->common_symptoms ?? []);
            $inputSymptoms = array_map('strtolower', $symptoms);

            $matchCount = 0;
            $matchedSymptoms = [];

            foreach ($inputSymptoms as $symptom) {
                foreach ($conditionSymptoms as $cs) {
                    if (str_contains($cs, $symptom) || str_contains($symptom, $cs)) {
                        $matchCount++;
                        $matchedSymptoms[] = $cs;
                        break;
                    }
                }
            }

            if ($matchCount > 0) {
                $totalSymptoms = count($conditionSymptoms);
                $confidence = $totalSymptoms > 0 ? round($matchCount / $totalSymptoms, 2) : 0;

                $results[] = [
                    'condition' => $condition,
                    'matched_symptoms' => array_unique($matchedSymptoms),
                    'match_count' => $matchCount,
                    'confidence' => min($confidence, 1.0),
                ];
            }
        }

        // Sort by match count descending, then confidence
        usort($results, fn($a, $b) => $b['match_count'] <=> $a['match_count'] ?: $b['confidence'] <=> $a['confidence']);

        return $results;
    }
}
