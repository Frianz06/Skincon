<?php

namespace App\Http\Controllers\Api\Hr;

use App\Http\Controllers\Controller;
use App\Mail\InterviewScheduledMail;
use App\Models\HrInterview;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Mail;

class HrInterviewController extends Controller
{
    /**
     * List interviews (supports ?application_id filter).
     */
    public function index(Request $request): JsonResponse
    {
        $user = $request->user();

        if (! $user->bypassesRbac() && ! $user->can('view_hr_interviews')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $query = HrInterview::with([
            'application:id,applicant_name,applicant_email,job_posting_id,status',
            'application.jobPosting:id,title',
            'interviewer:id,name',
        ]);

        if ($user->bypassesRbac() && ! $user->tenant_id) {
            $query->withoutGlobalScope('tenant');
        }

        if ($request->filled('application_id')) {
            $query->where('application_id', $request->application_id);
        }

        if ($request->filled('status')) {
            $query->where('status', $request->status);
        }

        if ($request->filled('interviewer_id')) {
            $query->where('interviewer_id', $request->interviewer_id);
        }

        $interviews = $query->orderByDesc('scheduled_at')
            ->paginate($request->get('per_page', 15));

        return response()->json([
            'success' => true,
            'data' => $interviews->items(),
            'meta' => [
                'current_page' => $interviews->currentPage(),
                'last_page' => $interviews->lastPage(),
                'per_page' => $interviews->perPage(),
                'total' => $interviews->total(),
            ],
        ]);
    }

    /**
     * Create an interview.
     */
    public function store(Request $request): JsonResponse
    {
        $user = $request->user();

        if (! $user->bypassesRbac() && ! $user->can('manage_hr_interviews')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $validated = $request->validate([
            'application_id' => 'required|exists:hr_applications,id',
            'scheduled_at' => 'required|date|after:now',
            'duration_minutes' => 'sometimes|integer|min:10|max:480',
            'type' => 'sometimes|in:in_person,video,phone',
            'location' => 'nullable|string|max:255',
            'meeting_link' => 'nullable|string|max:500',
            'interviewer_id' => 'nullable|exists:users,id',
            'notes' => 'nullable|string',
        ]);

        $interview = HrInterview::create(array_merge($validated, [
            'tenant_id' => $user->tenant_id,
            'status' => 'scheduled',
            'outcome' => 'pending',
        ]));

        $interview->load([
            'application:id,applicant_name,applicant_email,job_posting_id',
            'application.jobPosting:id,title,clinic_id',
            'application.jobPosting.clinic:id,name',
            'interviewer:id,name',
        ]);

        // Send email notification to the applicant
        try {
            $applicantEmail = $interview->application->applicant_email;
            Mail::to($applicantEmail)->send(new InterviewScheduledMail($interview));
        } catch (\Exception $e) {
            \Log::error("Failed to send interview email to {$applicantEmail}: " . $e->getMessage());
        }

        return response()->json([
            'success' => true,
            'data' => $interview,
            'message' => 'Interview scheduled successfully.',
        ], 201);
    }

    /**
     * Show a single interview.
     */
    public function show(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        if (! $user->bypassesRbac() && ! $user->can('view_hr_interviews')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $query = HrInterview::with([
            'application:id,applicant_name,applicant_email,job_posting_id,status',
            'application.jobPosting:id,title',
            'interviewer:id,name',
        ]);

        if ($user->bypassesRbac() && ! $user->tenant_id) {
            $query->withoutGlobalScope('tenant');
        }

        $interview = $query->findOrFail($id);

        return response()->json([
            'success' => true,
            'data' => $interview,
        ]);
    }

    /**
     * Update an interview.
     */
    public function update(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        if (! $user->bypassesRbac() && ! $user->can('manage_hr_interviews')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $query = HrInterview::query();
        if ($user->bypassesRbac()) {
            $query->withoutGlobalScope('tenant');
        }
        $interview = $query->findOrFail($id);

        $validated = $request->validate([
            'scheduled_at' => 'sometimes|required|date',
            'duration_minutes' => 'sometimes|integer|min:10|max:480',
            'type' => 'sometimes|in:in_person,video,phone',
            'location' => 'nullable|string|max:255',
            'meeting_link' => 'nullable|string|max:500',
            'status' => 'sometimes|in:scheduled,completed,cancelled,no_show',
            'interviewer_id' => 'nullable|exists:users,id',
            'notes' => 'nullable|string',
        ]);

        $interview->update($validated);
        $interview->load(['application:id,applicant_name,applicant_email', 'interviewer:id,name']);

        return response()->json([
            'success' => true,
            'data' => $interview,
            'message' => 'Interview updated successfully.',
        ]);
    }

    /**
     * Delete an interview.
     */
    public function destroy(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        if (! $user->bypassesRbac() && ! $user->can('manage_hr_interviews')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $query = HrInterview::query();
        if ($user->bypassesRbac()) {
            $query->withoutGlobalScope('tenant');
        }
        $interview = $query->findOrFail($id);

        $interview->delete();

        return response()->json([
            'success' => true,
            'message' => 'Interview deleted successfully.',
        ]);
    }

    /**
     * Complete an interview and set outcome.
     */
    public function complete(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        if (! $user->bypassesRbac() && ! $user->can('manage_hr_interviews')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $validated = $request->validate([
            'outcome' => 'required|in:passed,failed,pending',
            'notes' => 'nullable|string',
        ]);

        $query = HrInterview::query();
        if ($user->bypassesRbac()) {
            $query->withoutGlobalScope('tenant');
        }
        $interview = $query->findOrFail($id);

        // Allow completing scheduled interviews or updating outcome on completed interviews with pending outcome
        if ($interview->status !== 'scheduled' && !($interview->status === 'completed' && $interview->outcome === 'pending')) {
            return response()->json([
                'success' => false,
                'message' => 'Only scheduled or pending-outcome interviews can be updated.',
            ], 422);
        }

        $interview->update([
            'status' => 'completed',
            'outcome' => $validated['outcome'],
            'notes' => $validated['notes'] ?? $interview->notes,
        ]);

        $interview->load(['application:id,applicant_name,applicant_email', 'interviewer:id,name']);

        return response()->json([
            'success' => true,
            'data' => $interview,
            'message' => 'Interview completed successfully.',
        ]);
    }
}
