<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Appointment;
use App\Models\Consultation;
use App\Models\CrmCustomer;
use App\Models\Patient;
use App\Models\Referral;
use App\Services\CrmCustomerService;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Schema;

class CrmCustomerController extends Controller
{
    public function __construct(
        private readonly CrmCustomerService $customerService
    ) {}

    public function index(Request $request): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('view_crm_customers')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $query = CrmCustomer::with(['tags', 'user'])
            ->where('tenant_id', $user->tenant_id);

        // Dermatologists only see patients they've consulted with
        if (!$user->bypassesRbac() && $user->hasRole('dermatologist') && !$user->hasRole('owner') && !$user->hasRole('branch_manager')) {
            $patientUserIds = Consultation::withoutGlobalScope('tenant')
                ->where('dermatologist_id', $user->id)
                ->distinct()
                ->pluck('patient_id');
            $query->whereIn('user_id', $patientUserIds);
        }

        if ($request->filled('search')) {
            $query->search($request->search);
        }
        if ($request->filled('status')) {
            $query->where('status', $request->status);
        }
        if ($request->filled('segment')) {
            $query->bySegment($request->segment);
        }
        if ($request->filled('source')) {
            $query->bySource($request->source);
        }
        if ($request->filled('tag_id')) {
            $query->whereHas('tags', fn($q) => $q->where('crm_tags.id', $request->tag_id));
        }

        $sortBy = $request->get('sort_by', 'created_at');
        $sortDir = $request->get('sort_dir', 'desc');
        $query->orderBy($sortBy, $sortDir);

        $customers = $query->paginate($request->get('per_page', 15));

