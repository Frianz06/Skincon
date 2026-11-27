<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Consultation;
use App\Models\Diagnosis;
use App\Models\Prescription;
use App\Models\PrescriptionItem;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Storage;

class DiagnosisController extends Controller
{
    /**
     * Get diagnosis for a consultation.
     */
    public function show(Consultation $consultation): JsonResponse
    {
        $user = auth()->user();

        // Verify user has access to this consultation
        if ($consultation->patient_id !== $user->id && $consultation->dermatologist_id !== $user->id) {
            return response()->json([
                'success' => false,
                'message' => 'You do not have access to this consultation.',
            ], 403);
        }

        $diagnosis = $consultation->diagnosis()->with(['prescription.items.product', 'dermatologist'])->first();

        // The printed prescription needs the prescriber's verified PRC number.
        // It lives on the approved credential submission, not on the user row.
        if ($diagnosis?->dermatologist) {
            $prescriber = $diagnosis->dermatologist;
            $prescriber->setAttribute('prc_license_number', $prescriber->approvedPrcLicenseNumber());

            $signature = $prescriber->approvedSignaturePath();
            $prescriber->setAttribute(
                'signature_url',
                $signature ? Storage::disk('public')->url($signature) : null
            );
        }

        return response()->json([
            'success' => true,
            'data' => $diagnosis,
        ]);
    }

    /**
     * Create or update diagnosis for a consultation.
     */
    public function store(Request $request, Consultation $consultation): JsonResponse
    {
        $user = auth()->user();

        // Only dermatologist can create diagnosis
        if ($consultation->dermatologist_id !== $user->id) {
            return response()->json([
                'success' => false,
                'message' => 'Only the assigned dermatologist can create a diagnosis.',
            ], 403);
        }

        // Consultation must be in progress or completed
        if (!in_array($consultation->status, ['in_progress', 'completed'])) {
            return response()->json([
                'success' => false,
                'message' => 'Consultation must be in progress to add a diagnosis.',
            ], 422);
        }

        $validated = $request->validate([
            'condition_name' => 'required|string|max:255',
            'severity' => 'required|in:mild,moderate,severe,critical',
            'description' => 'nullable|string',
            'recommendations' => 'nullable|string',
            'follow_up_date' => 'nullable|date|after:today',
            'icd_codes' => 'nullable|array',
            'icd_codes.*' => 'string|max:20',
        ]);

        $diagnosis = $consultation->diagnosis()->updateOrCreate(
            ['consultation_id' => $consultation->id],
            [
                'dermatologist_id' => $user->id,
                ...$validated,
            ]
        );

        return response()->json([
            'success' => true,
            'message' => 'Diagnosis saved successfully.',
            'data' => $diagnosis->fresh(['prescription.items.product', 'dermatologist']),
        ]);
    }

    /**
     * Update an existing diagnosis.
     */
    public function update(Request $request, Diagnosis $diagnosis): JsonResponse
    {
        $user = auth()->user();

        // Only the dermatologist who made the diagnosis can update it
        if ($diagnosis->dermatologist_id !== $user->id) {
            return response()->json([
                'success' => false,
                'message' => 'Only the diagnosing dermatologist can update this diagnosis.',
            ], 403);
        }

        $validated = $request->validate([
            'condition_name' => 'sometimes|required|string|max:255',
            'severity' => 'sometimes|required|in:mild,moderate,severe,critical',
            'description' => 'nullable|string',
            'recommendations' => 'nullable|string',
            'follow_up_date' => 'nullable|date|after:today',
            'icd_codes' => 'nullable|array',
            'icd_codes.*' => 'string|max:20',
        ]);

        $diagnosis->update($validated);

        return response()->json([
            'success' => true,
            'message' => 'Diagnosis updated successfully.',
            'data' => $diagnosis->fresh(['prescription.items.product', 'dermatologist']),
        ]);
    }

