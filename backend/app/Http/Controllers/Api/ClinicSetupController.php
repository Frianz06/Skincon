<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Clinic;
use App\Models\CredentialSubmission;
use App\Models\Tenant;
use App\Services\HrEmployeeService;
use App\Support\CaviteCities;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Str;
use Illuminate\Validation\Rule;

class ClinicSetupController extends Controller
{
    /**
     * Get the current clinic setup status for the owner.
     */
    public function status(Request $request): JsonResponse
    {
        $user = $request->user();

        if ($user->user_type !== 'owner') {
            return response()->json([
                'success' => false,
                'message' => 'Only clinic owners can access this resource.',
            ], 403);
        }

        $clinic = $user->ownedClinic;
        $credentialSubmission = $clinic ? $clinic->credentialSubmission : null;

        // Load dermatologist credential submission for owner-dermatologists
        $dermatologistCredential = null;
        if ($user->is_also_dermatologist) {
            $dermSubmission = CredentialSubmission::where('user_id', $user->id)
                ->where('credential_type', 'dermatologist')
                ->latest()
                ->first();

            if ($dermSubmission) {
                $dermatologistCredential = [
                    'status' => $user->dermatologist_status,
                    'rejection_reason' => $user->dermatologist_status === 'rejected' ? $dermSubmission->admin_notes : null,
                    'submitted_at' => $dermSubmission->submitted_at,
                    'submission_data' => [
                        'prc_license_number' => $dermSubmission->prc_license_number,
                        'medical_license_number' => $dermSubmission->medical_license_number,
                        'government_id_number' => $dermSubmission->government_id_number,
                        'specializations' => $dermSubmission->specializations,
                        'years_of_experience' => $dermSubmission->years_of_experience,
                        'consultation_fee' => $dermSubmission->consultation_fee,
                        'bio' => $dermSubmission->bio,
                        'education' => $dermSubmission->education,
                        'certifications' => $dermSubmission->certifications,
                    ],
                ];
            }
        }

        return response()->json([
            'success' => true,
            'data' => [
                'has_clinic' => (bool) $clinic,
                'clinic' => $clinic ? [
                    'id' => $clinic->id,
                    'name' => $clinic->name,
                    'email' => $clinic->email,
                    'phone_number' => $clinic->phone_number,
                    'landline_number' => $clinic->landline_number,
                    'address' => $clinic->address,
                    'city' => $clinic->city,
                    'province' => $clinic->province,
                    'postal_code' => $clinic->postal_code,
                    'latitude' => $clinic->latitude !== null ? (float) $clinic->latitude : null,
                    'longitude' => $clinic->longitude !== null ? (float) $clinic->longitude : null,
                    'description' => $clinic->description,
                    'operating_hours' => $clinic->operating_hours,
                    'logo_url' => $clinic->logo_path ? Storage::url($clinic->logo_path) : null,
                    'setup_status' => $clinic->setup_status,
                    'rejection_reason' => $clinic->rejection_reason,
                    'submitted_at' => $clinic->submitted_at,
                    'approved_at' => $clinic->approved_at,
                ] : null,
                'credential_submission' => $credentialSubmission ? [
                    'id' => $credentialSubmission->id,
                    'status' => $credentialSubmission->status,
                    'submitted_at' => $credentialSubmission->submitted_at,
                    'reviewed_at' => $credentialSubmission->reviewed_at,
                    'admin_notes' => $credentialSubmission->admin_notes,
                ] : null,
                'dermatologist_credential' => $dermatologistCredential,
                'setup_step' => $this->determineSetupStep($clinic, $credentialSubmission, $user),
            ],
        ]);
    }

    /**
     * Determine the current setup step.
     */
    private function determineSetupStep(?Clinic $clinic, ?CredentialSubmission $credential, ?\App\Models\User $user = null): string
    {
        if (!$clinic) {
            return 'clinic_info'; // Step 1
        }

        if (!$credential || $credential->status === 'rejected') {
            return 'documents'; // Step 2
        }

        // A credential record can exist while documents are still missing (e.g. a
        // partial upload). Keep the user on the documents step until every required
        // file is actually present — otherwise they can reach review without them.
        if (!$this->hasAllRequiredDocuments($credential)) {
            return 'documents';
        }

        // An owner who is also a dermatologist must complete their own professional
        // credentials before reaching review — otherwise that step gets skipped.
        if ($user && $user->is_also_dermatologist && !$this->hasDermatologistCredentials($user)) {
            return 'dermatologist_credentials';
        }

        if ($clinic->setup_status === 'draft') {
            return 'review'; // Step 3
        }

        if ($clinic->setup_status === 'pending_review') {
            return 'pending'; // Waiting for approval
        }

        if ($clinic->setup_status === 'approved') {
            return 'complete'; // Setup complete
        }

        if ($clinic->setup_status === 'rejected') {
            return 'rejected'; // Need to resubmit
        }

        return 'clinic_info';
    }

