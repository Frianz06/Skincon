<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Http\Requests\LoginRequest;
use App\Http\Requests\RegisterRequest;
use App\Models\Clinic;
use App\Models\Patient;
use App\Models\User;
use Illuminate\Auth\Events\Registered;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Password;
use Illuminate\Support\Str;
use Spatie\Permission\PermissionRegistrar;

class AuthController extends Controller
{
    /**
     * Register a new user
     */
    public function register(RegisterRequest $request)
    {
        try {
            DB::beginTransaction();

            // Create user
            $user = User::create([
                'name' => $request->name,
                'email' => $request->email,
                'password' => Hash::make($request->password),
                'user_type' => $request->user_type,
                'phone_number' => $request->phone_number,
                'date_of_birth' => $request->date_of_birth,
                'gender' => $request->gender,
                'status' => 'active',
            ]);

            // Assign role based on user type
            $roleName = $request->user_type;
            $user->assignRole($roleName);

            // Handle specific user type setup
            switch ($request->user_type) {
                case 'patient':
                    // Create patient profile
                    Patient::create([
                        'user_id' => $user->id,
                    ]);
                    break;

                case 'owner':
                    // Owner registration - clinic will be created in setup wizard
                    // Set as pending until clinic is created and approved
                    $user->update([
                        'is_approved' => false,
                        'approval_status' => 'pending',
                        'is_also_dermatologist' => (bool) $request->is_also_dermatologist,
                    ]);
                    break;

                case 'branch_manager':
                case 'clinic_admin':
                    // Legacy: Create clinic and assign owner role
                    $clinic = Clinic::create([
                        'name' => $request->clinic_name,
                        'slug' => Str::slug($request->clinic_name . '-' . Str::random(6)),
                        'is_active' => false, // Inactive until approved
                    ]);

                    // Link user to clinic as owner
                    $clinic->users()->attach($user->id, [
                        'role_in_clinic' => 'owner',
                        'is_primary' => true,
                        'status' => 'active',
                    ]);

                    // Also assign dermatologist role if they want to conduct consultations
                    $user->assignRole('dermatologist');
                    break;

                case 'dermatologist':
                    // No additional setup needed, but needs approval
                    break;
            }

            DB::commit();

            // Send email verification
            event(new Registered($user));

            // Generate token
            $token = $user->createToken($request->device_name ?? 'mobile')->plainTextToken;

            return response()->json([
                'success' => true,
                'message' => 'Registration successful. Please check your email to verify your account.',
                'data' => [
                    'user' => [
                        'id' => $user->id,
                        'name' => $user->name,
                        'email' => $user->email,
                        'user_type' => $user->user_type,
                        'is_approved' => $user->is_approved,
                        'approval_status' => $user->approval_status,
                        'email_verified_at' => $user->email_verified_at,
                        'needs_verification' => $user->needsApproval(),
                        'roles' => $user->getRoleNames(),
                        'permissions' => $user->getAllPermissions()->pluck('name'),
                    ],
                    'token' => $token,
                    'token_type' => 'Bearer',
                ],
            ], 201);

        } catch (\Exception $e) {
            DB::rollBack();

            return response()->json([
                'success' => false,
                'message' => 'Registration failed. Please try again.',
                'error' => config('app.debug') ? $e->getMessage() : null,
            ], 500);
        }
    }

    /**
     * Login user
     */
    public function login(LoginRequest $request)
    {
        $user = User::where('email', $request->email)->first();

        if (!$user || !Hash::check($request->password, $user->password)) {
            return response()->json([
                'success' => false,
                'message' => 'Invalid credentials.',
            ], 401);
        }

        // Check if account is suspended
        if ($user->status === 'suspended') {
            return response()->json([
                'success' => false,
                'message' => 'Your account has been suspended. Please contact support.',
            ], 403);
        }

        // Update last login
        $user->update(['last_login_at' => now()]);

        // Clear Spatie permission cache to ensure fresh permissions
        app(PermissionRegistrar::class)->forgetCachedPermissions();

        // Generate token
        $token = $user->createToken($request->device_name ?? 'mobile')->plainTextToken;

        // Load relations for complete user data
        $user->load(['clinics', 'ownedClinic', 'tenant']);

        // Load owned clinic for owner users
        $ownedClinic = null;
        if ($user->hasRole('owner') || $user->user_type === 'owner') {
            $clinic = $user->ownedClinic;
            if ($clinic) {
                $ownedClinic = [
                    'id' => $clinic->id,
                    'name' => $clinic->name,
                    'setup_status' => $clinic->setup_status,
                    'is_approved' => $clinic->is_approved,
                ];
            }
        }

        // Build tenant info
        $tenantInfo = null;
        if ($user->tenant) {
            $tenantInfo = [
                'id' => $user->tenant->id,
                'name' => $user->tenant->name,
                'slug' => $user->tenant->slug,
                'subscription_plan' => $user->tenant->subscription_plan,
                'is_active' => $user->tenant->is_active,
            ];
        }

        return response()->json([
            'success' => true,
            'message' => 'Login successful.',
            'data' => [
                'user' => [
                    'id' => $user->id,
                    'name' => $user->name,
                    'email' => $user->email,
                    'user_type' => $user->user_type,
                    'access_level' => $user->access_level,
                    'tenant_id' => $user->tenant_id,
                    'is_approved' => $user->is_approved,
                    'approval_status' => $user->approval_status,
                    'email_verified_at' => $user->email_verified_at,
                    'needs_verification' => $user->needsApproval(),
                    'dermatologist_status' => $user->dermatologist_status,
                    'is_also_dermatologist' => (bool) $user->is_also_dermatologist,
                    'roles' => $user->getRoleNames(),
                    'permissions' => $user->getAllPermissions()->pluck('name'),
                    'clinics' => $user->clinics,
                    'owned_clinic' => $ownedClinic,
                    'tenant' => $tenantInfo,
                ],
                'token' => $token,
                'token_type' => 'Bearer',
            ],
        ]);
    }

