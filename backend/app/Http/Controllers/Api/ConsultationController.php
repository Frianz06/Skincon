<?php

namespace App\Http\Controllers\Api;

use App\Events\PaymentCompleted;
use App\Http\Controllers\Controller;
use App\Http\Requests\StoreConsultationRequest;
use App\Http\Requests\UpdateConsultationRequest;
use App\Models\Consultation;
use App\Models\ConsultationImage;
use App\Models\ConsultationMessage;
use App\Models\User;
use App\Notifications\ConsultationBookedNotification;
use App\Notifications\ConsultationAcceptedNotification;
use App\Notifications\ConsultationStartedNotification;
use App\Notifications\ConsultationCancelledNotification;
use App\Notifications\ConsultationCompletedNotification;
use App\Notifications\ConsultationRejectedNotification;
use App\Notifications\PaymentConfirmedNotification;
use Carbon\Carbon;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Cache;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Facades\Storage;

class ConsultationController extends Controller
{
    /**
     * Display a listing of consultations.
     */
    public function index(Request $request)
    {
        $user = $request->user();
        $perPage = $request->query('per_page', 15);
        $status = $request->query('status');
        $search = $request->query('search');

        $query = Consultation::with(['patient', 'dermatologist', 'clinic', 'images']);

        // Filter by user role
        if ($user->hasRole('patient')) {
            // Patients see their own consultations regardless of tenant
            $query->withoutGlobalScope('tenant')->forPatient($user->id);
        } elseif ($user->hasRole('dermatologist')) {
            // Dermatologists see consultations assigned to them regardless of tenant
            $query->withoutGlobalScope('tenant')->forDermatologist($user->id);
        } elseif ($user->hasRole('owner')) {
            // Owner can only see consultations for their clinic, and only if they are
            // verified medical staff — consultation records contain patient medical data.
            $ownedClinic = $user->ownedClinic;
            if ($ownedClinic && $user->isVerifiedMedicalStaff()) {
                $query->where('clinic_id', $ownedClinic->id);
            } else {
                $query->whereRaw('1 = 0');
            }
        } elseif ($user->hasRole('staff')) {
            // Staff can only see consultations for their invited clinic
            $invitedClinic = $user->invitedClinic;
            if ($invitedClinic) {
                $query->where('clinic_id', $invitedClinic->id);
            } else {
                $query->whereRaw('1 = 0');
            }
        } elseif ($user->hasRole('branch_manager')) {
            // Branch managers see their clinics' consultations only if they are
            // verified medical staff — consultation records contain patient medical data.
            $clinicIds = $user->clinics()->pluck('clinics.id');
            if ($clinicIds->isNotEmpty() && $user->isVerifiedMedicalStaff()) {
                $query->whereIn('clinic_id', $clinicIds);
            } else {
                $query->whereRaw('1 = 0');
            }
        }
        // Super admin sees all (metadata only — enforced below)

        // Filter by status
        if ($status) {
            $query->where('status', $status);
        }

        // Filter by date range
        if ($request->filled('date_from')) {
            $query->whereDate('requested_at', '>=', $request->date_from);
        }
        if ($request->filled('date_to')) {
            $query->whereDate('requested_at', '<=', $request->date_to);
        }

        // Search
        if ($search) {
            $query->where(function ($q) use ($search) {
                $q->where('consultation_number', 'like', "%{$search}%")
                    ->orWhere('chief_complaint', 'like', "%{$search}%")
                    ->orWhereHas('patient', function ($q) use ($search) {
                        $q->where('name', 'like', "%{$search}%");
                    });
            });
        }

        $consultations = $query->orderBy('requested_at', 'desc')->paginate($perPage);

        // Super admin sees metadata only — no medical details or patient info
        if ($user->hasRole('platform_admin') && !$user->hasRole(['owner', 'dermatologist', 'branch_manager'])) {
            $metadataOnly = collect($consultations->items())->map(function ($c) {
                return [
                    'id' => $c->id,
                    'consultation_number' => $c->consultation_number,
                    'status' => $c->status,
                    'type' => $c->type,
                    'clinic' => $c->clinic ? ['id' => $c->clinic->id, 'name' => $c->clinic->name] : null,
                    'requested_at' => $c->requested_at,
                    'started_at' => $c->started_at,
                    'completed_at' => $c->completed_at,
                    'created_at' => $c->created_at,
                ];
            });

            return response()->json([
                'success' => true,
                'data' => $metadataOnly,
                'meta' => [
                    'current_page' => $consultations->currentPage(),
                    'last_page' => $consultations->lastPage(),
                    'per_page' => $consultations->perPage(),
                    'total' => $consultations->total(),
                ],
            ]);
        }

        return response()->json([
            'success' => true,
            'data' => $consultations->items(),
            'meta' => [
                'current_page' => $consultations->currentPage(),
                'last_page' => $consultations->lastPage(),
                'per_page' => $consultations->perPage(),
                'total' => $consultations->total(),
            ],
        ]);
    }

    /**
     * Get dermatologist's consultations.
     */
    public function dermatologistIndex(Request $request): JsonResponse
    {
        $user = $request->user();

        $isDerma = $user->hasRole('dermatologist') || ($user->is_also_dermatologist && $user->dermatologist_status === 'approved');
        if (!$isDerma) {
            return response()->json([
                'success' => false,
                'message' => 'Unauthorized.',
            ], 403);
        }

        if (!$user->bypassesRbac() && !$user->canActAsDermatologist()) {
            return response()->json([
                'success' => false,
                'message' => 'Your dermatologist credentials have not been approved yet.',
            ], 403);
        }

        $perPage = $request->query('per_page', 15);
        $status = $request->query('status');

        $query = Consultation::withoutGlobalScope('tenant')
            ->with(['patient', 'clinic', 'images'])
            ->where('dermatologist_id', $user->id);

        if ($status) {
            $query->where('status', $status);
        }

        // Order by scheduled date for upcoming, created date for others
        $query->orderByRaw('COALESCE(scheduled_at, created_at) DESC');

        $consultations = $query->paginate($perPage);

        return response()->json([
            'success' => true,
            'data' => $consultations->items(),
            'meta' => [
                'current_page' => $consultations->currentPage(),
                'last_page' => $consultations->lastPage(),
                'per_page' => $consultations->perPage(),
                'total' => $consultations->total(),
            ],
        ]);
    }