    /**
     * Has the owner-dermatologist submitted their own professional credentials
     * (licences plus the three identity documents)?
     */
    private function hasDermatologistCredentials(\App\Models\User $user): bool
    {
        $submission = CredentialSubmission::where('user_id', $user->id)
            ->where('credential_type', 'dermatologist')
            ->latest('id')
            ->first();

        if (!$submission) {
            return false;
        }

        foreach (['medical_license_path', 'government_id_path', 'selfie_photo_path'] as $field) {
            if (empty($submission->{$field})) {
                return false;
            }
        }

        return !empty($submission->prc_license_number);
    }

    /**
     * Are all four business documents uploaded?
     */
    private function hasAllRequiredDocuments(?CredentialSubmission $credential): bool
    {
        if (!$credential) {
            return false;
        }

        foreach (['business_permit_path', 'dti_registration_path', 'bir_registration_path', 'doh_lto_path'] as $field) {
            if (empty($credential->{$field})) {
                return false;
            }
        }

        return true;
    }

    /**
     * Create or update clinic basic information (Step 1).
     */
    public function saveClinicInfo(Request $request): JsonResponse
    {
        $user = $request->user();

        if ($user->user_type !== 'owner') {
            return response()->json([
                'success' => false,
                'message' => 'Only clinic owners can create clinics.',
            ], 403);
        }

        if ($request->has('phone_number')) {
            $request->merge(['phone_number' => \App\Support\PhoneNumber::normalize($request->input('phone_number'))]);
        }
        if ($request->has('landline_number')) {
            $request->merge(['landline_number' => \App\Support\PhoneNumber::normalizeLandline($request->input('landline_number'))]);
        }

        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'email' => 'required|email|max:255',
            'phone_number' => ['required', 'string', 'regex:/^09\d{9}$/'],
            'landline_number' => ['nullable', 'string', 'regex:' . \App\Support\PhoneNumber::LANDLINE_REGEX],
            'address' => 'required|string|max:500',
            'city' => ['required', 'string', 'max:100', Rule::in(CaviteCities::cities())],
            'province' => ['required', 'string', 'max:100', Rule::in([CaviteCities::PROVINCE])],
            'postal_code' => 'required|string|max:20',
            'latitude' => 'required|numeric|between:-90,90',
            'longitude' => 'required|numeric|between:-180,180',
            'description' => 'nullable|string|max:2000',
            'operating_hours' => 'nullable|array',
        ], [
            'province.in' => 'Invalid province.',
            'city.in' => 'Please select a valid Cavite city.',
            'latitude.required' => 'Please pin your clinic location on the map.',
            'longitude.required' => 'Please pin your clinic location on the map.',
        ]);

        try {
            DB::beginTransaction();

            $clinic = $user->ownedClinic;

            if ($clinic) {
                // Update existing clinic
                $clinic->update($validated);
            } else {
                // Create new tenant for this owner
                $tenant = Tenant::create([
                    'name' => $validated['name'],
                    'slug' => Str::slug($validated['name'] . '-' . Str::random(6)),
                    'billing_email' => $validated['email'],
                    'subscription_plan' => 'free',
                    'is_active' => true,
                ]);

                // Update user with tenant_id
                $user->update(['tenant_id' => $tenant->id]);

                // Create new clinic under the tenant
                $clinic = Clinic::create([
                    ...$validated,
                    'tenant_id' => $tenant->id,
                    'owner_id' => $user->id,
                    'slug' => Str::slug($validated['name'] . '-' . Str::random(6)),
                    'is_active' => false,
                    'setup_status' => 'draft',
                ]);

                // Link user to clinic in pivot table
                $clinic->users()->attach($user->id, [
                    'role_in_clinic' => 'owner',
                    'is_primary' => true,
                    'status' => 'active',
                    'joined_at' => now(),
                ]);

                // Auto-create HR employee record for the owner
                HrEmployeeService::createForUser($user, ['tenant_id' => $tenant->id]);
            }

            DB::commit();

            return response()->json([
                'success' => true,
                'message' => 'Clinic information saved successfully.',
                'data' => [
                    'clinic_id' => $clinic->id,
                    'next_step' => 'documents',
                ],
            ]);
        } catch (\Exception $e) {
            DB::rollBack();

            return response()->json([
                'success' => false,
                'message' => 'Failed to save clinic information.',
                'error' => config('app.debug') ? $e->getMessage() : null,
            ], 500);
        }
    }

    /**
     * Upload clinic logo.
     */
    public function uploadLogo(Request $request): JsonResponse
    {
        $user = $request->user();
        $clinic = $user->ownedClinic;

        if (!$clinic) {
            return response()->json([
                'success' => false,
                'message' => 'Please complete clinic information first.',
            ], 400);
        }

        $request->validate([
            'logo' => 'required|image|mimes:jpeg,png,jpg|max:2048',
        ]);

        // Delete old logo if exists
        if ($clinic->logo_path) {
            Storage::disk('public')->delete($clinic->logo_path);
        }

        $path = $request->file('logo')->store('clinics/logos', 'public');
        $clinic->update(['logo_path' => $path]);

        return response()->json([
            'success' => true,
            'message' => 'Logo uploaded successfully.',
            'data' => [
                'logo_url' => Storage::url($path),
            ],
        ]);
    }

    /**
     * Upload clinic documents (Step 2).
     */
    public function uploadDocuments(Request $request): JsonResponse
    {
        $user = $request->user();
        $clinic = $user->ownedClinic;

        if (!$clinic) {
            return response()->json([
                'success' => false,
                'message' => 'Please complete clinic information first.',
            ], 400);
        }

        // Required documents (BIR + DOH LTO) must exist on first submission. For re-uploads
        // (resubmitting after rejection or editing a single doc), omitting them is allowed only
        // when a previously stored file already exists for this credential submission.
        $existingSubmission = CredentialSubmission::where('user_id', $user->id)
            ->where('credential_type', 'clinic')
            ->where('clinic_id', $clinic->id)
            ->first();

        $hasExistingBusinessPermit = $existingSubmission && $existingSubmission->business_permit_path;
        $hasExistingDti = $existingSubmission && $existingSubmission->dti_registration_path;
        $hasExistingBir = $existingSubmission && $existingSubmission->bir_registration_path;
        $hasExistingDohLto = $existingSubmission && $existingSubmission->doh_lto_path;

        $request->validate([
            'business_permit' => [$hasExistingBusinessPermit ? 'nullable' : 'required', 'file', 'mimes:pdf,jpg,jpeg,png', 'max:5120'],
            'business_permit_number' => 'nullable|string|max:100',
            'dti_registration' => [$hasExistingDti ? 'nullable' : 'required', 'file', 'mimes:pdf,jpg,jpeg,png', 'max:5120'],
            'dti_registration_number' => 'nullable|string|max:100',
            'bir_registration' => [$hasExistingBir ? 'nullable' : 'required', 'file', 'mimes:pdf,jpg,jpeg,png', 'max:5120'],
            'doh_lto' => [$hasExistingDohLto ? 'nullable' : 'required', 'file', 'mimes:pdf,jpg,jpeg,png', 'max:5120'],
            'sanitary_permit' => 'nullable|file|mimes:pdf,jpg,jpeg,png|max:5120',
            'government_id' => 'nullable|file|mimes:pdf,jpg,jpeg,png|max:5120',
            'government_id_number' => 'nullable|string|max:100',
        ], [
            'business_permit.required' => 'Business Registration / SEC Certificate is required.',
            'dti_registration.required' => "Mayor's Permit / Business Permit is required.",
            'bir_registration.required' => 'BIR Registration is required.',
            'doh_lto.required' => 'DOH License to Operate (LTO) is required.',
        ]);

        try {
            DB::beginTransaction();

            // Get or create credential submission
            $credential = CredentialSubmission::firstOrCreate(
                [
                    'user_id' => $user->id,
                    'credential_type' => 'clinic',
                    'clinic_id' => $clinic->id,
                ],
                ['status' => 'pending']
            );

            $updates = [];

            // Handle file uploads
            if ($request->hasFile('business_permit')) {
                if ($credential->business_permit_path) {
                    Storage::disk('public')->delete($credential->business_permit_path);
                }
                $updates['business_permit_path'] = $request->file('business_permit')
                    ->store('credentials/clinic/' . $clinic->id, 'public');
            }

            if ($request->hasFile('dti_registration')) {
                if ($credential->dti_registration_path) {
                    Storage::disk('public')->delete($credential->dti_registration_path);
                }
                $updates['dti_registration_path'] = $request->file('dti_registration')
                    ->store('credentials/clinic/' . $clinic->id, 'public');
            }

            if ($request->hasFile('bir_registration')) {
                if ($credential->bir_registration_path) {
                    Storage::disk('public')->delete($credential->bir_registration_path);
                }
                $updates['bir_registration_path'] = $request->file('bir_registration')
                    ->store('credentials/clinic/' . $clinic->id, 'public');
            }

            if ($request->hasFile('doh_lto')) {
                if ($credential->doh_lto_path) {
                    Storage::disk('public')->delete($credential->doh_lto_path);
                }
                $updates['doh_lto_path'] = $request->file('doh_lto')
                    ->store('credentials/clinic/' . $clinic->id, 'public');
            }

            if ($request->hasFile('sanitary_permit')) {
                if ($credential->sanitary_permit_path) {
                    Storage::disk('public')->delete($credential->sanitary_permit_path);
                }
                $updates['sanitary_permit_path'] = $request->file('sanitary_permit')
                    ->store('credentials/clinic/' . $clinic->id, 'public');
            }

            if ($request->hasFile('government_id')) {
                if ($credential->government_id_path) {
                    Storage::disk('public')->delete($credential->government_id_path);
                }
                $updates['government_id_path'] = $request->file('government_id')
                    ->store('credentials/clinic/' . $clinic->id, 'public');
            }

            // Handle text fields
            if ($request->filled('business_permit_number')) {
                $updates['business_permit_number'] = $request->business_permit_number;
            }
            if ($request->filled('dti_registration_number')) {
                $updates['dti_registration_number'] = $request->dti_registration_number;
            }
            if ($request->filled('government_id_number')) {
                $updates['government_id_number'] = $request->government_id_number;
            }

            if (!empty($updates)) {
                $credential->update($updates);
            }

            DB::commit();

            return response()->json([
                'success' => true,
                'message' => 'Documents uploaded successfully.',
                'data' => [
                    'credential_id' => $credential->id,
                    'next_step' => 'review',
                ],
            ]);
        } catch (\Exception $e) {
            DB::rollBack();

            return response()->json([
                'success' => false,
                'message' => 'Failed to upload documents.',
                'error' => config('app.debug') ? $e->getMessage() : null,
            ], 500);
        }
    }

    /**
     * Submit clinic for review (Step 3).
     */
    public function submit(Request $request): JsonResponse
    {
        $user = $request->user();
        $clinic = $user->ownedClinic;

        if (!$clinic) {
            return response()->json([
                'success' => false,
                'message' => 'Clinic not found.',
            ], 404);
        }

        if ($clinic->setup_status === 'pending_review') {
            return response()->json([
                'success' => false,
                'message' => 'Clinic is already pending review.',
            ], 400);
        }

        if ($clinic->setup_status === 'approved') {
            return response()->json([
                'success' => false,
                'message' => 'Clinic is already approved.',
            ], 400);
        }

        // Check if all required business documents are uploaded
        $credential = $clinic->credentialSubmission;
        $missingDocs = [];
        if (!$credential || !$credential->business_permit_path) {
            $missingDocs[] = 'Business Registration / SEC Certificate';
        }
        if (!$credential || !$credential->dti_registration_path) {
            $missingDocs[] = "Mayor's Permit / Business Permit";
        }
        if (!$credential || !$credential->bir_registration_path) {
            $missingDocs[] = 'BIR Registration';
        }
        if (!$credential || !$credential->doh_lto_path) {
            $missingDocs[] = 'DOH License to Operate (LTO)';
        }
        // Owner-dermatologists must also have submitted their own credentials
        if ($user->is_also_dermatologist && !$this->hasDermatologistCredentials($user)) {
            $missingDocs[] = 'your dermatologist credentials (PRC licence, government ID and selfie)';
        }

        if (!empty($missingDocs)) {
            return response()->json([
                'success' => false,
                'message' => 'Please upload required documents before submitting: ' . implode(', ', $missingDocs) . '.',
            ], 400);
        }

        try {
            DB::beginTransaction();

            // Update clinic status
            $clinic->submitForReview();

            // Update credential status
            $credential->update([
                'status' => 'under_review',
                'submitted_at' => now(),
            ]);

            DB::commit();

            // TODO: Send notification to admin

            return response()->json([
                'success' => true,
                'message' => 'Your clinic has been submitted for review. You will be notified once approved.',
                'data' => [
                    'setup_status' => 'pending_review',
                ],
            ]);
        } catch (\Exception $e) {
            DB::rollBack();

            return response()->json([
                'success' => false,
                'message' => 'Failed to submit for review.',
                'error' => config('app.debug') ? $e->getMessage() : null,
            ], 500);
        }
    }

    /**
     * Submit dermatologist credentials (for owners who are also dermatologists).
     */
    public function submitDermatologistCredentials(Request $request): JsonResponse
    {
        $user = $request->user();

        if ($user->user_type !== 'owner') {
            return response()->json([
                'success' => false,
                'message' => 'Only clinic owners can access this resource.',
            ], 403);
        }

        $request->validate([
            'prc_license_number' => 'required|string|max:100',
            'medical_license_number' => 'required|string|max:100',
            'government_id_number' => 'required|string|max:100',
            'specializations' => 'required|json',
            'years_of_experience' => 'required|integer|min:0|max:60',
            'consultation_fee' => 'required|numeric|min:0',
            'bio' => 'nullable|string|max:1000',
            'education' => 'nullable|json',
            'certifications' => 'nullable|json',
            'medical_license' => 'required|file|mimes:pdf,jpg,jpeg,png|max:5120',
            'government_id' => 'required|file|mimes:pdf,jpg,jpeg,png|max:5120',
            'selfie_photo' => 'required|file|mimes:jpg,jpeg,png|max:5120',
            // Handwritten signature for printed prescriptions; images only.
            'signature' => 'nullable|file|mimes:jpg,jpeg,png,webp|max:2048',
        ]);

        try {
            DB::beginTransaction();

            // Store uploaded files
            $medicalLicensePath = Storage::disk('public')->putFile(
                'credential-documents', $request->file('medical_license')
            );
            $governmentIdPath = Storage::disk('public')->putFile(
                'credential-documents', $request->file('government_id')
            );
            $selfiePhotoPath = Storage::disk('public')->putFile(
                'credential-documents', $request->file('selfie_photo')
            );
            $signaturePath = $request->hasFile('signature')
                ? Storage::disk('public')->putFile('credentials/signatures', $request->file('signature'))
                : null;

            // Mark user as also wanting to be a dermatologist
            $user->update([
                'is_also_dermatologist' => true,
                'dermatologist_status' => 'pending',
            ]);

            // Build submission data
            $submissionData = [
                'user_id' => $user->id,
                'credential_type' => 'dermatologist',
                'clinic_id' => $user->ownedClinic?->id,
                'prc_license_number' => $request->prc_license_number,
                'medical_license_number' => $request->medical_license_number,
                'government_id_number' => $request->government_id_number,
                'medical_license_path' => $medicalLicensePath,
                'government_id_path' => $governmentIdPath,
                'selfie_photo_path' => $selfiePhotoPath,
                'signature_path' => $signaturePath,
                'specializations' => is_string($request->specializations) ? json_decode($request->specializations, true) : $request->specializations,
                'years_of_experience' => $request->years_of_experience,
                'consultation_fee' => $request->consultation_fee,
                'bio' => $request->bio,
                'education' => is_string($request->education) ? json_decode($request->education, true) : $request->education,
                'certifications' => is_string($request->certifications) ? json_decode($request->certifications, true) : $request->certifications,
                'status' => 'under_review',
                'submitted_at' => now(),
            ];

            // An omitted signature on resubmission keeps the existing one.
            if ($signaturePath === null) {
                unset($submissionData['signature_path']);
            }

            // Check for existing rejected submission (resubmission handling)
            $existingSubmission = CredentialSubmission::where('user_id', $user->id)
                ->where('credential_type', 'dermatologist')
                ->where('status', 'rejected')
                ->first();

            if ($existingSubmission) {
                $existingSubmission->update($submissionData);
                $credential = $existingSubmission;
            } else {
                $credential = CredentialSubmission::create($submissionData);
            }

            DB::commit();

            return response()->json([
                'success' => true,
                'message' => 'Dermatologist credentials submitted for review.',
                'data' => [
                    'credential_id' => $credential->id,
                ],
            ]);
        } catch (\Exception $e) {
            DB::rollBack();

            return response()->json([
                'success' => false,
                'message' => 'Failed to submit credentials.',
                'error' => config('app.debug') ? $e->getMessage() : null,
            ], 500);
        }
    }
}
