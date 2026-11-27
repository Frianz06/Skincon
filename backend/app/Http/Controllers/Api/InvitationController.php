<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\ClinicInvitation;
use App\Models\HrEmployee;
use App\Models\User;
use App\Services\HrEmployeeService;
use App\Notifications\ClinicInvitationNotification;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Notification;
use Illuminate\Support\Facades\Storage;

class InvitationController extends Controller
{
    /**
     * List all invitations sent by the clinic owner.
     */
    public function index(Request $request): JsonResponse
    {
        $user = $request->user();
        
        // Super admin or users with access_level = 0 can see all invitations
        if ($user->bypassesRbac()) {
            $clinicId = $request->query('clinic_id');
            
            $query = ClinicInvitation::with(['inviter:id,name', 'clinic:id,name']);
            
            if ($clinicId) {
                $query->where('clinic_id', $clinicId);
            }
            
            $invitations = $query->orderBy('created_at', 'desc')
                ->get()
                ->map(function ($invitation) {
                    return [
                        'id' => $invitation->id,
                        'email' => $invitation->email,
                        'first_name' => $invitation->first_name,
                        'last_name' => $invitation->last_name,
                        'role' => $invitation->role,
                        'status' => $invitation->status,
                        'expires_at' => $invitation->expires_at,
                        'is_expired' => $invitation->isExpired(),
                        'accepted_at' => $invitation->accepted_at,
                        'created_at' => $invitation->created_at,
                        'inviter' => $invitation->inviter ? $invitation->inviter->name : null,
                        'clinic' => $invitation->clinic ? $invitation->clinic->name : null,
                    ];
                });

            return response()->json([
                'success' => true,
                'data' => $invitations,
            ]);
        }
        
        // Get user's clinic (owned or invited)
        $clinic = $user->clinic;

        if (!$clinic) {
            return response()->json([
                'success' => false,
                'message' => 'You are not associated with any clinic.',
            ], 403);
        }

        $invitations = $clinic->invitations()
            ->with('inviter:id,name')
            ->orderBy('created_at', 'desc')
            ->get()
            ->map(function ($invitation) {
                return [
                    'id' => $invitation->id,
                    'email' => $invitation->email,
                    'first_name' => $invitation->first_name,
                    'last_name' => $invitation->last_name,
                    'role' => $invitation->role,
                    'status' => $invitation->status,
                    'expires_at' => $invitation->expires_at,
                    'is_expired' => $invitation->isExpired(),
                    'accepted_at' => $invitation->accepted_at,
                    'created_at' => $invitation->created_at,
                    'inviter' => $invitation->inviter ? $invitation->inviter->name : null,
                ];
            });

        return response()->json([
            'success' => true,
            'data' => $invitations,
        ]);
    }