    /**
     * Store a newly created consultation.
     * Supports both scheduled and instant consultations.
     */
    public function store(StoreConsultationRequest $request)
    {
        try {
            $user = $request->user();

            Log::info('Creating consultation', [
                'user_id' => $user->id,
                'all_input' => $request->except(['images']),
            ]);

            // If dermatologist_id is provided, this is a scheduled booking
            $dermatologistId = $request->input('dermatologist_id');
            $scheduledAt = $request->input('scheduled_at');

            // Enforce the clinic's minimum advance booking window
            if ($scheduledAt) {
                $policyClinic = $request->input('clinic_id')
                    ? \App\Models\Clinic::find($request->input('clinic_id'))
                    : null;
                $bookingPolicy = app(\App\Services\BookingPolicyService::class);

                if (!$bookingPolicy->isBookable($policyClinic, Carbon::parse($scheduledAt))) {
                    $hours = $bookingPolicy->minAdvanceHours($policyClinic);
                    return response()->json([
                        'success' => false,
                        'message' => "Consultations must be scheduled at least {$hours} hour(s) in advance.",
                    ], 422);
                }
            }

            // Validate dermatologist if provided
            $dermatologist = null;
            if ($dermatologistId) {
                // The frontend sends DermatologistProfile.id (from listing/detail pages).
                // Try to resolve from profile table first, then fall back to user_id
                // only if no profile was found (i.e., the ID came from an internal flow).
                $profile = \App\Models\DermatologistProfile::find($dermatologistId);
                if ($profile) {
                    // Profile found — resolve the user from profile.user_id
                    $dermatologist = User::where('id', $profile->user_id)->first();
                    if ($dermatologist) {
                        $dermatologistId = $dermatologist->id;
                    }
                } else {
                    // No profile with this ID — treat as a user_id (internal flows)
                    $dermatologist = User::where('id', $request->input('dermatologist_id'))
                        ->first();
                    if ($dermatologist) {
                        $dermatologistId = $dermatologist->id;
                    }
                }

                $isVerifiedDermatologist = $dermatologist && (
                    $dermatologist->hasRole('dermatologist') ||
                    ($dermatologist->is_also_dermatologist && $dermatologist->dermatologist_status === 'approved')
                );
                if (!$isVerifiedDermatologist) {
                    return response()->json([
                        'success' => false,
                        'message' => 'Dermatologist not found or not approved',
                    ], 404);
                }

                // If scheduled, verify slot is available
                if ($scheduledAt) {
                    $scheduledTime = Carbon::parse($scheduledAt);

                    // "Is this dermatologist already busy?" spans tenants — a
                    // patient in tenant A must not be able to book a slot that a
                    // patient in tenant B already holds, so the tenant global
                    // scope is dropped for this check.
                    $existingBooking = Consultation::withoutGlobalScope('tenant')
                        ->where('dermatologist_id', $dermatologistId)
                        ->whereDate('scheduled_at', $scheduledTime->toDateString())
                        ->whereTime('scheduled_at', $scheduledTime->format('H:i:s'))
                        ->whereNotIn('status', ['cancelled'])
                        ->exists();

                    if ($existingBooking) {
                        return response()->json([
                            'success' => false,
                            'message' => 'This time slot is no longer available.',
                        ], 422);
                    }
                }
            }

            // Get clinic from dermatologist if selected
            $clinicId = $request->input('clinic_id');
            if ($dermatologist && !$clinicId) {
                $clinic = $dermatologist->clinics()->first();
                $clinicId = $clinic?->id;
            }

            // Get consultation fee
            $consultationFee = 0;
            if ($dermatologist && $dermatologist->dermatologistProfile) {
                $consultationFee = $dermatologist->dermatologistProfile->consultation_fee ?? 0;
            }

            // Resolve tenant_id from the clinic (so dermatologists in that clinic's tenant can see it)
            $tenantId = null;
            if ($clinicId) {
                $clinic = \App\Models\Clinic::find($clinicId);
                $tenantId = $clinic?->tenant_id;
            }

            // Determine patient_id: allow admin/owner to specify, otherwise use current user
            $patientId = $user->id;
            if ($request->filled('patient_id') && ($user->bypassesRbac() || $user->hasAnyRole(['owner', 'clinic_admin']))) {
                $patientId = $request->input('patient_id');
            }

            // Create consultation
            $consultation = Consultation::create([
                'tenant_id' => $tenantId,
                'patient_id' => $patientId,
                'dermatologist_id' => $dermatologistId,
                'type' => $request->input('type', 'online_chat'),
                'status' => 'pending',
                'priority' => $request->input('priority', 'normal'),
                'chief_complaint' => $request->input('chief_complaint'),
                'symptoms' => $request->input('symptoms'),
                'duration_of_symptoms' => $request->input('duration_of_symptoms'),
                'previous_treatments' => $request->input('previous_treatments'),
                'allergies' => $request->input('allergies'),
                'medications' => $request->input('medications'),
                'clinic_id' => $clinicId,
                'scheduled_at' => $scheduledAt,
                'consultation_fee' => $consultationFee,
                'is_paid' => false,
            ]);

            // Handle image uploads
            if ($request->hasFile('images')) {
                $images = $request->file('images');
                $metadata = $request->input('images_metadata', []);

                foreach ($images as $index => $image) {
                    $path = $image->store('consultations/images', 'public');

                    $imageMetadata = [
                        'width' => getimagesize($image)[0] ?? null,
                        'height' => getimagesize($image)[1] ?? null,
                        'size_bytes' => $image->getSize(),
                        'mime_type' => $image->getMimeType(),
                    ];

                    ConsultationImage::create([
                        'consultation_id' => $consultation->id,
                        'image_path' => $path,
                        'image_metadata' => $imageMetadata,
                        'body_part' => $metadata[$index]['body_part'] ?? null,
                        'angle' => $metadata[$index]['angle'] ?? null,
                        'notes' => $metadata[$index]['notes'] ?? null,
                        'order' => $index,
                    ]);
                }
            }

            // Create initial system message so the chat area has content for the dermatologist
            $durationLabels = [
                'less_than_week' => 'Less than a week',
                '1_2_weeks' => '1-2 weeks',
                '1_month' => 'About a month',
                '1_3_months' => '1-3 months',
                '3_6_months' => '3-6 months',
                'more_than_6_months' => 'More than 6 months',
            ];

            $parts = ["New consultation request from {$user->name}"];
            if ($consultation->chief_complaint) {
                $parts[] = "Chief Complaint: {$consultation->chief_complaint}";
            }
            if ($consultation->duration_of_symptoms) {
                $duration = $durationLabels[$consultation->duration_of_symptoms] ?? $consultation->duration_of_symptoms;
                $parts[] = "Duration: {$duration}";
            }
            if ($consultation->allergies && $consultation->allergies !== 'None') {
                $parts[] = "Allergies: {$consultation->allergies}";
            }
            if ($consultation->medications) {
                $parts[] = "Medications: {$consultation->medications}";
            }

            ConsultationMessage::createSystemMessage($consultation->id, implode("\n", $parts));

            // If dermatologist is pre-selected and paid later, don't auto-assign
            // Otherwise, auto-assign to available dermatologist
            if (!$dermatologistId) {
                $this->autoAssignDermatologist($consultation);
            } else {
                // Notify the selected dermatologist about the new booking
                $dermatologist->notify(new ConsultationBookedNotification($consultation));
            }

            $consultation->load(['patient', 'dermatologist', 'clinic', 'images']);

            $message = $scheduledAt
                ? 'Consultation booked. Please proceed to payment.'
                : 'Consultation created successfully.';

            return response()->json([
                'success' => true,
                'data' => $consultation,
                'message' => $message,
            ], 201);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to create consultation.',
                'error' => $e->getMessage(),
            ], 500);
        }
    }

    /**
     * Display the specified consultation.
     */
    public function show(Request $request, Consultation $consultation)
    {
        $user = $request->user();

        // Authorization check
        if (!$this->canViewConsultation($user, $consultation)) {
            return response()->json([
                'success' => false,
                'message' => 'Unauthorized.',
            ], 403);
        }

        $consultation->load(['patient', 'dermatologist', 'clinic', 'images']);

        // Lazy evaluation: auto-set started_at when scheduled time arrives
        if ($consultation->status === 'in_progress'
            && !$consultation->started_at
            && $consultation->scheduled_at
            && $consultation->scheduled_at->isPast()) {
            // Atomic update to prevent race condition
            $updated = Consultation::where('id', $consultation->id)
                ->whereNull('started_at')
                ->update(['started_at' => now()]);

            if ($updated) {
                $consultation->refresh();
                ConsultationMessage::createSystemMessage(
                    $consultation->id,
                    'Your scheduled time has arrived. The chat is now open!'
                );
            }
        }

        // Include chat message images in the images collection
        $chatImages = $consultation->messages()
            ->where('message_type', 'image')
            ->whereNotNull('image_path')
            ->get()
            ->map(function ($msg) {
                return [
                    'id' => 'msg_' . $msg->id,
                    'consultation_id' => $msg->consultation_id,
                    'image_path' => $msg->image_path,
                    'image_type' => 'chat',
                    'notes' => $msg->sender_type === 'patient' ? 'Sent by patient' : 'Sent by dermatologist',
                    'created_at' => $msg->created_at,
                    'updated_at' => $msg->updated_at,
                ];
            });

        $consultationData = $consultation->toArray();
        $consultationData['all_images'] = collect($consultationData['images'] ?? [])
            ->merge($chatImages)
            ->sortBy('created_at')
            ->values()
            ->all();

        return response()->json([
            'success' => true,
            'data' => $consultationData,
        ]);
    }

    /**
     * Update the specified consultation.
     */
    public function update(UpdateConsultationRequest $request, Consultation $consultation)
    {
        $user = $request->user();

        // Authorization check
        if (!$this->canUpdateConsultation($user, $consultation)) {
            return response()->json([
                'success' => false,
                'message' => 'Unauthorized.',
            ], 403);
        }

        try {
            $consultation->update($request->validated());

            // Handle status-specific updates
            if ($request->has('status')) {
                $this->handleStatusChange($consultation, $request->input('status'));
            }

            $consultation->load(['patient', 'dermatologist', 'clinic', 'images']);

            return response()->json([
                'success' => true,
                'data' => $consultation,
                'message' => 'Consultation updated successfully.',
            ]);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to update consultation.',
                'error' => $e->getMessage(),
            ], 500);
        }
    }

    /**
     * Remove the specified consultation.
     */
    public function destroy(Request $request, Consultation $consultation)
    {
        $user = $request->user();

        // Only the patient who created it can delete — platform_admin must NOT delete medical records
        if ($consultation->patient_id !== $user->id) {
            return response()->json([
                'success' => false,
                'message' => 'Only the patient can delete their own consultation.',
            ], 403);
        }

        // Can only delete pending consultations
        if (!$consultation->isPending()) {
            return response()->json([
                'success' => false,
                'message' => 'Cannot delete consultation that is already assigned or in progress.',
            ], 400);
        }

        try {
            // Delete associated images from storage
            foreach ($consultation->images as $image) {
                Storage::disk('public')->delete($image->image_path);
            }

            $consultation->delete();

            return response()->json([
                'success' => true,
                'message' => 'Consultation deleted successfully.',
            ]);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to delete consultation.',
                'error' => $e->getMessage(),
            ], 500);
        }
    }

    /**
     * Assign consultation to dermatologist (Accept).
     * Dermatologist accepts the booking - patient then needs to pay.
     */
    public function assign(Request $request, Consultation $consultation)
    {
        $user = $request->user();

        // Check if consultation is already assigned
        if ($consultation->status !== 'pending') {
            return response()->json([
                'success' => false,
                'message' => 'Consultation is no longer pending.',
            ], 422);
        }

        // Determine which dermatologist to assign
        $dermatologistId = $request->input('dermatologist_id');

        // If no dermatologist_id provided, use the pre-selected one from the consultation
        // or the current authenticated user if they are a dermatologist
        if (!$dermatologistId) {
            if ($consultation->dermatologist_id) {
                // Use pre-selected dermatologist
                $dermatologistId = $consultation->dermatologist_id;
            } elseif ($user->hasRole('dermatologist')) {
                // Use current user if they are a dermatologist
                $dermatologistId = $user->id;
            }
        }

        if (!$dermatologistId) {
            return response()->json([
                'success' => false,
                'message' => 'No dermatologist specified.',
            ], 400);
        }

        $dermatologist = User::find($dermatologistId);

        $isDerma = $dermatologist && (
            $dermatologist->hasRole('dermatologist') ||
            ($dermatologist->is_also_dermatologist && $dermatologist->dermatologist_status === 'approved')
        );
        if (!$isDerma) {
            return response()->json([
                'success' => false,
                'message' => 'Selected user is not a dermatologist.',
            ], 400);
        }

        // For pre-selected consultations, verify the accepting user is the assigned dermatologist
        if ($consultation->dermatologist_id && $consultation->dermatologist_id !== $user->id) {
            return response()->json([
                'success' => false,
                'message' => 'Only the assigned dermatologist can accept this consultation.',
            ], 403);
        }

        $consultation->assignToDermatologist($dermatologist->id);

        // Create system message
        ConsultationMessage::createSystemMessage(
            $consultation->id,
            'Dermatologist has accepted your booking. Please proceed with payment to start the conversation.'
        );

        // Notify patient that consultation was accepted
        $consultation->patient->notify(new ConsultationAcceptedNotification($consultation));

        return response()->json([
            'success' => true,
            'data' => $consultation->load(['patient', 'dermatologist', 'clinic']),
            'message' => 'Consultation accepted. Awaiting patient payment.',
        ]);
    }

    /**
     * Reject consultation (dermatologist declines).
     * Can reject unpaid consultations or decline for other reasons.
     */
    public function reject(Request $request, Consultation $consultation): JsonResponse
    {
        $user = $request->user();

        $request->validate([
            'reason' => 'required|string|max:500',
        ]);

        // Check if consultation is still pending
        if ($consultation->status !== 'pending') {
            return response()->json([
                'success' => false,
                'message' => 'Can only reject pending consultations.',
            ], 422);
        }

        // Only the assigned dermatologist or any dermatologist (if unassigned) can reject
        if ($consultation->dermatologist_id && $consultation->dermatologist_id !== $user->id) {
            return response()->json([
                'success' => false,
                'message' => 'Unauthorized.',
            ], 403);
        }

        $consultation->cancel($request->input('reason'));

        // Create system message
        ConsultationMessage::createSystemMessage(
            $consultation->id,
            'Consultation was declined by the dermatologist: ' . $request->input('reason')
        );

        // Notify patient that consultation was rejected
        if ($consultation->patient) {
            $consultation->patient->notify(new ConsultationRejectedNotification($consultation));
        }

        return response()->json([
            'success' => true,
            'data' => $consultation,
            'message' => 'Consultation rejected.',
        ]);
    }

    /**
     * Start consultation (dermatologist).
     */
    public function start(Request $request, Consultation $consultation)
    {
        $user = $request->user();

        if ($consultation->dermatologist_id !== $user->id) {
            return response()->json([
                'success' => false,
                'message' => 'Unauthorized.',
            ], 403);
        }

        $consultation->start();

        // Notify patient that consultation has started
        $consultation->patient->notify(new ConsultationStartedNotification($consultation));

        return response()->json([
            'success' => true,
            'data' => $consultation,
            'message' => 'Consultation started.',
        ]);
    }

    /**
     * Complete consultation (dermatologist).
     * Can only complete after the scheduled date has passed.
     */
    public function complete(Request $request, Consultation $consultation)
    {
        $user = $request->user();

        if ($consultation->dermatologist_id !== $user->id) {
            return response()->json([
                'success' => false,
                'message' => 'Unauthorized.',
            ], 403);
        }

        // Must be in_progress (chat active) to complete
        if ($consultation->status !== 'in_progress') {
            return response()->json([
                'success' => false,
                'message' => 'Consultation must be active (in progress) to complete.',
            ], 422);
        }

        // Can only complete after scheduled date has passed
        if ($consultation->scheduled_at && $consultation->scheduled_at->isFuture()) {
            $scheduledDate = $consultation->scheduled_at->format('F j, Y');
            return response()->json([
                'success' => false,
                'message' => "Cannot end consultation before the scheduled date ({$scheduledDate}). You can continue the conversation until then.",
                'scheduled_at' => $consultation->scheduled_at,
            ], 422);
        }

        $consultation->complete();

        // Create system message
        ConsultationMessage::createSystemMessage(
            $consultation->id,
            'Consultation has been completed by the dermatologist.'
        );

        // Notify patient that consultation is completed
        $consultation->patient->notify(new ConsultationCompletedNotification($consultation));

        return response()->json([
            'success' => true,
            'data' => $consultation,
            'message' => 'Consultation completed.',
        ]);
    }

    /**
     * Cancel consultation.
     * Can only cancel before payment is made (PENDING or ASSIGNED without payment).
     */
    public function cancel(Request $request, Consultation $consultation)
    {
        $user = $request->user();

        $request->validate([
            'reason' => 'required|string|max:500',
        ]);

        // Check if user has access to this consultation
        if ($consultation->patient_id !== $user->id && $consultation->dermatologist_id !== $user->id) {
            return response()->json([
                'success' => false,
                'message' => 'Unauthorized.',
            ], 403);
        }

        // Cannot cancel after payment is made
        if ($consultation->is_paid) {
            return response()->json([
                'success' => false,
                'message' => 'Cannot cancel consultation after payment has been made. Please contact support for refund.',
            ], 422);
        }

        // Can only cancel pending or assigned (not paid) consultations
        if (!in_array($consultation->status, ['pending', 'assigned'])) {
            return response()->json([
                'success' => false,
                'message' => 'Consultation cannot be cancelled at this stage.',
            ], 422);
        }

        $cancelledBy = $consultation->patient_id === $user->id ? 'patient' : 'dermatologist';

        $consultation->cancel($request->input('reason'));

        // Create system message
        ConsultationMessage::createSystemMessage(
            $consultation->id,
            "Consultation was cancelled by {$cancelledBy}: " . $request->input('reason')
        );

        // Notify the opposite party
        if ($cancelledBy === 'patient' && $consultation->dermatologist) {
            $consultation->dermatologist->notify(new ConsultationCancelledNotification($consultation, 'patient'));
        } elseif ($cancelledBy === 'dermatologist' && $consultation->patient) {
            $consultation->patient->notify(new ConsultationCancelledNotification($consultation, 'dermatologist'));
        }

        return response()->json([
            'success' => true,
            'data' => $consultation,
            'message' => 'Consultation cancelled.',
        ]);
    }

    /**
     * Create a PayMongo checkout session for consultation payment.
     */
    public function createPaymentSession(Request $request, Consultation $consultation): JsonResponse
    {
        $user = $request->user();

        if ($consultation->patient_id !== $user->id) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        if ($consultation->status !== 'assigned') {
            return response()->json(['success' => false, 'message' => 'Consultation must be accepted first.'], 422);
        }

        if ($consultation->is_paid) {
            return response()->json(['success' => false, 'message' => 'Already paid.'], 422);
        }

        $validated = $request->validate([
            'payment_method' => 'required|string|in:gcash,maya,card,grab_pay',
        ]);

        $paymongoService = new \App\Services\PayMongoService();

        $frontendUrl = config('app.frontend_url', 'http://localhost:5173');

        $session = $paymongoService->createCheckoutSession([
            'amount' => (float) $consultation->consultation_fee,
            'description' => "Consultation {$consultation->consultation_number}",
            'payment_methods' => \App\Services\PayMongoService::mapPaymentMethods($validated['payment_method']),
            'success_url' => "{$frontendUrl}/my-consultations/{$consultation->id}/payment?status=success",
            'cancel_url' => "{$frontendUrl}/my-consultations/{$consultation->id}/payment?status=cancelled",
            'metadata' => [
                'consultation_id' => $consultation->id,
                'patient_id' => $user->id,
                'payment_method' => $validated['payment_method'],
            ],
            'billing' => [
                'name' => $user->name,
                'email' => $user->email,
                'phone' => $this->formatPhoneForPayMongo($user->phone_number),
            ],
        ]);

        if (!$session) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to create payment session. Please try again.',
            ], 500);
        }

        // Store the session ID on the consultation so we can verify on return
        $consultation->update([
            'payment_reference' => $session['checkout_session_id'],
        ]);

        return response()->json([
            'success' => true,
            'data' => [
                'checkout_url' => $session['checkout_url'],
                'checkout_session_id' => $session['checkout_session_id'],
            ],
            'message' => 'Redirecting to payment...',
        ]);
    }

    /**
     * Verify PayMongo checkout session and activate consultation.
     */
    public function verifyPayment(Request $request, Consultation $consultation): JsonResponse
    {
        try {
            $user = $request->user();

            if ($consultation->patient_id !== $user->id) {
                return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
            }

            if ($consultation->is_paid) {
                return response()->json([
                    'success' => true,
                    'data' => $consultation->load(['dermatologist', 'clinic']),
                    'message' => 'Payment already confirmed.',
                ]);
            }

            // Use session ID from request or from stored payment_reference
            $sessionId = $request->input('checkout_session_id') ?: $consultation->payment_reference;

            if (!$sessionId || !str_starts_with($sessionId, 'cs_')) {
                return response()->json([
                    'success' => false,
                    'message' => 'No payment session found. Please initiate payment first.',
                ], 422);
            }

            $paymongoService = new \App\Services\PayMongoService();
            $session = $paymongoService->getCheckoutSession($sessionId);

            Log::info('PayMongo verify-payment session', [
                'consultation_id' => $consultation->id,
                'session_id' => $sessionId,
                'session_response' => $session,
            ]);

            if (!$session) {
                return response()->json([
                    'success' => false,
                    'message' => 'Unable to verify payment. Please try again.',
                ], 500);
            }

            // PayMongo checkout session statuses:
            // For paid sessions, the 'payments' array will have entries
            $hasPaid = !empty($session['payments']);

            if (!$hasPaid) {
                return response()->json([
                    'success' => false,
                    'message' => 'Payment not yet completed. Please complete the payment first.',
                ], 422);
            }

            // Payment verified — activate the consultation
            $paymentMethod = $session['metadata']['payment_method'] ?? 'card';
            $paymentReference = 'PM-' . strtoupper(substr($sessionId, -12));

            $consultation->markAsPaid($paymentReference, $paymentMethod);

            // Fire commission event (non-blocking)
            try {
                if ($consultation->clinic_id) {
                    $tenant = $consultation->clinic?->tenant;
                    if ($tenant) {
                        PaymentCompleted::dispatch(
                            $tenant->id,
                            'consultation',
                            $consultation->id,
                            (float) $consultation->consultation_fee
                        );
                    }
                }
            } catch (\Exception $e) {
                Log::error('PaymentCompleted event failed: ' . $e->getMessage());
            }

            $consultation->refresh();
            $isScheduledFuture = $consultation->is_scheduled_waiting;

            ConsultationMessage::createSystemMessage(
                $consultation->id,
                $isScheduledFuture
                    ? 'Payment confirmed! Your consultation is scheduled for ' . $consultation->scheduled_at->format('M j, Y \a\t g:i A') . '. Chat will open at that time.'
                    : 'Payment confirmed! The conversation is now open. You can chat with your dermatologist.'
            );

            // Notify dermatologist (non-blocking)
            try {
                if ($consultation->dermatologist) {
                    $consultation->dermatologist->notify(new PaymentConfirmedNotification($consultation));
                }
            } catch (\Exception $e) {
                Log::error('PaymentConfirmedNotification failed: ' . $e->getMessage());
            }

            return response()->json([
                'success' => true,
                'data' => $consultation->fresh()->load(['dermatologist', 'clinic']),
                'message' => $isScheduledFuture
                    ? 'Payment confirmed. Chat will open at your scheduled time.'
                    : 'Payment confirmed. Chat is now open!',
            ]);
        } catch (\Illuminate\Validation\ValidationException $e) {
            throw $e;
        } catch (\Exception $e) {
            Log::error('verifyPayment failed', [
                'consultation_id' => $consultation->id,
                'error' => $e->getMessage(),
                'trace' => $e->getTraceAsString(),
            ]);

            return response()->json([
                'success' => false,
                'message' => 'Payment verification failed: ' . $e->getMessage(),
            ], 500);
        }
    }

    /**
     * Confirm payment and activate consultation (legacy/manual flow).
     * Patient pays AFTER dermatologist accepts - this opens the chat.
     */
    public function confirmPayment(Request $request, Consultation $consultation): JsonResponse
    {
        $user = $request->user();

        // Only patient can confirm payment
        if ($consultation->patient_id !== $user->id) {
            return response()->json([
                'success' => false,
                'message' => 'Unauthorized.',
            ], 403);
        }

        // Must be accepted by dermatologist first
        if ($consultation->status !== 'assigned') {
            return response()->json([
                'success' => false,
                'message' => 'Consultation must be accepted by the dermatologist before payment.',
            ], 422);
        }

        if ($consultation->is_paid) {
            return response()->json([
                'success' => false,
                'message' => 'Consultation is already paid.',
            ], 422);
        }

        $validated = $request->validate([
            'payment_reference' => 'nullable|string|max:255',
            'payment_method' => 'required|string|in:card,gcash,maya,grabpay,cash,bank_transfer,pay_later',
        ]);

        // For pay_later/cash, auto-generate a reference if not provided
        $paymentMethod = $validated['payment_method'];
        $paymentReference = $validated['payment_reference'] ?? null;

        if (in_array($paymentMethod, ['cash', 'pay_later'])) {
            $paymentReference = $paymentReference ?: 'PAY-LATER-' . strtoupper(substr(md5($consultation->id . now()), 0, 8));
        } elseif (!$paymentReference) {
            return response()->json([
                'success' => false,
                'message' => 'Payment reference is required for this payment method.',
            ], 422);
        }

        // Mark as paid and transition to in_progress (opens chat)
        $consultation->markAsPaid(
            $paymentReference,
            $paymentMethod
        );

        $isPayLater = in_array($paymentMethod, ['pay_later', 'cash']);

        // Fire commission event only for immediate payments (not pay-later)
        if (!$isPayLater && $consultation->clinic_id) {
            $tenant = $consultation->clinic?->tenant;
            if ($tenant) {
                PaymentCompleted::dispatch(
                    $tenant->id,
                    'consultation',
                    $consultation->id,
                    (float) $consultation->consultation_fee
                );
            }
        }

        // Create system message based on whether chat opens now or at scheduled time
        $consultation->refresh();
        $isScheduledFuture = $consultation->is_scheduled_waiting;

        if ($isPayLater) {
            $msg = $isScheduledFuture
                ? 'Pay Later selected. Your consultation is scheduled for ' . $consultation->scheduled_at->format('M j, Y \a\t g:i A') . '. Chat will open at that time. Payment will be collected during or after the consultation.'
                : 'Pay Later selected. The conversation is now open. Payment will be collected during or after the consultation.';
        } else {
            $msg = $isScheduledFuture
                ? 'Payment confirmed! Your consultation is scheduled for ' . $consultation->scheduled_at->format('M j, Y \a\t g:i A') . '. Chat will open at that time.'
                : 'Payment confirmed! The conversation is now open. You can chat with your dermatologist.';
        }

        ConsultationMessage::createSystemMessage($consultation->id, $msg);

        // Notify dermatologist about the payment
        if ($consultation->dermatologist) {
            $consultation->dermatologist->notify(new PaymentConfirmedNotification($consultation));
        }

        $consultation->load(['dermatologist', 'clinic', 'images']);

        return response()->json([
            'success' => true,
            'data' => $consultation,
            'message' => $isScheduledFuture
                ? 'Payment confirmed. Chat will open at your scheduled time.'
                : 'Payment confirmed. Chat is now open!',
        ]);
    }

    /**
     * Collect payment for a pay-later consultation (dermatologist marks as paid).
     */
    public function collectPayment(Request $request, Consultation $consultation): JsonResponse
    {
        $user = $request->user();

        // Only the assigned dermatologist (or super admin) can collect payment
        if (!$user->bypassesRbac() && $consultation->dermatologist_id !== $user->id) {
            return response()->json([
                'success' => false,
                'message' => 'Only the assigned dermatologist can collect payment.',
            ], 403);
        }

        if ($consultation->is_paid) {
            return response()->json([
                'success' => false,
                'message' => 'Payment has already been collected.',
            ], 422);
        }

        if (!in_array($consultation->payment_method, ['pay_later', 'cash'])) {
            return response()->json([
                'success' => false,
                'message' => 'This consultation does not use pay-later.',
            ], 422);
        }

        $validated = $request->validate([
            'payment_reference' => 'nullable|string|max:255',
        ]);

        $consultation->collectPayment($validated['payment_reference'] ?? null);

        // Fire commission event
        if ($consultation->clinic_id) {
            $tenant = $consultation->clinic?->tenant;
            if ($tenant) {
                PaymentCompleted::dispatch(
                    $tenant->id,
                    'consultation',
                    $consultation->id,
                    (float) $consultation->consultation_fee
                );
            }
        }

        ConsultationMessage::createSystemMessage(
            $consultation->id,
            'Payment has been collected. Thank you!'
        );

        return response()->json([
            'success' => true,
            'data' => $consultation->fresh(['dermatologist', 'clinic']),
            'message' => 'Payment collected successfully.',
        ]);
    }

    /**
     * Close/End consultation chat (dermatologist only).
     * Can only close after the scheduled date has passed.
     */
    public function close(Request $request, Consultation $consultation): JsonResponse
    {
        $user = $request->user();

        // Only dermatologist can close
        if ($consultation->dermatologist_id !== $user->id) {
            return response()->json([
                'success' => false,
                'message' => 'Only the dermatologist can close the consultation.',
            ], 403);
        }

        if ($consultation->status !== 'in_progress') {
            return response()->json([
                'success' => false,
                'message' => 'Consultation must be active (in progress) to close.',
            ], 422);
        }

        // Can only close after scheduled date has passed
        if ($consultation->scheduled_at && $consultation->scheduled_at->isFuture()) {
            $scheduledDate = $consultation->scheduled_at->format('F j, Y');
            return response()->json([
                'success' => false,
                'message' => "Cannot close consultation before the scheduled date ({$scheduledDate}). The conversation remains open until then.",
                'scheduled_at' => $consultation->scheduled_at,
            ], 422);
        }

        $consultation->close('dermatologist');

        // Create system message
        ConsultationMessage::createSystemMessage(
            $consultation->id,
            'Dermatologist has closed this consultation.'
        );

        return response()->json([
            'success' => true,
            'data' => $consultation,
            'message' => 'Consultation closed.',
        ]);
    }

    /**
     * Reschedule a consultation to a new date/time (dermatologist only).
     */
    public function reschedule(Request $request, Consultation $consultation): JsonResponse
    {
        $user = $request->user();

        if ($consultation->dermatologist_id !== $user->id && !$user->bypassesRbac()) {
            return response()->json([
                'success' => false,
                'message' => 'Unauthorized.',
            ], 403);
        }

        // Can only reschedule before chat has opened
        if ($consultation->is_chat_open) {
            return response()->json([
                'success' => false,
                'message' => 'Cannot reschedule after the consultation chat has started.',
            ], 422);
        }

        if (!in_array($consultation->status, ['assigned', 'in_progress'])) {
            return response()->json([
                'success' => false,
                'message' => 'Consultation cannot be rescheduled at this stage.',
            ], 422);
        }

        $validated = $request->validate([
            'scheduled_at' => 'required|date|after:now',
            'reason' => 'nullable|string|max:500',
        ]);

        $newScheduledAt = Carbon::parse($validated['scheduled_at']);

        // Enforce the clinic's minimum advance booking window
        $bookingPolicy = app(\App\Services\BookingPolicyService::class);
        if (!$bookingPolicy->isBookable($consultation->clinic, $newScheduledAt)) {
            $hours = $bookingPolicy->minAdvanceHours($consultation->clinic);
            return response()->json([
                'success' => false,
                'message' => "Consultations must be scheduled at least {$hours} hour(s) in advance.",
            ], 422);
        }

        // Validate the new time is within dermatologist's schedule
        $dayOfWeek = $newScheduledAt->dayOfWeek;
        $schedule = \App\Models\DermatologistSchedule::where('dermatologist_id', $user->id)
            ->where('day_of_week', $dayOfWeek)
            ->where('is_active', true)
            ->first();

        if (!$schedule) {
            return response()->json([
                'success' => false,
                'message' => 'You do not have an active schedule on ' . $newScheduledAt->format('l') . '.',
            ], 422);
        }

        $newTime = $newScheduledAt->format('H:i:s');
        if ($newTime < $schedule->start_time || $newTime >= $schedule->end_time) {
            return response()->json([
                'success' => false,
                'message' => 'The selected time is outside your schedule hours.',
            ], 422);
        }

        // Check slot not already taken (across tenants — see store())
        $existingBooking = Consultation::withoutGlobalScope('tenant')
            ->where('dermatologist_id', $user->id)
            ->where('id', '!=', $consultation->id)
            ->whereDate('scheduled_at', $newScheduledAt->toDateString())
            ->whereTime('scheduled_at', $newScheduledAt->format('H:i:s'))
            ->whereNotIn('status', ['cancelled'])
            ->exists();

        if ($existingBooking) {
            return response()->json([
                'success' => false,
                'message' => 'This time slot is already booked.',
            ], 422);
        }

        $consultation->reschedule($newScheduledAt, $validated['reason'] ?? null);

        // Notify patient
        if ($consultation->patient) {
            $consultation->patient->notify(
                new \App\Notifications\ConsultationRescheduledNotification($consultation)
            );
        }

        return response()->json([
            'success' => true,
            'data' => $consultation->fresh()->load(['dermatologist', 'clinic']),
            'message' => 'Consultation rescheduled to ' . $newScheduledAt->format('M j, Y g:i A'),
        ]);
    }

    /**
     * Reopen a completed consultation (dermatologist only).
     * Allows dermatologist to reopen if they forgot something.
     */
    public function reopen(Request $request, Consultation $consultation): JsonResponse
    {
        $user = $request->user();

        // Only dermatologist can reopen
        if ($consultation->dermatologist_id !== $user->id) {
            return response()->json([
                'success' => false,
                'message' => 'Only the dermatologist can reopen the consultation.',
            ], 403);
        }

        if ($consultation->status !== 'completed') {
            return response()->json([
                'success' => false,
                'message' => 'Only completed consultations can be reopened.',
            ], 422);
        }

        // Must be paid to reopen
        if (!$consultation->is_paid) {
            return response()->json([
                'success' => false,
                'message' => 'Cannot reopen unpaid consultation.',
            ], 422);
        }

        $consultation->reopen();

        // Create system message
        ConsultationMessage::createSystemMessage(
            $consultation->id,
            'Dermatologist has reopened this consultation. Chat is now active again.'
        );

        return response()->json([
            'success' => true,
            'data' => $consultation,
            'message' => 'Consultation reopened. Chat is now active.',
        ]);
    }

    /**
     * Rate consultation (Patient only, after completion).
     */
    public function rate(Request $request, Consultation $consultation): JsonResponse
    {
        $user = $request->user();

        if ($consultation->patient_id !== $user->id) {
            return response()->json([
                'success' => false,
                'message' => 'Unauthorized.',
            ], 403);
        }

        if ($consultation->status !== 'completed') {
            return response()->json([
                'success' => false,
                'message' => 'Can only rate completed consultations.',
            ], 422);
        }

        if ($consultation->rating) {
            return response()->json([
                'success' => false,
                'message' => 'Consultation already rated.',
            ], 422);
        }

        $validated = $request->validate([
            'rating' => 'required|integer|between:1,5',
            'review' => 'nullable|string|max:1000',
        ]);

        $consultation->update([
            'rating' => $validated['rating'],
            'review' => $validated['review'] ?? null,
            'reviewed_at' => now(),
        ]);

        // Auto-update dermatologist's average rating
        if ($consultation->dermatologist_id) {
            $avg = Consultation::withoutGlobalScope('tenant')
                ->where('dermatologist_id', $consultation->dermatologist_id)
                ->whereNotNull('rating')->avg('rating');
            $count = Consultation::withoutGlobalScope('tenant')
                ->where('dermatologist_id', $consultation->dermatologist_id)
                ->whereNotNull('rating')->count();

            \App\Models\DermatologistProfile::where('user_id', $consultation->dermatologist_id)
                ->update([
                    'average_rating' => round($avg, 2),
                    'total_reviews' => $count,
                ]);
        }

        return response()->json([
            'success' => true,
            'data' => $consultation,
            'message' => 'Thank you for your feedback!',
        ]);
    }

    /**
     * Get active consultations count (for dashboard).
     */
    public function activeCount(Request $request): JsonResponse
    {
        $user = $request->user();

        if ($user->hasRole('dermatologist')) {
            $count = Consultation::where('dermatologist_id', $user->id)
                ->whereIn('status', ['assigned', 'in_progress'])
                ->count();
        } else {
            $count = Consultation::where('patient_id', $user->id)
                ->whereIn('status', ['pending', 'assigned', 'in_progress'])
                ->count();
        }

        return response()->json([
            'success' => true,
            'data' => ['count' => $count],
        ]);
    }

    /**
     * Get count of new (unseen) consultations since the user last viewed the consultations page.
     */
    public function newCount(Request $request): JsonResponse
    {
        $user = $request->user();
        $cacheKey = "user:{$user->id}:consultations_last_seen_at";
        $lastSeen = Cache::get($cacheKey);

        $query = Consultation::query();

        if ($user->hasRole('dermatologist') || ($user->is_also_dermatologist ?? false)) {
            $query->withoutGlobalScope('tenant')->where('dermatologist_id', $user->id);
        } elseif ($user->hasRole('owner')) {
            $ownedClinic = $user->ownedClinic;
            if ($ownedClinic) {
                $query->where('clinic_id', $ownedClinic->id);
            } else {
                return response()->json(['success' => true, 'data' => ['count' => 0]]);
            }
        } elseif ($user->hasRole('branch_manager')) {
            $clinicIds = $user->clinics()->pluck('clinics.id');
            if ($clinicIds->isNotEmpty()) {
                $query->whereIn('clinic_id', $clinicIds);
            } else {
                return response()->json(['success' => true, 'data' => ['count' => 0]]);
            }
        } else {
            return response()->json(['success' => true, 'data' => ['count' => 0]]);
        }

        if ($lastSeen) {
            $query->where('created_at', '>', $lastSeen);
        }

        $count = $query->whereIn('status', ['pending', 'assigned'])->count();

        return response()->json([
            'success' => true,
            'data' => ['count' => $count],
        ]);
    }

    /**
     * Mark consultations as seen (resets the new consultation badge).
     */
    public function markSeen(Request $request): JsonResponse
    {
        $user = $request->user();
        $cacheKey = "user:{$user->id}:consultations_last_seen_at";
        Cache::put($cacheKey, now()->toDateTimeString(), now()->addDays(90));

        return response()->json([
            'success' => true,
            'message' => 'Consultations marked as seen.',
        ]);
    }

    /**
     * Get upcoming scheduled consultations.
     */
    public function upcoming(Request $request): JsonResponse
    {
        $user = $request->user();

        $query = Consultation::with(['patient', 'dermatologist', 'clinic'])
            ->whereNotNull('scheduled_at')
            ->where('scheduled_at', '>=', now())
            ->whereIn('status', ['pending', 'assigned', 'in_progress'])
            ->orderBy('scheduled_at', 'asc');

        if ($user->hasRole('dermatologist')) {
            $query->where('dermatologist_id', $user->id);
        } else {
            $query->where('patient_id', $user->id);
        }

        $consultations = $query->limit(10)->get();

        return response()->json([
            'success' => true,
            'data' => $consultations,
        ]);
    }

    /**
     * Helper: Auto-assign to available dermatologist.
     */
    /**
     * Format phone number for PayMongo (+63 format).
     */
    private function formatPhoneForPayMongo(?string $phone): ?string
    {
        if (!$phone) return null;

        // Remove spaces, dashes, parentheses
        $phone = preg_replace('/[\s\-\(\)]/', '', $phone);

        // Already in +63 format
        if (str_starts_with($phone, '+63')) return $phone;

        // Starts with 63 (no +)
        if (str_starts_with($phone, '63') && strlen($phone) >= 12) return '+' . $phone;

        // Starts with 09 (local PH format) → convert to +639
        if (str_starts_with($phone, '09') && strlen($phone) >= 11) return '+63' . substr($phone, 1);

        // Starts with 9 (no prefix)
        if (str_starts_with($phone, '9') && strlen($phone) >= 10) return '+63' . $phone;

        return $phone;
    }

    private function autoAssignDermatologist(Consultation $consultation): void
    {
        // Simple round-robin assignment
        // Find dermatologist with least active consultations
        $dermatologist = User::role('dermatologist')
            ->where('is_approved', true)
            ->where('status', 'active')
            ->withCount(['consultationsAsDermatologist' => function ($query) {
                $query->whereIn('status', ['assigned', 'in_progress']);
            }])
            ->orderBy('consultations_as_dermatologist_count', 'asc')
            ->first();

        if ($dermatologist) {
            $consultation->assignToDermatologist($dermatologist->id);
        }
    }

    /**
     * Helper: Check if user can view consultation.
     */
    private function canViewConsultation(User $user, Consultation $consultation): bool
    {
        // Super admin cannot view consultation details (privacy)
        if ($user->hasRole('platform_admin') && !$user->hasRole(['owner', 'dermatologist', 'branch_manager'])) {
            return false;
        }

        if ($user->hasRole('patient') && $consultation->patient_id === $user->id) {
            return true;
        }

        if ($user->hasRole('dermatologist') && $consultation->dermatologist_id === $user->id) {
            return true;
        }

        // Owners / branch managers may only read consultation records if they are
        // verified medical staff themselves, and only within their own clinics.
        if ($user->hasRole(['branch_manager', 'owner'])) {
            return $user->isVerifiedMedicalStaff()
                && $this->consultationBelongsToUserClinic($user, $consultation);
        }

        return false;
    }

    /**
     * Helper: Is this consultation inside a clinic the user manages/owns?
     */
    private function consultationBelongsToUserClinic(User $user, Consultation $consultation): bool
    {
        if (!$consultation->clinic_id) {
            return false;
        }

        if ($user->hasRole('owner')) {
            return $user->ownedClinic?->id === $consultation->clinic_id;
        }

        return $user->clinics()->pluck('clinics.id')->contains($consultation->clinic_id);
    }

    /**
     * Helper: Check if user can update consultation.
     */
    private function canUpdateConsultation(User $user, Consultation $consultation): bool
    {
        // Super admin cannot update consultations (privacy)
        if ($user->hasRole('platform_admin') && !$user->hasRole(['owner', 'dermatologist'])) {
            return false;
        }

        if ($user->hasRole('dermatologist') && $consultation->dermatologist_id === $user->id) {
            return true;
        }

        // Patients can only update rating/review
        if ($user->hasRole('patient') && $consultation->patient_id === $user->id) {
            return true;
        }

        return false;
    }

    /**
     * Helper: Handle status change timestamps.
     */
    private function handleStatusChange(Consultation $consultation, string $newStatus): void
    {
        switch ($newStatus) {
            case 'assigned':
                if (!$consultation->assigned_at) {
                    $consultation->update(['assigned_at' => now()]);
                }
                break;
            case 'in_progress':
                if (!$consultation->started_at) {
                    $consultation->update(['started_at' => now()]);
                }
                break;
            case 'completed':
                if (!$consultation->completed_at) {
                    $consultation->update(['completed_at' => now()]);
                }
                break;
            case 'cancelled':
                if (!$consultation->cancelled_at) {
                    $consultation->update(['cancelled_at' => now()]);
                }
                break;
        }
    }

    /**
     * [Admin] Get a dermatologist's consultations for calendar view.
     */
    public function adminDermatologistConsultations(Request $request, int $dermatologistId): JsonResponse
    {
        $user = $request->user();
        $dermatologist = User::findOrFail($dermatologistId);

        // Super admin cannot view dermatologist consultation calendars (privacy)
        if ($user->hasRole('platform_admin') && !$user->hasRole(['owner', 'branch_manager'])) {
            return response()->json([
                'success' => false,
                'message' => 'Platform administrators cannot view consultation schedules.',
            ], 403);
        }

        // Verify the dermatologist belongs to the same clinic
        if (!$user->bypassesRbac() && $dermatologist->tenant_id !== $user->tenant_id) {
            return response()->json([
                'success' => false,
                'message' => 'This dermatologist is not in your clinic.',
            ], 403);
        }

        $startDate = $request->query('start_date');
        $endDate = $request->query('end_date');

        $query = Consultation::with(['patient', 'clinic', 'images'])
            ->where('dermatologist_id', $dermatologistId);

        // Filter by date range if provided
        if ($startDate && $endDate) {
            $query->where(function ($q) use ($startDate, $endDate) {
                $q->whereBetween('scheduled_at', [$startDate . ' 00:00:00', $endDate . ' 23:59:59'])
                  ->orWhere(function ($q2) use ($startDate, $endDate) {
                      $q2->whereNull('scheduled_at')
                         ->whereBetween('created_at', [$startDate . ' 00:00:00', $endDate . ' 23:59:59']);
                  });
            });
        }

        // Filter by status if provided
        if ($request->has('status')) {
            $query->where('status', $request->query('status'));
        }

        $consultations = $query->orderByRaw('COALESCE(scheduled_at, created_at) ASC')->get();

        return response()->json([
            'success' => true,
            'data' => $consultations,
        ]);
    }

    /**
     * Search patients for manual consultation creation.
     */
    public function searchPatients(Request $request): JsonResponse
    {
        $user = $request->user();

        if (!$user->bypassesRbac() && !$user->hasAnyRole(['owner', 'clinic_admin'])) {
            return response()->json(['success' => false, 'message' => 'Unauthorized'], 403);
        }

        $search = $request->query('search', '');
        if (strlen($search) < 2) {
            return response()->json(['success' => true, 'data' => []]);
        }

        $patients = User::role('patient')
            ->where(function ($q) use ($search) {
                $q->where('name', 'like', "%{$search}%")
                  ->orWhere('email', 'like', "%{$search}%")
                  ->orWhere('phone_number', 'like', "%{$search}%");
            })
            ->select('id', 'name', 'email', 'phone_number')
            ->limit(10)
            ->get();

        return response()->json(['success' => true, 'data' => $patients]);
    }
}
