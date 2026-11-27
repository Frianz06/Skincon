<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\CredentialSubmission;
use App\Models\User;
use App\Notifications\CredentialApprovedNotification;
use App\Notifications\CredentialRejectedNotification;
use App\Notifications\CredentialSubmittedNotification;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Facades\Validator;

class CredentialController extends Controller
{
    /**
     * Submit credentials for verification
     */
    public function submit(Request $request)
    {
        $user = $request->user();

        // Check if user is dermatologist, branch_manager, or owner (who is also a dermatologist)
        $isOwnerDermatologist = $user->user_type === 'owner' && $user->is_also_dermatologist;
        if (!in_array($user->user_type, ['dermatologist', 'branch_manager', 'clinic_admin']) && !$isOwnerDermatologist) {
            return response()->json([
                'success' => false,
                'message' => 'Only dermatologists and branch managers can submit credentials.',
            ], 403);
        }

        // Validate request
        $validator = Validator::make($request->all(), [
            'medical_license' => 'required|file|mimes:pdf,jpg,jpeg,png|max:5120',
            'government_id' => 'required|file|mimes:pdf,jpg,jpeg,png|max:5120',
            'selfie_photo' => 'required|file|mimes:jpg,jpeg,png|max:5120',
            // Handwritten signature stamped onto printed prescriptions once approved.
            // Images only — it is rendered as an <img>, so a PDF would not display.
            'signature' => 'nullable|file|mimes:jpg,jpeg,png,webp|max:2048',
            'clinic_documents' => 'nullable|file|mimes:pdf,jpg,jpeg,png|max:5120',
            'prc_license_number' => 'required|string|max:100',
            'medical_license_number' => 'required|string|max:100',
            'government_id_number' => 'required|string|max:100',
            'specializations' => 'required|json',
            'years_of_experience' => 'required|integer|min:0|max:50',
            'additional_notes' => 'nullable|string|max:1000',
            // Profile fields
            'consultation_fee' => 'nullable|numeric|min:0|max:99999999.99',
            'bio' => 'nullable|string|max:1000',
            'education' => 'nullable|json',
            'certifications' => 'nullable|json',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'message' => 'Validation failed.',
                'errors' => $validator->errors(),
            ], 422);
        }

