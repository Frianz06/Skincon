<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\DermatologistProfile;
use App\Models\Patient;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Storage;
use Illuminate\Validation\Rule;

class ProfileController extends Controller
{
    /**
     * Get current user's profile
     */
    public function show(Request $request)
    {
        $user = $request->user();
        $user->load(['patient', 'clinics']);

        $data = [
            'id' => $user->id,
            'name' => $user->name,
            'email' => $user->email,
            'phone_number' => $user->phone_number,
            'date_of_birth' => $user->date_of_birth?->format('Y-m-d'),
            'gender' => $user->gender,
            'profile_photo_url' => $user->profile_photo_path
                ? Storage::url($user->profile_photo_path)
                : null,
            'user_type' => $user->user_type,
            'is_approved' => $user->is_approved,
            'approval_status' => $user->approval_status,
            'email_verified_at' => $user->email_verified_at,
        ];

        // Add patient-specific data if applicable
        if ($user->patient) {
            $data['patient'] = [
                'id' => $user->patient->id,
                'blood_type' => $user->patient->blood_type,
                'height' => $user->patient->height,
                'weight' => $user->patient->weight,
                'skin_type' => $user->patient->skin_type,
                'allergies' => $user->patient->allergies,
                'current_medications' => $user->patient->current_medications,
                'medical_conditions' => $user->patient->medical_conditions,
                'emergency_contact_name' => $user->patient->emergency_contact_name,
                'emergency_contact_phone' => $user->patient->emergency_contact_phone,
                'emergency_contact_relationship' => $user->patient->emergency_contact_relationship,
            ];
        }

        // Add dermatologist-specific data if applicable
        if ($user->hasRole('dermatologist')) {
            $dermatologistProfile = DermatologistProfile::where('user_id', $user->id)->first();

            $data['dermatologist'] = $dermatologistProfile ? [
                'specialties' => $dermatologistProfile->specialties ?? [],
                'bio' => $dermatologistProfile->bio,
                'years_of_experience' => $dermatologistProfile->years_of_experience,
                'consultation_fee' => $dermatologistProfile->consultation_fee,
                'is_accepting_patients' => $dermatologistProfile->is_accepting_patients ?? true,
            ] : [
                'specialties' => [],
                'bio' => null,
                'years_of_experience' => null,
                'consultation_fee' => null,
                'is_accepting_patients' => true,
            ];
        }

        return response()->json([
            'success' => true,
            'data' => $data,
        ]);
    }

    /**
     * Update user's basic profile
     */
    public function update(Request $request)
    {
        $user = $request->user();

        // Accept +63 / 63 / 9xx formats — normalise before validating
        if ($request->has('phone_number')) {
            $request->merge(['phone_number' => \App\Support\PhoneNumber::normalize($request->input('phone_number'))]);
        }

        $validated = $request->validate([
            'name' => ['sometimes', 'string', 'max:255'],
            'phone_number' => ['sometimes', 'nullable', 'string', 'regex:/^09\d{9}$/'],
            'date_of_birth' => ['sometimes', 'nullable', 'date', 'before:today'],
            'gender' => ['sometimes', 'nullable', Rule::in(['male', 'female', 'other'])],
            // Personal info, but stored on the patient record
            'educational_attainment' => ['sometimes', 'nullable', Rule::in(['elementary', 'high_school', 'senior_high_school', 'vocational', 'college', 'postgraduate'])],
        ]);

        $educationalAttainment = $validated['educational_attainment'] ?? null;
        unset($validated['educational_attainment']);

        $user->update($validated);

        if ($request->has('educational_attainment') && $user->user_type === 'patient') {
            $patient = $user->patient ?? Patient::create(['user_id' => $user->id]);
            $patient->update(['educational_attainment' => $educationalAttainment]);
        }

        return response()->json([
            'success' => true,
            'message' => 'Profile updated successfully.',
            'data' => [
                'user' => $user->fresh(),
            ],
        ]);
    }

    /**
     * Update patient-specific profile
     */
    public function updatePatientProfile(Request $request)
    {
        $user = $request->user();

        // Validate user is a patient
        if ($user->user_type !== 'patient') {
            return response()->json([
                'success' => false,
                'message' => 'Only patients can update patient profile.',
            ], 403);
        }

        $validated = $request->validate([
            'blood_type' => ['sometimes', 'nullable', Rule::in(['A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'])],
            'height' => ['sometimes', 'nullable', 'numeric', 'min:0', 'max:300'],
            'weight' => ['sometimes', 'nullable', 'numeric', 'min:0', 'max:500'],
            'skin_type' => ['sometimes', 'nullable', Rule::in(['type_1', 'type_2', 'type_3', 'type_4', 'type_5', 'type_6'])],
            'allergies' => ['sometimes', 'nullable', 'string', 'max:1000'],
            'current_medications' => ['sometimes', 'nullable', 'string', 'max:1000'],
            'medical_conditions' => ['sometimes', 'nullable', 'string', 'max:1000'],
            'emergency_contact_name' => ['sometimes', 'nullable', 'string', 'max:255'],
            'emergency_contact_phone' => ['sometimes', 'nullable', 'string', 'max:20'],
            'emergency_contact_relationship' => ['sometimes', 'nullable', 'string', 'max:100'],
        ]);

        // Get or create patient record
        $patient = $user->patient ?? Patient::create(['user_id' => $user->id]);
        $patient->update($validated);

        return response()->json([
            'success' => true,
            'message' => 'Patient profile updated successfully.',
            'data' => [
                'patient' => $patient->fresh(),
            ],
        ]);
    }