    /**
     * Send a new invitation.
     */
    public function store(Request $request): JsonResponse
    {
        $user = $request->user();

        // Super admin cannot send invitations — this is a clinic-level operation
        if ($user->bypassesRbac() && !$user->clinic) {
            return response()->json([
                'success' => false,
                'message' => 'Platform administrators cannot send invitations on behalf of clinics.',
            ], 403);
        }

        // Get user's clinic (owned or invited)
        $clinic = $user->clinic;

        if (!$clinic) {
            return response()->json([
                'success' => false,
                'message' => 'You are not associated with any clinic.',
            ], 403);
        }

        $validated = $request->validate([
            'email' => 'required|email|max:255',
            'first_name' => 'nullable|string|max:100',
            'last_name' => 'nullable|string|max:100',
            'role' => 'required|string|max:255',
            'message' => 'nullable|string|max:500',
        ]);

        // Validate role is accessible by this tenant (system clinic roles + custom tenant roles)
        $tenantId = $user->tenant_id ?? $clinic->tenant_id;
        $roleExists = \App\Models\Role::accessibleByTenant($tenantId)
            ->where('name', $validated['role'])
            ->exists();

        if (!$roleExists) {
            return response()->json([
                'success' => false,
                'message' => 'The selected role is invalid or not available for your organization.',
            ], 422);
        }

        if (!$clinic->isApproved()) {
            return response()->json([
                'success' => false,
                'message' => 'The clinic must be approved before staff can be invited.',
            ], 403);
        }

        // Check if email already has a pending invitation
        $existingInvitation = $clinic->invitations()
            ->where('email', $validated['email'])
            ->where('status', 'pending')
            ->where('expires_at', '>', now())
            ->first();

        if ($existingInvitation) {
            return response()->json([
                'success' => false,
                'message' => 'An invitation has already been sent to this email.',
            ], 400);
        }

        // Check if user already exists and is part of this clinic
        $existingUser = User::where('email', $validated['email'])
            ->where('invited_by_clinic_id', $clinic->id)
            ->first();

        if ($existingUser) {
            return response()->json([
                'success' => false,
                'message' => 'This user is already part of your clinic.',
            ], 400);
        }

        try {
            $invitation = ClinicInvitation::create([
                'clinic_id' => $clinic->id,
                'email' => $validated['email'],
                'invited_by' => $user->id,
                'role' => $validated['role'],
                'first_name' => $validated['first_name'] ?? null,
                'last_name' => $validated['last_name'] ?? null,
                'message' => $validated['message'] ?? null,
            ]);

            // Send invitation email
            Notification::route('mail', $validated['email'])
                ->notify(new ClinicInvitationNotification($invitation));

            return response()->json([
                'success' => true,
                'message' => 'Invitation sent successfully.',
                'data' => [
                    'id' => $invitation->id,
                    'email' => $invitation->email,
                    'role' => $invitation->role,
                    'expires_at' => $invitation->expires_at,
                ],
            ], 201);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to send invitation.',
                'error' => config('app.debug') ? $e->getMessage() : null,
            ], 500);
        }
    }

    /**
     * Resend an invitation.
     */
    public function resend(Request $request, int $id): JsonResponse
    {
        $user = $request->user();
        
        // Super admin can resend any invitation
        if ($user->bypassesRbac()) {
            $invitation = ClinicInvitation::find($id);
        } else {
            // Get user's clinic (owned or invited)
            $clinic = $user->clinic;

            if (!$clinic) {
                return response()->json([
                    'success' => false,
                    'message' => 'You are not associated with any clinic.',
                ], 403);
            }

            $invitation = $clinic->invitations()->find($id);
        }

        if (!$invitation) {
            return response()->json([
                'success' => false,
                'message' => 'Invitation not found.',
            ], 404);
        }

        if ($invitation->status !== 'pending') {
            return response()->json([
                'success' => false,
                'message' => 'Only pending invitations can be resent.',
            ], 400);
        }

        // Extend expiration
        $invitation->update([
            'expires_at' => now()->addDays(7),
        ]);

        // Resend email
        Notification::route('mail', $invitation->email)
            ->notify(new ClinicInvitationNotification($invitation));

        return response()->json([
            'success' => true,
            'message' => 'Invitation resent successfully.',
        ]);
    }

    /**
     * Cancel an invitation.
     */
    public function destroy(Request $request, int $id): JsonResponse
    {
        $user = $request->user();
        
        // Super admin can cancel any invitation
        if ($user->bypassesRbac()) {
            $invitation = ClinicInvitation::find($id);
        } else {
            // Get user's clinic (owned or invited)
            $clinic = $user->clinic;

            if (!$clinic) {
                return response()->json([
                    'success' => false,
                    'message' => 'You are not associated with any clinic.',
                ], 403);
            }

            $invitation = $clinic->invitations()->find($id);
        }

        if (!$invitation) {
            return response()->json([
                'success' => false,
                'message' => 'Invitation not found.',
            ], 404);
        }

        if ($invitation->status !== 'pending') {
            return response()->json([
                'success' => false,
                'message' => 'Only pending invitations can be cancelled.',
            ], 400);
        }

        $invitation->cancel();

        return response()->json([
            'success' => true,
            'message' => 'Invitation cancelled.',
        ]);
    }

    /**
     * Verify an invitation token (public route).
     */
    public function verify(string $token): JsonResponse
    {
        $invitation = ClinicInvitation::where('token', $token)->first();

        if (!$invitation) {
            return response()->json([
                'success' => false,
                'message' => 'Invalid invitation link.',
            ], 404);
        }

        if ($invitation->status !== 'pending') {
            return response()->json([
                'success' => false,
                'message' => 'This invitation has already been ' . $invitation->status . '.',
            ], 400);
        }

        if ($invitation->isExpired()) {
            $invitation->markAsExpired();
            return response()->json([
                'success' => false,
                'message' => 'This invitation has expired. Please contact the clinic owner for a new invitation.',
            ], 400);
        }

        return response()->json([
            'success' => true,
            'data' => [
                'email' => $invitation->email,
                'first_name' => $invitation->first_name,
                'last_name' => $invitation->last_name,
                'role' => $invitation->role,
                'clinic' => $invitation->clinic ? [
                    'id' => $invitation->clinic->id,
                    'name' => $invitation->clinic->name,
                ] : null,
                'clinic_name' => $invitation->clinic?->name,
                'inviter' => $invitation->inviter ? $invitation->inviter->name : null,
                'inviter_name' => $invitation->inviter?->name,
                'message' => $invitation->message,
            ],
        ]);
    }

    /**
     * Accept an invitation and register (public route).
     */
    public function accept(Request $request, string $token): JsonResponse
    {
        $invitation = ClinicInvitation::where('token', $token)->first();

        if (!$invitation || !$invitation->isValid()) {
            return response()->json([
                'success' => false,
                'message' => 'Invalid or expired invitation.',
            ], 400);
        }

        if ($request->has('phone_number')) {
            $request->merge(['phone_number' => \App\Support\PhoneNumber::normalize($request->input('phone_number'))]);
        }

        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'password' => 'required|string|min:8|confirmed',
            'phone_number' => ['nullable', 'string', 'regex:/^09\d{9}$/'],
        ]);

        // Check if email already registered
        if (User::where('email', $invitation->email)->exists()) {
            return response()->json([
                'success' => false,
                'message' => 'An account with this email already exists.',
            ], 400);
        }

        try {
            DB::beginTransaction();

            // Determine user type based on role
            $userType = $invitation->role === 'dermatologist' ? 'dermatologist' : 'staff';

            // Get tenant_id from the clinic
            $tenantId = $invitation->clinic->tenant_id;

            // Create user
            $user = User::create([
                'name' => $validated['name'],
                'email' => $invitation->email,
                'password' => Hash::make($validated['password']),
                'user_type' => $userType,
                'phone_number' => $validated['phone_number'] ?? null,
                'tenant_id' => $tenantId,
                'invited_by_clinic_id' => $invitation->clinic_id,
                'invited_by_user_id' => $invitation->invited_by,
                'status' => 'active',
                // Dermatologists need credential approval, staff is approved immediately
                'is_approved' => $userType !== 'dermatologist',
                'approval_status' => $userType !== 'dermatologist' ? 'approved' : 'pending',
            ]);

            // Mark email as verified — accepting via email invitation proves ownership
            $user->markEmailAsVerified();

            // Assign role
            $user->assignRole($invitation->role);

            // Add to clinic_users pivot
            $invitation->clinic->users()->attach($user->id, [
                'role_in_clinic' => $invitation->role,
                'is_primary' => false,
                'status' => 'active',
                'joined_at' => now(),
            ]);

            // Auto-create DermatologistProfile for dermatologist invitees
            if ($userType === 'dermatologist') {
                \App\Models\DermatologistProfile::create([
                    'user_id' => $user->id,
                    'is_accepting_patients' => true,
                ]);
            }

            // Auto-create HR employee record
            HrEmployeeService::createForUser($user);

            // Mark invitation as accepted
            $invitation->markAsAccepted();

            DB::commit();

            // No email verification needed — accepting the invitation proves email ownership

            $responseData = [
                'user' => [
                    'id' => $user->id,
                    'name' => $user->name,
                    'email' => $user->email,
                    'user_type' => $user->user_type,
                    'is_approved' => $user->is_approved,
                    'needs_credentials' => $userType === 'dermatologist',
                ],
                'clinic' => [
                    'id' => $invitation->clinic->id,
                    'name' => $invitation->clinic->name,
                ],
            ];

            // Only generate auth token for dermatologists (they need to submit credentials immediately)
            if ($userType === 'dermatologist') {
                $token = $user->createToken('web')->plainTextToken;
                $responseData['token'] = $token;
                $responseData['token_type'] = 'Bearer';
            }

            return response()->json([
                'success' => true,
                'message' => 'Account created successfully. Please log in to continue.',
                'data' => $responseData,
            ], 201);
        } catch (\Exception $e) {
            DB::rollBack();

            return response()->json([
                'success' => false,
                'message' => 'Failed to create account.',
                'error' => config('app.debug') ? $e->getMessage() : null,
            ], 500);
        }
    }

    /**
     * Get team members for the clinic.
     */
    public function teamMembers(Request $request): JsonResponse
    {
        $user = $request->user();
        
        // Super admin or users with access_level = 0 can see all team members
        if ($user->bypassesRbac()) {
            $clinicId = $request->query('clinic_id');
            
            if ($clinicId) {
                // Get specific clinic team members
                $clinic = \App\Models\Clinic::with('owner')->find($clinicId);
                
                if (!$clinic) {
                    return response()->json([
                        'success' => false,
                        'message' => 'Clinic not found.',
                    ], 404);
                }
                
                $members = $clinic->staffMembers()
                    ->with(['credentialSubmission', 'hrEmployee.position'])
                    ->get()
                    ->map(function ($member) {
                        return $this->mapTeamMember($member);
                    });
                
                $ownerUser = $clinic->ownerUser;
                if ($ownerUser) {
                    $ownerUser->load(['hrEmployee.position']);
                    $owner = array_merge($this->mapTeamMember($ownerUser), [
                        'user_type' => 'owner',
                        'is_owner' => true,
                    ]);
                } else {
                    $owner = null;
                }

                return response()->json([
                    'success' => true,
                    'data' => [
                        'owner' => $owner,
                        'members' => $members,
                        'clinic' => [
                            'id' => $clinic->id,
                            'name' => $clinic->name,
                        ],
                    ],
                ]);
            }
            
            // Return all users grouped by clinic
            $allMembers = User::whereNotNull('invited_by_clinic_id')
                ->with(['invitedClinic:id,name', 'hrEmployee.position'])
                ->get()
                ->map(function ($member) {
                    $data = $this->mapTeamMember($member);
                    $data['clinic'] = $member->invitedClinic ? [
                        'id' => $member->invitedClinic->id,
                        'name' => $member->invitedClinic->name,
                    ] : null;
                    return $data;
                });
            
            return response()->json([
                'success' => true,
                'data' => $allMembers,
            ]);
        }
        
        // Get user's clinic (owned or invited)
        $clinic = $user->clinic;

        if (!$clinic) {
            return response()->json([
                'success' => false,
                'message' => 'You are not associated with any clinic.',
            ], 403);
        }

        $members = $clinic->staffMembers()
            ->with(['credentialSubmission', 'hrEmployee.position'])
            ->get()
            ->map(function ($member) {
                return $this->mapTeamMember($member);
            });

        // Get owner info from clinic
        $ownerUser = $clinic->ownerUser;
        if ($ownerUser) {
            $ownerUser->load(['hrEmployee.position']);
            $owner = array_merge($this->mapTeamMember($ownerUser), [
                'user_type' => 'owner',
                'is_owner' => true,
            ]);
        } else {
            $owner = null;
        }

        return response()->json([
            'success' => true,
            'data' => [
                'owner' => $owner,
                'members' => $members,
            ],
        ]);
    }

    /**
     * Remove a team member.
     */
    public function removeMember(Request $request, int $memberId): JsonResponse
    {
        $user = $request->user();

        // Super admin cannot remove clinic staff — this is a clinic-level operation
        if ($user->bypassesRbac() && !$user->clinic) {
            return response()->json([
                'success' => false,
                'message' => 'Platform administrators cannot remove clinic staff.',
            ], 403);
        }

        // Get user's clinic (owned or invited)
        $clinic = $user->clinic;

        if (!$clinic) {
            return response()->json([
                'success' => false,
                'message' => 'You are not associated with any clinic.',
            ], 403);
        }

        $member = User::where('id', $memberId)
            ->where('invited_by_clinic_id', $clinic->id)
            ->first();

        if (!$member) {
            return response()->json([
                'success' => false,
                'message' => 'Team member not found.',
            ], 404);
        }

        // Prevent non-owners from removing themselves
        if ($member->id === $user->id) {
            return response()->json([
                'success' => false,
                'message' => 'You cannot remove yourself from the team.',
            ], 403);
        }

        // Remove from clinic
        if ($clinic) {
            $clinic->users()->detach($member->id);
        }
        $member->update([
            'invited_by_clinic_id' => null,
            'status' => 'inactive',
        ]);

        return response()->json([
            'success' => true,
            'message' => 'Team member removed.',
        ]);
    }

    /**
     * Update a team member's details (name, phone, role).
     */
    public function updateMember(Request $request, int $memberId): JsonResponse
    {
        $user = $request->user();

        if ($request->has('phone_number')) {
            $request->merge(['phone_number' => \App\Support\PhoneNumber::normalize($request->input('phone_number'))]);
        }

        $validated = $request->validate([
            'name' => 'sometimes|string|max:255',
            'phone_number' => ['sometimes', 'nullable', 'string', 'regex:/^09\d{9}$/'],
            'role_id' => 'sometimes|nullable|exists:roles,id',
        ]);

        // Super admin cannot update clinic staff — this is a clinic-level operation
        if ($user->bypassesRbac() && !$user->clinic) {
            return response()->json([
                'success' => false,
                'message' => 'Platform administrators cannot update clinic staff.',
            ], 403);
        }

        // Find the member within user's clinic
        $clinic = $user->clinic;

        if (!$clinic) {
            return response()->json([
                'success' => false,
                'message' => 'You are not associated with any clinic.',
            ], 403);
        }

        $member = User::where('id', $memberId)
            ->where('invited_by_clinic_id', $clinic->id)
            ->first();

        if (!$member) {
            return response()->json([
                'success' => false,
                'message' => 'Team member not found.',
            ], 404);
        }

        // Prevent editing the owner's role
        if (isset($validated['role_id']) && $member->hasRole('owner')) {
            return response()->json([
                'success' => false,
                'message' => 'Cannot change the owner\'s role.',
            ], 403);
        }

        try {
            DB::beginTransaction();

            // Update basic fields
            if (isset($validated['name'])) {
                $member->name = $validated['name'];
            }
            if (array_key_exists('phone_number', $validated)) {
                $member->phone_number = $validated['phone_number'];
            }
            $member->save();

            // Handle role change
            if (isset($validated['role_id'])) {
                $newRole = \Spatie\Permission\Models\Role::find($validated['role_id']);

                if ($newRole) {
                    // Remove all current roles (except owner)
                    $currentRoles = $member->roles->pluck('name')->toArray();
                    foreach ($currentRoles as $roleName) {
                        if ($roleName !== 'owner') {
                            $member->removeRole($roleName);
                        }
                    }

                    // Assign new role
                    $member->assignRole($newRole->name);

                    // Update user_type based on role
                    $member->user_type = $newRole->name === 'dermatologist' ? 'dermatologist' : 'staff';
                    $member->save();

                    // Update clinic_users pivot
                    $clinicId = $member->invited_by_clinic_id;
                    if ($clinicId) {
                        DB::table('clinic_users')
                            ->where('user_id', $member->id)
                            ->where('clinic_id', $clinicId)
                            ->update(['role_in_clinic' => $newRole->name]);
                    }
                }
            }

            DB::commit();

            // Reload relationships for response
            $member->load(['roles', 'hrEmployee.position']);

            return response()->json([
                'success' => true,
                'message' => 'Team member updated successfully.',
                'data' => $this->mapTeamMember($member),
            ]);
        } catch (\Exception $e) {
            DB::rollBack();

            return response()->json([
                'success' => false,
                'message' => 'Failed to update team member.',
                'error' => config('app.debug') ? $e->getMessage() : null,
            ], 500);
        }
    }

    /**
     * Map a user to a standardized team member array with HR employee data.
     */
    private function mapTeamMember(User $member): array
    {
        $data = [
            'id' => $member->id,
            'name' => $member->name,
            'email' => $member->email,
            'user_type' => $member->user_type,
            'roles' => $member->roles->map(fn($r) => ['id' => $r->id, 'name' => $r->name])->values(),
            'phone_number' => $member->phone_number,
            'is_approved' => $member->is_approved,
            'approval_status' => $member->approval_status,
            'dermatologist_status' => $member->dermatologist_status,
            'profile_photo_url' => $member->profile_photo_path
                ? Storage::url($member->profile_photo_path)
                : null,
            'created_at' => $member->created_at,
            'hr_employee' => null,
        ];

        if ($member->relationLoaded('hrEmployee') && $member->hrEmployee) {
            $emp = $member->hrEmployee;
            $data['hr_employee'] = [
                'id' => $emp->id,
                'employee_number' => $emp->employee_number,
                'position' => $emp->position ? [
                    'id' => $emp->position->id,
                    'title' => $emp->position->title,
                ] : null,
                'employment_type' => $emp->employment_type,
                'employment_status' => $emp->employment_status,
                'date_hired' => $emp->date_hired?->toDateString(),
                'basic_salary' => $emp->basic_salary,
            ];
        }

        return $data;
    }
}