    /**
     * Logout user (revoke current token)
     */
    public function logout(Request $request)
    {
        $request->user()->currentAccessToken()->delete();

        return response()->json([
            'success' => true,
            'message' => 'Logged out successfully.',
        ]);
    }

    /**
     * Get authenticated user profile
     */
    public function me(Request $request)
    {
        $user = $request->user();

        // Clear Spatie permission cache to ensure fresh roles/permissions
        app(PermissionRegistrar::class)->forgetCachedPermissions();

        $user->load(['patient', 'clinics', 'ownedClinic', 'tenant']);

        // Load owned clinic for owner users
        $ownedClinic = null;
        if ($user->hasRole('owner') || $user->user_type === 'owner') {
            $clinic = $user->ownedClinic;
            if ($clinic) {
                $ownedClinic = [
                    'id' => $clinic->id,
                    'name' => $clinic->name,
                    'setup_status' => $clinic->setup_status,
                    'is_approved' => $clinic->is_approved,
                ];
            }
        }

        // Load tenant information for multi-tenancy frontend support
        $tenantInfo = null;
        if ($user->tenant) {
            $tenantInfo = [
                'id' => $user->tenant->id,
                'name' => $user->tenant->name,
                'slug' => $user->tenant->slug,
                'subscription_plan' => $user->tenant->subscription_plan,
                'is_active' => $user->tenant->is_active,
            ];
        }

        return response()->json([
            'success' => true,
            'data' => [
                'user' => [
                    'id' => $user->id,
                    'name' => $user->name,
                    'email' => $user->email,
                    'user_type' => $user->user_type,
                    'access_level' => $user->access_level,
                    'tenant_id' => $user->tenant_id,
                    'phone_number' => $user->phone_number,
                    'profile_photo_path' => $user->profile_photo_path,
                    'date_of_birth' => $user->date_of_birth,
                    'gender' => $user->gender,
                    'is_approved' => $user->is_approved,
                    'approval_status' => $user->approval_status,
                    'email_verified_at' => $user->email_verified_at,
                    'needs_verification' => $user->needsApproval(),
                    'dermatologist_status' => $user->dermatologist_status,
                    'is_also_dermatologist' => (bool) $user->is_also_dermatologist,
                    'roles' => $user->getRoleNames(),
                    'permissions' => $user->getAllPermissions()->pluck('name'),
                    'patient' => $user->patient,
                    'clinics' => $user->clinics,
                    'owned_clinic' => $ownedClinic,
                    'tenant' => $tenantInfo,
                ],
            ],
        ]);
    }

    /**
     * Send password reset link to email
     */
    public function forgotPassword(Request $request)
    {
        $request->validate(['email' => 'required|email']);

        $status = Password::sendResetLink($request->only('email'));

        if ($status === Password::RESET_LINK_SENT) {
            return response()->json([
                'success' => true,
                'message' => 'Password reset link sent to your email.',
            ]);
        }

        return response()->json([
            'success' => false,
            'message' => 'Unable to send reset link. Please check the email address.',
        ], 422);
    }

    /**
     * Reset password using token
     */
    public function resetPassword(Request $request)
    {
        $request->validate([
            'token'    => 'required',
            'email'    => 'required|email',
            'password' => 'required|min:8|confirmed',
        ]);

        $status = Password::reset(
            $request->only('email', 'password', 'password_confirmation', 'token'),
            function (User $user, string $password) {
                $user->forceFill(['password' => Hash::make($password)])->save();
                $user->tokens()->delete();
            }
        );

        if ($status === Password::PASSWORD_RESET) {
            return response()->json([
                'success' => true,
                'message' => 'Password has been reset successfully. You can now log in.',
            ]);
        }

        return response()->json([
            'success' => false,
            'message' => 'Invalid or expired reset token. Please request a new password reset.',
        ], 422);
    }

    /**
     * Resend email verification
     */
    public function resendVerification(Request $request)
    {
        \Log::info('Resend verification request', [
            'user_id' => $request->user() ? $request->user()->id : null,
            'has_bearer' => $request->bearerToken() ? 'yes' : 'no',
            'token_preview' => $request->bearerToken() ? substr($request->bearerToken(), 0, 20) . '...' : null,
        ]);

        $user = $request->user();

        if (!$user) {
            return response()->json([
                'success' => false,
                'message' => 'User not authenticated.',
            ], 401);
        }

        if ($user->hasVerifiedEmail()) {
            return response()->json([
                'success' => false,
                'message' => 'Email already verified.',
            ], 400);
        }

        $user->sendEmailVerificationNotification();

        \Log::info('Verification email queued', ['user_id' => $user->id]);

        return response()->json([
            'success' => true,
            'message' => 'Verification email sent.',
        ]);
    }

    /**
     * Verify email
     */
    public function verifyEmail(Request $request, $id, $hash)
    {
        $user = User::findOrFail($id);

        if (!hash_equals((string) $hash, sha1($user->getEmailForVerification()))) {
            return response()->json([
                'success' => false,
                'message' => 'Invalid verification link.',
            ], 400);
        }

        if ($user->hasVerifiedEmail()) {
            return response()->json([
                'success' => false,
                'message' => 'Email already verified.',
            ], 400);
        }

        $user->markEmailAsVerified();

        return response()->json([
            'success' => true,
            'message' => 'Email verified successfully.',
        ]);
    }
}