        return response()->json([
            'success' => true,
            'data' => $customers->items(),
            'meta' => [
                'current_page' => $customers->currentPage(),
                'last_page' => $customers->lastPage(),
                'per_page' => $customers->perPage(),
                'total' => $customers->total(),
            ],
        ]);
    }

    public function store(Request $request): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('manage_crm_customers')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $validated = $request->validate([
            'first_name' => 'required|string|max:255',
            'last_name' => 'nullable|string|max:255',
            'email' => 'nullable|email|max:255',
            'phone' => 'nullable|string|max:50',
            'source' => 'nullable|in:walk_in,online,referral,social_media,imported,other',
            'segment' => 'nullable|in:new,regular,loyal,vip',
            'status' => 'nullable|in:active,inactive,churned',
            'notes' => 'nullable|string',
            'user_id' => 'nullable|exists:users,id',
            'tag_ids' => 'nullable|array',
            'tag_ids.*' => 'exists:crm_tags,id',
        ]);

        $validated['tenant_id'] = $user->tenant_id;
        $tagIds = $validated['tag_ids'] ?? [];
        unset($validated['tag_ids']);

        $customer = CrmCustomer::create($validated);

        if (!empty($tagIds)) {
            $customer->tags()->sync($tagIds);
        }

        return response()->json([
            'success' => true,
            'data' => $customer->load(['tags', 'user']),
            'message' => 'Customer created successfully.',
        ], 201);
    }

    public function show(Request $request, int $id): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('view_crm_customers')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $customer = CrmCustomer::with(['tags', 'user', 'interactions' => fn($q) => $q->latest()->limit(10)])
            ->where('tenant_id', $user->tenant_id)
            ->findOrFail($id);

        return response()->json([
            'success' => true,
            'data' => $customer,
        ]);
    }

    public function update(Request $request, int $id): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('manage_crm_customers')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $customer = CrmCustomer::where('tenant_id', $user->tenant_id)->findOrFail($id);

        $validated = $request->validate([
            'first_name' => 'sometimes|string|max:255',
            'last_name' => 'nullable|string|max:255',
            'email' => 'nullable|email|max:255',
            'phone' => 'nullable|string|max:50',
            'source' => 'nullable|in:walk_in,online,referral,social_media,imported,other',
            'segment' => 'nullable|in:new,regular,loyal,vip',
            'status' => 'nullable|in:active,inactive,churned',
            'notes' => 'nullable|string',
            'tag_ids' => 'nullable|array',
            'tag_ids.*' => 'exists:crm_tags,id',
        ]);

        $tagIds = $validated['tag_ids'] ?? null;
        unset($validated['tag_ids']);

        $customer->update($validated);

        if ($tagIds !== null) {
            $customer->tags()->sync($tagIds);
        }

        return response()->json([
            'success' => true,
            'data' => $customer->load(['tags', 'user']),
            'message' => 'Customer updated successfully.',
        ]);
    }

    public function destroy(Request $request, int $id): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('manage_crm_customers')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $customer = CrmCustomer::where('tenant_id', $user->tenant_id)->findOrFail($id);
        $customer->delete();

        return response()->json(['success' => true, 'message' => 'Customer deleted.']);
    }

    public function timeline(Request $request, int $id): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('view_crm_interactions')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $customer = CrmCustomer::where('tenant_id', $user->tenant_id)->findOrFail($id);

        $interactions = $customer->interactions()
            ->with('user')
            ->orderByDesc('interaction_date')
            ->orderByDesc('created_at')
            ->paginate($request->get('per_page', 20));

        return response()->json([
            'success' => true,
            'data' => $interactions->items(),
            'meta' => [
                'current_page' => $interactions->currentPage(),
                'last_page' => $interactions->lastPage(),
                'per_page' => $interactions->perPage(),
                'total' => $interactions->total(),
            ],
        ]);
    }

    public function statistics(Request $request): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('view_crm_reports')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $tenantId = $user->tenant_id;
        $baseQuery = CrmCustomer::where('tenant_id', $tenantId);

        $stats = [
            'total' => (clone $baseQuery)->count(),
            'active' => (clone $baseQuery)->where('status', 'active')->count(),
            'by_segment' => (clone $baseQuery)->selectRaw('segment, count(*) as count')->groupBy('segment')->pluck('count', 'segment'),
            'by_source' => (clone $baseQuery)->selectRaw('source, count(*) as count')->groupBy('source')->pluck('count', 'source'),
            'new_this_month' => (clone $baseQuery)->where('created_at', '>=', now()->startOfMonth())->count(),
            'churned' => (clone $baseQuery)->where('status', 'churned')->count(),
            'total_lifetime_value' => (clone $baseQuery)->sum('lifetime_value'),
        ];

        return response()->json(['success' => true, 'data' => $stats]);
    }

    public function importPatients(Request $request): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('manage_crm_customers')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $imported = $this->customerService->importPatientsForTenant($user->tenant_id);

        return response()->json([
            'success' => true,
            'data' => ['imported_count' => $imported],
            'message' => "{$imported} patients imported as CRM customers.",
        ]);
    }

    /**
     * PIMS: Get aggregated medical records for a CRM customer.
     * "For Derma Eyes Only" — requires dermatologist or owner role.
     */
    public function medicalRecords(Request $request, int $customer): JsonResponse
    {
        $user = $request->user();

        // Strict RBAC: only dermatologists, owners, or super admin
        if (!$user->bypassesRbac() && !$user->hasRole('owner') && !$user->hasRole('dermatologist')) {
            return response()->json([
                'success' => false,
                'message' => 'Unauthorized. Dermatologist or owner access required.',
            ], 403);
        }

        $crmCustomer = CrmCustomer::findOrFail($customer);

        if (!$crmCustomer->user_id) {
            return response()->json([
                'success' => false,
                'message' => 'This customer is not linked to a patient account.',
            ], 404);
        }

        $patientUserId = $crmCustomer->user_id;

        // 1. Patient health profile
        $patientProfile = Patient::where('user_id', $patientUserId)->first();

        // 2. Consultations with nested diagnosis, prescription, images
        $consultations = Consultation::withoutGlobalScope('tenant')
            ->where('patient_id', $patientUserId)
            ->with([
                'dermatologist:id,name,profile_photo_path',
                'clinic:id,name',
                'diagnosis.prescription.items',
                'images',
            ])
            ->orderByDesc('created_at')
            ->get()
            ->map(function ($c) {
                return [
                    'id' => $c->id,
                    'consultation_number' => $c->consultation_number,
                    'type' => $c->type,
                    'status' => $c->status,
                    'priority' => $c->priority,
                    'chief_complaint' => $c->chief_complaint,
                    'symptoms' => $c->symptoms,
                    'duration_of_symptoms' => $c->duration_of_symptoms,
                    'previous_treatments' => $c->previous_treatments,
                    'dermatologist' => $c->dermatologist ? [
                        'id' => $c->dermatologist->id,
                        'name' => $c->dermatologist->name,
                    ] : null,
                    'clinic' => $c->clinic ? [
                        'id' => $c->clinic->id,
                        'name' => $c->clinic->name,
                    ] : null,
                    'diagnosis' => $c->diagnosis ? [
                        'condition_name' => $c->diagnosis->condition_name,
                        'severity' => $c->diagnosis->severity,
                        'description' => $c->diagnosis->description,
                        'recommendations' => $c->diagnosis->recommendations,
                        'icd_codes' => $c->diagnosis->icd_codes,
                        'follow_up_date' => $c->diagnosis->follow_up_date,
                        'prescription' => $c->diagnosis->prescription ? [
                            'id' => $c->diagnosis->prescription->id,
                            'notes' => $c->diagnosis->prescription->notes,
                            'valid_until' => $c->diagnosis->prescription->valid_until,
                            'items' => $c->diagnosis->prescription->items->map(fn($item) => [
                                'medication_name' => $item->medication_name,
                                'dosage' => $item->dosage,
                                'frequency' => $item->frequency,
                                'duration' => $item->duration,
                                'instructions' => $item->instructions,
                                'type' => $item->type,
                                'quantity' => $item->quantity,
                            ]),
                        ] : null,
                    ] : null,
                    'images' => $c->images->map(fn($img) => [
                        'id' => $img->id,
                        'image_url' => $img->image_path ? url('storage/' . $img->image_path) : null,
                        'image_type' => $img->image_type,
                        'body_part' => $img->body_part,
                        'notes' => $img->notes,
                    ]),
                    'requested_at' => $c->requested_at,
                    'started_at' => $c->started_at,
                    'completed_at' => $c->completed_at,
                    'created_at' => $c->created_at,
                ];
            });

        // 3. Referrals (both sent and received) — table may not exist yet
        $referrals = collect();
        try {
            if (\Illuminate\Support\Facades\Schema::hasTable('referrals')) {
                $referrals = Referral::withoutGlobalScope('tenant')
                    ->where('patient_id', $patientUserId)
                    ->with([
                        'referringDermatologist:id,name',
                        'referredDermatologist:id,name',
                    ])
                    ->orderByDesc('created_at')
                    ->get()
                    ->map(fn($r) => [
                        'id' => $r->id,
                        'referral_number' => $r->referral_number,
                        'reason' => $r->reason,
                        'clinical_notes' => $r->clinical_notes,
                        'status' => $r->status,
                        'urgency' => $r->urgency,
                        'referring_dermatologist' => $r->referringDermatologist ? [
                            'id' => $r->referringDermatologist->id,
                            'name' => $r->referringDermatologist->name,
                        ] : null,
                        'referred_dermatologist' => $r->referredDermatologist ? [
                            'id' => $r->referredDermatologist->id,
                            'name' => $r->referredDermatologist->name,
                        ] : null,
                        'accepted_at' => $r->accepted_at,
                        'created_at' => $r->created_at,
                    ]);
            }
        } catch (\Exception $e) {
            // Referrals table may not exist yet — skip gracefully
        }

        // 4. Appointments — table may not exist yet
        $appointments = collect();
        try {
            $appointments = Appointment::withoutGlobalScope('tenant')
                ->where('patient_id', $patientUserId)
                ->with([
                    'dermatologist:id,name',
                    'clinic:id,name',
                    'service:id,name',
                ])
                ->orderByDesc('appointment_date')
            ->get()
            ->map(fn($a) => [
                'id' => $a->id,
                'appointment_number' => $a->appointment_number,
                'appointment_date' => $a->appointment_date,
                'appointment_time' => $a->appointment_time,
                'duration_minutes' => $a->duration_minutes,
                'status' => $a->status,
                'patient_notes' => $a->patient_notes,
                'clinic_notes' => $a->clinic_notes,
                'dermatologist' => $a->dermatologist ? ['id' => $a->dermatologist->id, 'name' => $a->dermatologist->name] : null,
                'clinic' => $a->clinic ? ['id' => $a->clinic->id, 'name' => $a->clinic->name] : null,
                'service' => $a->service ? ['id' => $a->service->id, 'name' => $a->service->name] : null,
                'created_at' => $a->created_at,
            ]);
        } catch (\Exception $e) {
            // Appointments table may not exist yet — skip gracefully
        }

        // 5. Derive active prescriptions (safely handle null diagnosis)
        $activePrescriptions = $consultations
            ->filter(fn($c) => ($c['diagnosis'] ?? null) && ($c['diagnosis']['prescription'] ?? null))
            ->map(fn($c) => $c['diagnosis']['prescription'])
            ->filter(fn($p) => !$p['valid_until'] || $p['valid_until'] >= now()->toDateString())
            ->values();

        return response()->json([
            'success' => true,
            'data' => [
                'patient_profile' => $patientProfile ? [
                    'skin_type' => $patientProfile->skin_type,
                    'blood_type' => $patientProfile->blood_type,
                    'height' => $patientProfile->height,
                    'weight' => $patientProfile->weight,
                    'allergies' => $patientProfile->allergies,
                    'current_medications' => $patientProfile->current_medications,
                    'medical_conditions' => $patientProfile->medical_conditions,
                    'consent_telemedicine' => (bool) $patientProfile->consent_telemedicine,
                    'consent_data_storage' => (bool) $patientProfile->consent_data_storage,
                    'consent_image_storage' => (bool) $patientProfile->consent_image_storage,
                ] : null,
                'consultations' => $consultations,
                'referrals' => $referrals,
                'appointments' => $appointments,
                'active_prescriptions' => $activePrescriptions,
                'summary' => [
                    'total_consultations' => $consultations->count(),
                    'total_referrals' => $referrals->count(),
                    'total_appointments' => $appointments->count(),
                    'active_prescriptions_count' => $activePrescriptions->count(),
                ],
            ],
        ]);
    }
}