        try {
            // Check if user already has a pending submission
            $existingSubmission = CredentialSubmission::where('user_id', $user->id)
                ->whereIn('status', ['pending', 'under_review'])
                ->first();

            if ($existingSubmission) {
                return response()->json([
                    'success' => false,
                    'message' => 'You already have a pending credential submission.',
                ], 400);
            }

            // Check for rejected submission that can be resubmitted (owner-dermatologist resubmission)
            $rejectedSubmission = null;
            if ($isOwnerDermatologist && $user->dermatologist_status === 'rejected') {
                $rejectedSubmission = CredentialSubmission::where('user_id', $user->id)
                    ->where('credential_type', 'dermatologist')
                    ->where('status', 'rejected')
                    ->latest()
                    ->first();
            }

            // Store files
            $medicalLicensePath = $request->file('medical_license')
                ->store('credentials/medical_licenses', 'public');

            $governmentIdPath = $request->file('government_id')
                ->store('credentials/government_ids', 'public');

            $selfiePhotoPath = $request->file('selfie_photo')
                ->store('credentials/selfie_photos', 'public');

            $clinicDocumentsPath = $request->hasFile('clinic_documents')
                ? $request->file('clinic_documents')->store('credentials/clinic_documents', 'public')
                : null;

            $signaturePath = $request->hasFile('signature')
                ? $request->file('signature')->store('credentials/signatures', 'public')
                : null;

            $submissionData = [
                'user_id' => $user->id,
                'credential_type' => 'dermatologist',
                'medical_license_path' => $medicalLicensePath,
                'government_id_path' => $governmentIdPath,
                'selfie_photo_path' => $selfiePhotoPath,
                'signature_path' => $signaturePath,
                'clinic_documents_path' => $clinicDocumentsPath,
                'prc_license_number' => $request->prc_license_number,
                'medical_license_number' => $request->medical_license_number,
                'government_id_number' => $request->government_id_number,
                'specializations' => $request->specializations ? json_decode($request->specializations, true) : null,
                'years_of_experience' => $request->years_of_experience,
                'additional_notes' => $request->additional_notes,
                'submitted_at' => now(),
                'status' => 'under_review',
                // Profile fields
                'consultation_fee' => $request->consultation_fee,
                'bio' => $request->bio,
                'education' => $request->education ? json_decode($request->education, true) : null,
                'certifications' => $request->certifications ? json_decode($request->certifications, true) : null,
            ];

            // On a resubmission an omitted signature means "keep the one I already
            // uploaded", not "delete it".
            if ($signaturePath === null) {
                unset($submissionData['signature_path']);
            }

            // Update existing rejected submission or create new one
            if ($rejectedSubmission) {
                $rejectedSubmission->update($submissionData);
                $submission = $rejectedSubmission;

                // Reset user's dermatologist_status to pending
                $user->update(['dermatologist_status' => 'pending']);
            } else {
                $submission = CredentialSubmission::create($submissionData);
            }

            // Notify super admins
            $superAdmins = User::role('platform_admin')->get();
            foreach ($superAdmins as $admin) {
                $admin->notify(new CredentialSubmittedNotification($submission));
            }

            return response()->json([
                'success' => true,
                'data' => [
                    'id' => $submission->id,
                    'status' => $submission->status,
                    'submitted_at' => $submission->submitted_at,
                ],
                'message' => 'Credentials submitted for review',
            ], 201);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to submit credentials.',
                'error' => config('app.debug') ? $e->getMessage() : null,
            ], 500);
        }
    }

    /**
     * Get credential submission status
     */
    public function status(Request $request)
    {
        $user = $request->user();

        // For owners, filter by dermatologist credential type specifically
        $query = CredentialSubmission::where('user_id', $user->id);
        if ($user->is_also_dermatologist && $user->hasRole('owner')) {
            $query->where('credential_type', 'dermatologist');
        }
        $submission = $query->latest()->first();

        if (!$submission) {
            return response()->json([
                'success' => true,
                'data' => null,
                'message' => 'No credential submission found.',
            ]);
        }

        return response()->json([
            'success' => true,
            'data' => [
                'id' => $submission->id,
                'status' => $submission->status,
                'submitted_at' => $submission->submitted_at,
                'reviewed_at' => $submission->reviewed_at,
                'rejection_reason' => $submission->status === 'rejected'
                    ? $submission->admin_notes
                    : null,
                'prc_license_number' => $submission->prc_license_number,
                'medical_license_number' => $submission->medical_license_number,
                'government_id_number' => $submission->government_id_number,
                'specializations' => $submission->specializations,
                'years_of_experience' => $submission->years_of_experience,
                'consultation_fee' => $submission->consultation_fee,
                'bio' => $submission->bio,
                'education' => $submission->education,
                'certifications' => $submission->certifications,
            ],
        ]);
    }

    /**
     * Get all pending credential submissions (Super Admin only)
     */
    public function index(Request $request)
    {
        // Check if user is super admin or bypasses RBAC (access_level = 0)
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->hasRole('platform_admin')) {
            return response()->json([
                'success' => false,
                'message' => 'Unauthorized.',
            ], 403);
        }

        $status = $request->query('status');
        $credentialType = $request->query('credential_type');
        $perPage = $request->query('per_page', 15);

        $query = CredentialSubmission::with(['user', 'clinic']);

        // Filter by status if provided (supports comma-separated values)
        if ($status) {
            $statuses = explode(',', $status);
            $query->whereIn('status', $statuses);
        }

        // Filter by credential type if provided
        if ($credentialType) {
            $query->where('credential_type', $credentialType);
        }

        $submissions = $query->orderBy('submitted_at', 'desc')
            ->paginate($perPage);

        return response()->json([
            'success' => true,
            'data' => $submissions->map(function ($submission) {
                $data = [
                    'id' => $submission->id,
                    'credential_type' => $submission->credential_type ?? 'dermatologist',
                    'user' => [
                        'id' => $submission->user->id,
                        'name' => $submission->user->name,
                        'email' => $submission->user->email,
                        'phone_number' => $submission->user->phone_number,
                        'user_type' => $submission->user->user_type,
                    ],
                    'prc_license_number' => $submission->prc_license_number,
                    'specializations' => $submission->specializations,
                    'years_of_experience' => $submission->years_of_experience,
                    'status' => $submission->status,
                    'submitted_at' => $submission->submitted_at,
                    'created_at' => $submission->created_at,
                    'documents' => $submission->documents,
                ];

                // Add clinic data for clinic credentials
                if ($submission->credential_type === 'clinic' && $submission->clinic) {
                    $data['clinic'] = [
                        'id' => $submission->clinic->id,
                        'name' => $submission->clinic->name,
                        'email' => $submission->clinic->email,
                        'phone_number' => $submission->clinic->phone_number,
                        'city' => $submission->clinic->city,
                        'province' => $submission->clinic->province,
                    ];
                    $data['business_registration_number'] = $submission->business_registration_number;
                }

                return $data;
            }),
            'meta' => [
                'current_page' => $submissions->currentPage(),
                'last_page' => $submissions->lastPage(),
                'per_page' => $submissions->perPage(),
                'total' => $submissions->total(),
                'from' => $submissions->firstItem(),
                'to' => $submissions->lastItem(),
                'prev_page_url' => $submissions->previousPageUrl(),
                'next_page_url' => $submissions->nextPageUrl(),
            ],
        ]);
    }

    /**
     * Get a single credential submission (Super Admin only)
     */
    public function show(Request $request, $id)
    {
        // Check if user is super admin or bypasses RBAC (access_level = 0)
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->hasRole('platform_admin')) {
            return response()->json([
                'success' => false,
                'message' => 'Unauthorized.',
            ], 403);
        }

        $submission = CredentialSubmission::with(['user', 'reviewer', 'clinic'])->find($id);

        if (!$submission) {
            return response()->json([
                'success' => false,
                'message' => 'Submission not found.',
            ], 404);
        }

        $data = [
            'id' => $submission->id,
            'credential_type' => $submission->credential_type ?? 'dermatologist',
            'user' => [
                'id' => $submission->user->id,
                'name' => $submission->user->name,
                'email' => $submission->user->email,
                'phone_number' => $submission->user->phone_number,
                'user_type' => $submission->user->user_type,
            ],
            'status' => $submission->status,
            'submitted_at' => $submission->submitted_at,
            'created_at' => $submission->created_at,
            'reviewed_at' => $submission->reviewed_at,
            'reviewed_by' => $submission->reviewer ? [
                'id' => $submission->reviewer->id,
                'name' => $submission->reviewer->name,
            ] : null,
            'admin_notes' => $submission->admin_notes,
            'rejection_reason' => $submission->rejection_reason,
        ];

        // Add dermatologist-specific fields
        if (($submission->credential_type ?? 'dermatologist') === 'dermatologist') {
            $data = array_merge($data, [
                'prc_license_number' => $submission->prc_license_number,
                'medical_license_number' => $submission->medical_license_number,
                'government_id_number' => $submission->government_id_number,
                'specializations' => $submission->specializations,
                'years_of_experience' => $submission->years_of_experience,
                'additional_notes' => $submission->additional_notes,
                'medical_license_path' => $submission->medical_license_path,
                'government_id_path' => $submission->government_id_path,
                'selfie_photo_path' => $submission->selfie_photo_path,
                'signature_path' => $submission->signature_path,
                'clinic_documents_path' => $submission->clinic_documents_path,
                'consultation_fee' => $submission->consultation_fee,
                'bio' => $submission->bio,
                'education' => $submission->education,
                'certifications' => $submission->certifications,
            ]);
        }

        // Add clinic-specific fields
        if ($submission->credential_type === 'clinic' && $submission->clinic) {
            $data['clinic'] = [
                'id' => $submission->clinic->id,
                'name' => $submission->clinic->name,
                'description' => $submission->clinic->description,
                'address' => $submission->clinic->address,
                'city' => $submission->clinic->city,
                'province' => $submission->clinic->province,
                'email' => $submission->clinic->email,
                'phone_number' => $submission->clinic->phone_number,
                'logo_url' => $submission->clinic->logo_url,
            ];
            // Map database fields to frontend expected field names
            // Frontend uploads: businessRegistration -> business_permit_path (DTI/SEC)
            // Frontend uploads: permit -> dti_registration_path (Mayor's Permit / Business Permit)
            // Note: The naming is confusing, but we keep frontend field names for compatibility
            $data['business_registration_path'] = $submission->business_permit_path; // DTI/SEC Registration
            $data['permit_path'] = $submission->dti_registration_path; // Mayor's Permit / Business Permit
            $data['bir_registration_path'] = $submission->bir_registration_path; // BIR Registration
            $data['doh_lto_path'] = $submission->doh_lto_path; // DOH License to Operate (LTO)
        }

        return response()->json([
            'success' => true,
            'data' => $data,
        ]);
    }

    /**
     * Approve credential submission (Super Admin only)
     */
    public function approve(Request $request, $id)
    {
        // Check if user is super admin or bypasses RBAC (access_level = 0)
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->hasRole('platform_admin')) {
            return response()->json([
                'success' => false,
                'message' => 'Unauthorized.',
            ], 403);
        }

        $submission = CredentialSubmission::with(['user', 'clinic'])->findOrFail($id);

        if (!in_array($submission->status, ['pending', 'under_review'])) {
            return response()->json([
                'success' => false,
                'message' => 'This submission has already been reviewed.',
            ], 400);
        }

        $validator = Validator::make($request->all(), [
            'admin_notes' => 'nullable|string|max:1000',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'message' => 'Validation failed.',
                'errors' => $validator->errors(),
            ], 422);
        }

        try {
            // Update submission
            $submission->update([
                'status' => 'approved',
                'reviewed_at' => now(),
                'reviewed_by' => $request->user()->id,
                'admin_notes' => $request->admin_notes,
            ]);

            // Handle based on credential type
            if ($submission->credential_type === 'clinic') {
                // Approve the clinic
                if ($submission->clinic) {
                    $submission->clinic->approve($request->user()->id);
                }
            } else {
                // Update user approval status for dermatologists
                $updateData = [
                    'is_approved' => true,
                    'approval_status' => 'approved',
                ];

                // Update dermatologist_status for dermatologist users (both regular and owner+dermatologist)
                if ($submission->user->user_type === 'dermatologist' || $submission->user->is_also_dermatologist) {
                    $updateData['dermatologist_status'] = 'approved';
                }

                $submission->user->update($updateData);

                // Populate DermatologistProfile from credential submission data
                if ($submission->user->user_type === 'dermatologist' || $submission->user->is_also_dermatologist) {
                    $profileData = [];

                    if ($submission->specializations) {
                        $profileData['specialties'] = $submission->specializations;
                    }
                    if ($submission->years_of_experience) {
                        $profileData['years_of_experience'] = $submission->years_of_experience;
                    }
                    if ($submission->consultation_fee) {
                        $profileData['consultation_fee'] = $submission->consultation_fee;
                    }
                    if ($submission->bio) {
                        $profileData['bio'] = $submission->bio;
                    }
                    if ($submission->education) {
                        $profileData['education'] = $submission->education;
                    }
                    if ($submission->certifications) {
                        $profileData['certifications'] = $submission->certifications;
                    }

                    if (!empty($profileData)) {
                        $profile = \App\Models\DermatologistProfile::firstOrCreate(
                            ['user_id' => $submission->user->id],
                            ['is_accepting_patients' => true]
                        );
                        $profile->update($profileData);
                    }
                }
            }

            // Notify user
            $submission->user->notify(new CredentialApprovedNotification($submission));

            return response()->json([
                'success' => true,
                'data' => [
                    'user_id' => $submission->user_id,
                    'credential_type' => $submission->credential_type,
                    'is_approved' => true,
                    'approval_status' => 'approved',
                    'reviewed_at' => $submission->reviewed_at,
                ],
                'message' => $submission->credential_type === 'clinic' 
                    ? 'Clinic approved successfully' 
                    : 'Credentials approved successfully',
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to approve credentials.',
                'error' => config('app.debug') ? $e->getMessage() : null,
            ], 500);
        }
    }

    /**
     * Reject credential submission (Super Admin only)
     */
    public function reject(Request $request, $id)
    {
        // Check if user is super admin or bypasses RBAC (access_level = 0)
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->hasRole('platform_admin')) {
            return response()->json([
                'success' => false,
                'message' => 'Unauthorized.',
            ], 403);
        }

        $submission = CredentialSubmission::with(['user', 'clinic'])->findOrFail($id);

        if (!in_array($submission->status, ['pending', 'under_review'])) {
            return response()->json([
                'success' => false,
                'message' => 'This submission has already been reviewed.',
            ], 400);
        }

        $validator = Validator::make($request->all(), [
            'rejection_reason' => 'required|string|max:1000',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'message' => 'Validation failed.',
                'errors' => $validator->errors(),
            ], 422);
        }

        try {
            // Update submission
            $submission->update([
                'status' => 'rejected',
                'reviewed_at' => now(),
                'reviewed_by' => $request->user()->id,
                'admin_notes' => $request->rejection_reason,
            ]);

            // Handle based on credential type
            if ($submission->credential_type === 'clinic') {
                // Reject the clinic
                if ($submission->clinic) {
                    $submission->clinic->reject($request->rejection_reason);
                }
            } else {
                // Update user approval status for dermatologists
                $submission->user->update([
                    'approval_status' => 'rejected',
                    'rejection_reason' => $request->rejection_reason,
                ]);

                // Also update dermatologist_status if this is an owner who is also a dermatologist
                if ($submission->user->is_also_dermatologist) {
                    $submission->user->update([
                        'dermatologist_status' => 'rejected',
                    ]);
                }
            }

            // Notify user
            $submission->user->notify(new CredentialRejectedNotification($submission));

            return response()->json([
                'success' => true,
                'data' => [
                    'user_id' => $submission->user_id,
                    'credential_type' => $submission->credential_type,
                    'approval_status' => 'rejected',
                    'rejection_reason' => $request->rejection_reason,
                    'reviewed_at' => $submission->reviewed_at,
                ],
                'message' => $submission->credential_type === 'clinic' 
                    ? 'Clinic rejected' 
                    : 'Credentials rejected',
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to reject credentials.',
                'error' => config('app.debug') ? $e->getMessage() : null,
            ], 500);
        }
    }
}