    /**
     * Add prescription to a diagnosis.
     */
    public function addPrescription(Request $request, Diagnosis $diagnosis): JsonResponse
    {
        $user = auth()->user();

        // Only the dermatologist who made the diagnosis can add prescription
        if ($diagnosis->dermatologist_id !== $user->id) {
            return response()->json([
                'success' => false,
                'message' => 'Only the diagnosing dermatologist can add a prescription.',
            ], 403);
        }

        $validated = $request->validate([
            'notes' => 'nullable|string',
            'valid_until' => 'nullable|date|after:today',
            'items' => 'required|array|min:1',
            'items.*.medication_name' => 'required|string|max:255',
            'items.*.dosage' => 'nullable|string|max:100',
            'items.*.frequency' => 'nullable|string|max:100',
            'items.*.duration' => 'nullable|string|max:100',
            'items.*.instructions' => 'nullable|string',
            'items.*.type' => 'nullable|in:oral,topical,injectable,other',
            'items.*.product_id' => 'nullable|exists:products,id',
            'items.*.quantity' => 'nullable|integer|min:1',
        ]);

        DB::transaction(function () use ($diagnosis, $validated) {
            // Delete existing prescription if any
            if ($diagnosis->prescription) {
                $diagnosis->prescription->items()->delete();
                $diagnosis->prescription->delete();
            }

            // Create new prescription
            $prescription = $diagnosis->prescription()->create([
                'notes' => $validated['notes'] ?? null,
                'valid_until' => $validated['valid_until'] ?? null,
            ]);

            // Create prescription items
            foreach ($validated['items'] as $index => $item) {
                $prescription->items()->create([
                    ...$item,
                    'type' => $item['type'] ?? 'topical',
                    'order' => $index,
                ]);
            }
        });

        return response()->json([
            'success' => true,
            'message' => 'Prescription added successfully.',
            'data' => $diagnosis->fresh(['prescription.items.product', 'dermatologist']),
        ]);
    }

    /**
     * Get patient's diagnosis history.
     */
    public function patientHistory(Request $request): JsonResponse
    {
        $user = auth()->user();

        $diagnoses = Diagnosis::whereHas('consultation', function ($query) use ($user) {
            $query->withoutGlobalScope('tenant')->where('patient_id', $user->id);
        })
            ->with([
                'consultation' => function ($q) {
                    $q->withoutGlobalScope('tenant')
                      ->select('id', 'consultation_number', 'scheduled_at', 'status');
                },
                'dermatologist:id,name',
                'prescription.items',
            ])
            ->orderBy('created_at', 'desc')
            ->paginate($request->input('per_page', 15));

        return response()->json([
            'success' => true,
            'data' => $diagnoses,
        ]);
    }

    /**
     * Get dermatologist's diagnosis history.
     */
    public function dermatologistHistory(Request $request): JsonResponse
    {
        $user = auth()->user();

        $query = Diagnosis::where('dermatologist_id', $user->id)
            ->with([
                'consultation' => function ($q) {
                    $q->withoutGlobalScope('tenant')
                      ->select('id', 'consultation_number', 'scheduled_at', 'status', 'patient_id');
                },
                'consultation.patient:id,name',
                'prescription.items',
            ]);

        // Filter server-side so results cover every page, not just the current one
        if ($request->filled('severity')) {
            $query->where('severity', $request->input('severity'));
        }

        if ($request->filled('search')) {
            $search = $request->input('search');
            $query->where(function ($q) use ($search) {
                $q->where('condition_name', 'like', "%{$search}%")
                    ->orWhere('description', 'like', "%{$search}%")
                    ->orWhereHas('consultation', function ($cq) use ($search) {
                        $cq->withoutGlobalScope('tenant')
                            ->where('consultation_number', 'like', "%{$search}%")
                            ->orWhereHas('patient', fn ($pq) => $pq->where('name', 'like', "%{$search}%"));
                    });
            });
        }

        $diagnoses = $query->orderBy('created_at', 'desc')
            ->paginate($request->input('per_page', 15));

        return response()->json([
            'success' => true,
            'data' => $diagnoses,
        ]);
    }
}
