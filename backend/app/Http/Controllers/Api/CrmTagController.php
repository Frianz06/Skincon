<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\CrmTag;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class CrmTagController extends Controller
{
    public function index(Request $request): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('view_crm_customers')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $tags = CrmTag::where('tenant_id', $user->tenant_id)
            ->withCount('customers')
            ->orderBy('name')
            ->get();

        return response()->json(['success' => true, 'data' => $tags]);
    }

    public function store(Request $request): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('manage_crm_tags')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $validated = $request->validate([
            'name' => 'required|string|max:100',
            'color' => 'nullable|string|max:20',
            'description' => 'nullable|string|max:255',
        ]);

        $validated['tenant_id'] = $user->tenant_id;
        $tag = CrmTag::create($validated);

        return response()->json(['success' => true, 'data' => $tag, 'message' => 'Tag created.'], 201);
    }

    public function update(Request $request, int $id): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('manage_crm_tags')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $tag = CrmTag::where('tenant_id', $user->tenant_id)->findOrFail($id);
        $validated = $request->validate([
            'name' => 'sometimes|string|max:100',
            'color' => 'nullable|string|max:20',
            'description' => 'nullable|string|max:255',
        ]);

        $tag->update($validated);

        return response()->json(['success' => true, 'data' => $tag, 'message' => 'Tag updated.']);
    }

    public function destroy(Request $request, int $id): JsonResponse
    {
        $user = $request->user();
        if (!$user->bypassesRbac() && !$user->can('manage_crm_tags')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $tag = CrmTag::where('tenant_id', $user->tenant_id)->findOrFail($id);
        $tag->customers()->detach();
        $tag->delete();

        return response()->json(['success' => true, 'message' => 'Tag deleted.']);
    }
}
