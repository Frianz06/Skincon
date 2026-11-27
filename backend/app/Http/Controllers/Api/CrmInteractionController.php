<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\CrmInteraction;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class CrmInteractionController extends Controller
{
    public function index(Request $request): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('view_crm_interactions')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $query = CrmInteraction::with(['customer', 'user'])
            ->where('tenant_id', $user->tenant_id);

        if ($request->filled('customer_id')) {
            $query->where('customer_id', $request->customer_id);
        }
        if ($request->filled('type')) {
            $query->byType($request->type);
        }
        if ($request->filled('date_from')) {
            $query->where('interaction_date', '>=', $request->date_from);
        }
        if ($request->filled('date_to')) {
            $query->where('interaction_date', '<=', $request->date_to);
        }

        $interactions = $query->orderByDesc('interaction_date')
            ->orderByDesc('created_at')
            ->paginate($request->get('per_page', 15));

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

    public function store(Request $request): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('manage_crm_interactions')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $validated = $request->validate([
            'customer_id' => 'required|exists:crm_customers,id',
            'type' => 'required|in:note,call,email,consultation,order,appointment,support_chat,other',
            'subject' => 'nullable|string|max:255',
            'notes' => 'nullable|string',
            'interaction_date' => 'nullable|date',
            'next_follow_up_date' => 'nullable|date',
        ]);

        $validated['tenant_id'] = $user->tenant_id;
        $validated['user_id'] = $user->id;
        $validated['interaction_date'] = $validated['interaction_date'] ?? now();

        $interaction = CrmInteraction::create($validated);

        return response()->json([
            'success' => true,
            'data' => $interaction->load(['customer', 'user']),
            'message' => 'Interaction logged.',
        ], 201);
    }

    public function update(Request $request, int $id): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('manage_crm_interactions')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $interaction = CrmInteraction::where('tenant_id', $user->tenant_id)->findOrFail($id);
        $validated = $request->validate([
            'type' => 'sometimes|in:note,call,email,consultation,order,appointment,support_chat,other',
            'subject' => 'nullable|string|max:255',
            'notes' => 'nullable|string',
            'interaction_date' => 'nullable|date',
            'next_follow_up_date' => 'nullable|date',
        ]);

        $interaction->update($validated);

        return response()->json([
            'success' => true,
            'data' => $interaction->load(['customer', 'user']),
            'message' => 'Interaction updated.',
        ]);
    }

    public function destroy(Request $request, int $id): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('manage_crm_interactions')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $interaction = CrmInteraction::where('tenant_id', $user->tenant_id)->findOrFail($id);
        $interaction->delete();

        return response()->json(['success' => true, 'message' => 'Interaction deleted.']);
    }
}
