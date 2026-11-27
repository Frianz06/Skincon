<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Referral;
use App\Models\User;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class ReferralController extends Controller
{
    /**
     * List referrals for the current user (as referring or referred dermatologist, or as patient).
     */
    public function index(Request $request): JsonResponse
    {
        $user = $request->user();

        $query = Referral::with(['patient:id,name,email', 'referringDermatologist:id,name', 'referredDermatologist:id,name', 'consultation:id,consultation_number']);

        if ($user->hasRole('patient') || $user->user_type === 'patient') {
            $query->where('patient_id', $user->id);
        } else {
            // Dermatologist sees referrals they sent or received
            $query->where(function ($q) use ($user) {
                $q->where('referring_dermatologist_id', $user->id)
                  ->orWhere('referred_dermatologist_id', $user->id);
            });
        }

        if ($request->filled('status')) {
            $query->where('status', $request->status);
        }

        $referrals = $query->orderBy('created_at', 'desc')
            ->paginate($request->input('per_page', 15));

        return response()->json([
            'success' => true,
            'data' => $referrals,
        ]);
    }

    /**
     * Create a new referral (dermatologist refers a patient to another dermatologist).
     */
    public function store(Request $request): JsonResponse
    {
        $user = $request->user();

        $validated = $request->validate([
            'patient_id' => 'required|exists:users,id',
            'referred_dermatologist_id' => 'required|exists:users,id',
            'consultation_id' => 'nullable|exists:consultations,id',
            'reason' => 'required|string|max:1000',
            'clinical_notes' => 'nullable|string|max:2000',
            'urgency' => 'sometimes|in:routine,soon,urgent',
        ]);

        // Verify the referred dermatologist is actually a dermatologist
        $referredDoctor = User::find($validated['referred_dermatologist_id']);
        if (!$referredDoctor || (!$referredDoctor->hasRole('dermatologist') && !$referredDoctor->is_also_dermatologist)) {
            return response()->json([
                'success' => false,
                'message' => 'The referred user is not a dermatologist.',
            ], 422);
        }

        // Cannot refer to yourself
        if ($validated['referred_dermatologist_id'] == $user->id) {
            return response()->json([
                'success' => false,
                'message' => 'You cannot refer a patient to yourself.',
            ], 422);
        }

        $referral = Referral::create([
            'referral_number' => Referral::generateNumber(),
            'patient_id' => $validated['patient_id'],
            'referring_dermatologist_id' => $user->id,
            'referred_dermatologist_id' => $validated['referred_dermatologist_id'],
            'consultation_id' => $validated['consultation_id'] ?? null,
            'tenant_id' => $user->tenant_id,
            'reason' => $validated['reason'],
            'clinical_notes' => $validated['clinical_notes'] ?? null,
            'urgency' => $validated['urgency'] ?? 'routine',
            'status' => 'pending',
        ]);

        $referral->load(['patient:id,name,email', 'referringDermatologist:id,name', 'referredDermatologist:id,name']);

        return response()->json([
            'success' => true,
            'data' => $referral,
            'message' => 'Referral created successfully.',
        ], 201);
    }

    /**
     * Show a single referral.
     */
    public function show(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        $referral = Referral::with(['patient:id,name,email', 'referringDermatologist:id,name', 'referredDermatologist:id,name', 'consultation:id,consultation_number,status'])
            ->findOrFail($id);

        // Authorization: only involved parties can view
        $isInvolved = in_array($user->id, [
            $referral->patient_id,
            $referral->referring_dermatologist_id,
            $referral->referred_dermatologist_id,
        ]);

        if (!$user->bypassesRbac() && !$isInvolved) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        return response()->json([
            'success' => true,
            'data' => $referral,
        ]);
    }

    /**
     * Accept a referral (referred dermatologist accepts).
     */
    public function accept(Request $request, int $id): JsonResponse
    {
        $user = $request->user();
        $referral = Referral::findOrFail($id);

        if ($referral->referred_dermatologist_id !== $user->id && !$user->bypassesRbac()) {
            return response()->json(['success' => false, 'message' => 'Only the referred dermatologist can accept.'], 403);
        }

        if ($referral->status !== 'pending') {
            return response()->json(['success' => false, 'message' => 'This referral is no longer pending.'], 422);
        }

        $referral->update([
            'status' => 'accepted',
            'accepted_at' => now(),
        ]);

        $referral->load(['patient:id,name,email', 'referringDermatologist:id,name', 'referredDermatologist:id,name']);

        return response()->json([
            'success' => true,
            'data' => $referral,
            'message' => 'Referral accepted.',
        ]);
    }

    /**
     * Decline a referral.
     */
    public function decline(Request $request, int $id): JsonResponse
    {
        $user = $request->user();
        $referral = Referral::findOrFail($id);

        if ($referral->referred_dermatologist_id !== $user->id && !$user->bypassesRbac()) {
            return response()->json(['success' => false, 'message' => 'Only the referred dermatologist can decline.'], 403);
        }

        if ($referral->status !== 'pending') {
            return response()->json(['success' => false, 'message' => 'This referral is no longer pending.'], 422);
        }

        $validated = $request->validate([
            'decline_reason' => 'required|string|max:500',
        ]);

        $referral->update([
            'status' => 'declined',
            'declined_at' => now(),
            'decline_reason' => $validated['decline_reason'],
        ]);

        $referral->load(['patient:id,name,email', 'referringDermatologist:id,name', 'referredDermatologist:id,name']);

        return response()->json([
            'success' => true,
            'data' => $referral,
            'message' => 'Referral declined.',
        ]);
    }

    /**
     * Get list of dermatologists available for referral.
     */
    public function availableDermatologists(Request $request): JsonResponse
    {
        $user = $request->user();

        $dermatologists = User::where('id', '!=', $user->id)
            ->where(function ($q) {
                $q->where('user_type', 'dermatologist')
                  ->orWhere('is_also_dermatologist', true);
            })
            ->where(function ($q) {
                $q->where('dermatologist_status', 'approved')
                  ->orWhereHas('roles', function ($q2) {
                      $q2->where('name', 'dermatologist');
                  });
            })
            ->select('id', 'name', 'email', 'profile_photo_path')
            ->orderBy('name')
            ->limit(50)
            ->get()
            ->map(function ($doc) {
                return [
                    'id' => $doc->id,
                    'name' => $doc->name,
                    'email' => $doc->email,
                    'profile_picture' => $doc->profile_photo_path ? url('storage/' . $doc->profile_photo_path) : null,
                ];
            });

        return response()->json([
            'success' => true,
            'data' => $dermatologists,
        ]);
    }
}
