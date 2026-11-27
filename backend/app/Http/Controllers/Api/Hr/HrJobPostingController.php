<?php

namespace App\Http\Controllers\Api\Hr;

use App\Http\Controllers\Controller;
use App\Models\HrJobPosting;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class HrJobPostingController extends Controller
{
    /**
     * List job postings (tenant-scoped, supports ?status filter).
     */
    public function index(Request $request): JsonResponse
    {
        $user = $request->user();

        if (! $user->bypassesRbac() && ! $user->can('view_hr_job_postings')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $query = HrJobPosting::with(['clinic:id,name', 'position:id,title'])
            ->withCount('applications');

        if ($user->bypassesRbac() && ! $user->tenant_id) {
            $query->withoutGlobalScope('tenant');
        }

        if ($request->filled('status')) {
            $query->where('status', $request->status);
        }

        if ($request->filled('clinic_id')) {
            $query->where('clinic_id', $request->clinic_id);
        }

        if ($request->filled('search')) {
            $search = $request->search;
            $query->where(function ($q) use ($search) {
                $q->where('title', 'like', "%{$search}%")
                  ->orWhere('description', 'like', "%{$search}%");
            });
        }

        $postings = $query->orderByDesc('created_at')
            ->paginate($request->get('per_page', 15));

        return response()->json([
            'success' => true,
            'data' => $postings->items(),
            'meta' => [
                'current_page' => $postings->currentPage(),
                'last_page' => $postings->lastPage(),
                'per_page' => $postings->perPage(),
                'total' => $postings->total(),
            ],
        ]);
    }

    /**
     * Create a job posting.
     */
    public function store(Request $request): JsonResponse
    {
        $user = $request->user();

        if (! $user->bypassesRbac() && ! $user->can('manage_hr_job_postings')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $validated = $request->validate([
            'title' => 'required|string|max:255',
            'clinic_id' => 'nullable|exists:clinics,id',
            'position_id' => 'nullable|exists:hr_positions,id',
            'description' => 'nullable|string',
            'requirements' => 'nullable|string',
            'employment_type' => 'sometimes|in:full_time,part_time,contract',
            'deadline' => 'nullable|date|after:today',
            'slots' => 'sometimes|integer|min:1',
        ]);

        // Map employment_type to type column
        if (isset($validated['employment_type'])) {
            $validated['type'] = $validated['employment_type'];
            unset($validated['employment_type']);
        }

        // Auto-resolve clinic_id from user's tenant if not provided
        if (empty($validated['clinic_id']) && $user->tenant_id) {
            $clinic = \App\Models\Clinic::where('tenant_id', $user->tenant_id)->first();
            if ($clinic) {
                $validated['clinic_id'] = $clinic->id;
            }
        }

        $posting = HrJobPosting::create(array_merge($validated, [
            'tenant_id' => $user->tenant_id,
            'status' => 'draft',
        ]));

        $posting->load(['clinic:id,name', 'position:id,title']);

        return response()->json([
            'success' => true,
            'data' => $posting,
            'message' => 'Job posting created successfully.',
        ], 201);
    }

    /**
     * Show a single job posting with applications.
     */
    public function show(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        if (! $user->bypassesRbac() && ! $user->can('view_hr_job_postings')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $query = HrJobPosting::with(['clinic:id,name', 'position:id,title', 'applications'])
            ->withCount('applications');

        if ($user->bypassesRbac() && ! $user->tenant_id) {
            $query->withoutGlobalScope('tenant');
        }

        $posting = $query->findOrFail($id);

        return response()->json([
            'success' => true,
            'data' => $posting,
        ]);
    }

    /**
     * Update a job posting.
     */
    public function update(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        if (! $user->bypassesRbac() && ! $user->can('manage_hr_job_postings')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $query = HrJobPosting::query();
        if ($user->bypassesRbac()) {
            $query->withoutGlobalScope('tenant');
        }
        $posting = $query->findOrFail($id);

        $validated = $request->validate([
            'title' => 'sometimes|required|string|max:255',
            'clinic_id' => 'sometimes|required|exists:clinics,id',
            'position_id' => 'nullable|exists:hr_positions,id',
            'description' => 'nullable|string',
            'requirements' => 'nullable|string',
            'employment_type' => 'sometimes|in:full_time,part_time,contract',
            'deadline' => 'nullable|date',
            'slots' => 'sometimes|integer|min:1',
        ]);

        // Map employment_type to type column
        if (isset($validated['employment_type'])) {
            $validated['type'] = $validated['employment_type'];
            unset($validated['employment_type']);
        }

        $posting->update($validated);
        $posting->load(['clinic:id,name', 'position:id,title']);

        return response()->json([
            'success' => true,
            'data' => $posting,
            'message' => 'Job posting updated successfully.',
        ]);
    }

    /**
     * Soft delete a job posting (only if draft).
     */
    public function destroy(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        if (! $user->bypassesRbac() && ! $user->can('manage_hr_job_postings')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $query = HrJobPosting::query();
        if ($user->bypassesRbac()) {
            $query->withoutGlobalScope('tenant');
        }
        $posting = $query->findOrFail($id);

        if ($posting->status !== 'draft') {
            return response()->json([
                'success' => false,
                'message' => 'Only draft job postings can be deleted.',
            ], 422);
        }

        $posting->delete();

        return response()->json([
            'success' => true,
            'message' => 'Job posting deleted successfully.',
        ]);
    }

    /**
     * Publish a job posting.
     */
    public function publish(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        if (! $user->bypassesRbac() && ! $user->can('manage_hr_job_postings')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $query = HrJobPosting::query();
        if ($user->bypassesRbac()) {
            $query->withoutGlobalScope('tenant');
        }
        $posting = $query->findOrFail($id);

        if ($posting->status !== 'draft') {
            return response()->json([
                'success' => false,
                'message' => 'Only draft job postings can be published.',
            ], 422);
        }

        $posting->update([
            'status' => 'published',
            'published_at' => now(),
        ]);

        return response()->json([
            'success' => true,
            'data' => $posting,
            'message' => 'Job posting published successfully.',
        ]);
    }

    /**
     * Close a job posting.
     */
    public function close(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        if (! $user->bypassesRbac() && ! $user->can('manage_hr_job_postings')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $query = HrJobPosting::query();
        if ($user->bypassesRbac()) {
            $query->withoutGlobalScope('tenant');
        }
        $posting = $query->findOrFail($id);

        if ($posting->status !== 'published') {
            return response()->json([
                'success' => false,
                'message' => 'Only published job postings can be closed.',
            ], 422);
        }

        $posting->update([
            'status' => 'closed',
            'closed_at' => now(),
        ]);

        return response()->json([
            'success' => true,
            'data' => $posting,
            'message' => 'Job posting closed successfully.',
        ]);
    }

    /**
     * Public: List published job postings (no auth required).
     */
    public function publicIndex(Request $request): JsonResponse
    {
        $query = HrJobPosting::withoutGlobalScope('tenant')
            ->with(['clinic:id,name'])
            ->published()
            ->active();

        if ($request->filled('clinic_id')) {
            $query->where('clinic_id', $request->clinic_id);
        }

        if ($request->filled('type')) {
            $query->where('type', $request->type);
        }

        if ($request->filled('search')) {
            $search = $request->search;
            $query->where(function ($q) use ($search) {
                $q->where('title', 'like', "%{$search}%")
                  ->orWhere('description', 'like', "%{$search}%");
            });
        }

        $postings = $query->orderByDesc('published_at')
            ->paginate($request->get('per_page', 15));

        return response()->json([
            'success' => true,
            'data' => $postings->items(),
            'meta' => [
                'current_page' => $postings->currentPage(),
                'last_page' => $postings->lastPage(),
                'per_page' => $postings->perPage(),
                'total' => $postings->total(),
            ],
        ]);
    }

    /**
     * Public: Show a single published job posting (no auth required).
     */
    public function publicShow(Request $request, int $id): JsonResponse
    {
        $posting = HrJobPosting::withoutGlobalScope('tenant')
            ->with(['clinic:id,name', 'position:id,title'])
            ->published()
            ->findOrFail($id);

        return response()->json([
            'success' => true,
            'data' => $posting,
        ]);
    }
}