    /**
     * Update dermatologist-specific profile
     */
    public function updateDermatologistProfile(Request $request)
    {
        $user = $request->user();

        // Validate user is a dermatologist
        if (!$user->hasRole('dermatologist')) {
            return response()->json([
                'success' => false,
                'message' => 'Only dermatologists can update dermatologist profile.',
            ], 403);
        }

        $validated = $request->validate([
            'bio' => ['sometimes', 'nullable', 'string', 'max:2000'],
            'specialties' => ['sometimes', 'array'],
            'specialties.*' => ['string', 'max:100'],
            'years_of_experience' => ['sometimes', 'nullable', 'integer', 'min:0', 'max:70'],
            'consultation_fee' => ['sometimes', 'nullable', 'numeric', 'min:0', 'max:50000'],
            'is_accepting_patients' => ['sometimes', 'boolean'],
        ]);

        // Get or create dermatologist profile record
        $dermatologistProfile = DermatologistProfile::firstOrCreate(
            ['user_id' => $user->id],
            ['is_accepting_patients' => true]
        );
        $dermatologistProfile->update($validated);

        return response()->json([
            'success' => true,
            'message' => 'Dermatologist profile updated successfully.',
            'data' => [
                'dermatologist' => $dermatologistProfile->fresh(),
            ],
        ]);
    }

    /**
     * Upload profile photo
     */
    public function uploadPhoto(Request $request)
    {
        $request->validate([
            'photo' => ['required', 'image', 'mimes:jpeg,png,jpg,heic', 'max:5120'], // 5MB max
        ]);

        $user = $request->user();

        // Delete old photo if exists
        if ($user->profile_photo_path) {
            Storage::disk('public')->delete($user->profile_photo_path);
        }

        // Store new photo
        $path = $request->file('photo')->store('profile-photos', 'public');

        $user->update(['profile_photo_path' => $path]);

        return response()->json([
            'success' => true,
            'message' => 'Profile photo uploaded successfully.',
            'data' => [
                'profile_photo_url' => Storage::url($path),
            ],
        ]);
    }

    /**
     * Remove profile photo
     */
    public function removePhoto(Request $request)
    {
        $user = $request->user();

        if ($user->profile_photo_path) {
            Storage::disk('public')->delete($user->profile_photo_path);
            $user->update(['profile_photo_path' => null]);
        }

        return response()->json([
            'success' => true,
            'message' => 'Profile photo removed successfully.',
        ]);
    }

    /**
     * Change password
     */
    public function changePassword(Request $request)
    {
        $request->validate([
            'current_password' => ['required', 'string'],
            'password' => [
                'required',
                'string',
                'min:8',
                'confirmed',
                'regex:/^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]+$/',
            ],
        ], [
            'password.regex' => 'Password must contain at least 1 uppercase letter, 1 lowercase letter, 1 number, and 1 special character.',
        ]);

        $user = $request->user();

        // Verify current password
        if (!Hash::check($request->current_password, $user->password)) {
            return response()->json([
                'success' => false,
                'message' => 'Current password is incorrect.',
            ], 422);
        }

        $user->update(['password' => Hash::make($request->password)]);

        return response()->json([
            'success' => true,
            'message' => 'Password changed successfully.',
        ]);
    }

    /**
     * List the user's active sessions (Sanctum tokens).
     */
    public function sessions(Request $request)
    {
        $user = $request->user();
        $currentTokenId = $user->currentAccessToken()?->id;

        $sessions = $user->tokens()
            ->orderByDesc('last_used_at')
            ->get()
            ->map(fn ($token) => [
                'id' => $token->id,
                'name' => $token->name,
                'last_used_at' => $token->last_used_at?->toIso8601String(),
                'created_at' => $token->created_at?->toIso8601String(),
                'is_current' => $token->id === $currentTokenId,
            ]);

        return response()->json([
            'success' => true,
            'data' => $sessions,
        ]);
    }

    /**
     * Revoke a specific session (token).
     */
    public function revokeSession(Request $request, int $tokenId)
    {
        $user = $request->user();

        if ($user->currentAccessToken()?->id === $tokenId) {
            return response()->json([
                'success' => false,
                'message' => 'Cannot revoke the current session. Use logout instead.',
            ], 422);
        }

        $deleted = $user->tokens()->where('id', $tokenId)->delete();

        if (!$deleted) {
            return response()->json([
                'success' => false,
                'message' => 'Session not found.',
            ], 404);
        }

        return response()->json([
            'success' => true,
            'message' => 'Session revoked.',
        ]);
    }

    /**
     * Revoke all sessions except the current one.
     */
    public function revokeOtherSessions(Request $request)
    {
        $user = $request->user();
        $currentTokenId = $user->currentAccessToken()?->id;

        $user->tokens()->where('id', '!=', $currentTokenId)->delete();

        return response()->json([
            'success' => true,
            'message' => 'All other sessions have been logged out.',
        ]);
    }
}
