<?php

namespace App\Http\Controllers\Api\Hr;

use App\Http\Controllers\Controller;
use App\Models\ClinicInvitation;
use App\Models\HrApplication;
use App\Models\HrJobPosting;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;

class HrApplicationController extends Controller
{
    /**
     * List applications (supports ?job_posting_id, ?status filter).
     */
    public function index(Request $request): JsonResponse
    {
        $user = $request->user();

        if (! $user->bypassesRbac() && ! $user->can('view_hr_applications')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $query = HrApplication::with([
            'jobPosting:id,title,clinic_id,status',
            'reviewer:id,name',
        ])->withCount('interviews');

        if ($user->bypassesRbac() && ! $user->tenant_id) {
            $query->withoutGlobalScope('tenant');
        }

        if ($request->filled('job_posting_id')) {
            $query->where('job_posting_id', $request->job_posting_id);
        }

        if ($request->filled('status')) {
            $query->where('status', $request->status);
        }

        if ($request->filled('search')) {
            $search = $request->search;
            $query->where(function ($q) use ($search) {
                $q->where('applicant_name', 'like', "%{$search}%")
                  ->orWhere('applicant_email', 'like', "%{$search}%");
            });
        }

        $applications = $query->orderByDesc('created_at')
            ->paginate($request->get('per_page', 15));

        return response()->json([
            'success' => true,
            'data' => $applications->items(),
            'meta' => [
                'current_page' => $applications->currentPage(),
                'last_page' => $applications->lastPage(),
                'per_page' => $applications->perPage(),
                'total' => $applications->total(),
            ],
        ]);
    }

    /**
     * Create an application (authenticated).
     */
    public function store(Request $request): JsonResponse
    {
        $user = $request->user();

        if (! $user->bypassesRbac() && ! $user->can('manage_hr_applications')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $validated = $request->validate([
            'job_posting_id' => 'required|exists:hr_job_postings,id',
            'applicant_name' => 'required|string|max:255',
            'applicant_email' => 'required|email|max:255',
            'applicant_phone' => 'nullable|string|max:50',
            'resume' => 'nullable|file|mimes:pdf,doc,docx|max:5120',
            'cover_letter' => 'nullable|string',
        ]);

        // Get the job posting to verify it's published
        $jobPosting = HrJobPosting::findOrFail($validated['job_posting_id']);

        if ($jobPosting->status !== 'published') {
            return response()->json([
                'success' => false,
                'message' => 'This job posting is not accepting applications.',
            ], 422);
        }

        // Handle resume upload
        $resumePath = null;
        if ($request->hasFile('resume')) {
            $resumePath = $request->file('resume')->store('resumes', 'local');
        }

        $application = HrApplication::create([
            'tenant_id' => $jobPosting->tenant_id,
            'job_posting_id' => $jobPosting->id,
            'applicant_name' => $validated['applicant_name'],
            'applicant_email' => $validated['applicant_email'],
            'applicant_phone' => $validated['applicant_phone'] ?? null,
            'resume_path' => $resumePath,
            'cover_letter' => $validated['cover_letter'] ?? null,
            'status' => 'submitted',
        ]);

        $application->load('jobPosting:id,title');

        return response()->json([
            'success' => true,
            'data' => $application,
            'message' => 'Application submitted successfully.',
        ], 201);
    }

    /**
     * Show a single application with interviews.
     */
    public function show(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        if (! $user->bypassesRbac() && ! $user->can('view_hr_applications')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $query = HrApplication::with([
            'jobPosting:id,title,clinic_id,status',
            'reviewer:id,name',
            'interviews' => fn($q) => $q->orderByDesc('scheduled_at'),
            'interviews.interviewer:id,name',
        ]);

        if ($user->bypassesRbac() && ! $user->tenant_id) {
            $query->withoutGlobalScope('tenant');
        }

        $application = $query->findOrFail($id);

        return response()->json([
            'success' => true,
            'data' => $application,
        ]);
    }

    /**
     * Update an application.
     */
    public function update(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        if (! $user->bypassesRbac() && ! $user->can('manage_hr_applications')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $query = HrApplication::query();
        if ($user->bypassesRbac()) {
            $query->withoutGlobalScope('tenant');
        }
        $application = $query->findOrFail($id);

        $validated = $request->validate([
            'applicant_name' => 'sometimes|required|string|max:255',
            'applicant_email' => 'sometimes|required|email|max:255',
            'applicant_phone' => 'nullable|string|max:50',
            'cover_letter' => 'nullable|string',
            'reviewer_notes' => 'nullable|string',
            'status' => 'sometimes|in:submitted,under_review,shortlisted,rejected,hired',
        ]);

        if (isset($validated['status'])) {
            $validated['reviewer_id'] = $user->id;
            $validated['reviewed_at'] = now();
        }

        $application->update($validated);

        return response()->json([
            'success' => true,
            'data' => $application,
            'message' => 'Application updated successfully.',
        ]);
    }

    /**
     * Soft delete an application.
     */
    public function destroy(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        if (! $user->bypassesRbac() && ! $user->can('manage_hr_applications')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $query = HrApplication::query();
        if ($user->bypassesRbac()) {
            $query->withoutGlobalScope('tenant');
        }
        $application = $query->findOrFail($id);

        $application->delete();

        return response()->json([
            'success' => true,
            'message' => 'Application deleted successfully.',
        ]);
    }

    /**
     * Shortlist an application.
     */
    public function shortlist(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        if (! $user->bypassesRbac() && ! $user->can('manage_hr_applications')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $query = HrApplication::query();
        if ($user->bypassesRbac()) {
            $query->withoutGlobalScope('tenant');
        }
        $application = $query->findOrFail($id);

        if (! in_array($application->status, ['submitted', 'under_review'])) {
            return response()->json([
                'success' => false,
                'message' => 'Application cannot be shortlisted from its current status.',
            ], 422);
        }

        $application->update([
            'status' => 'shortlisted',
            'reviewer_id' => $user->id,
            'reviewed_at' => now(),
        ]);

        return response()->json([
            'success' => true,
            'data' => $application,
            'message' => 'Application shortlisted successfully.',
        ]);
    }

    /**
     * Reject an application.
     */
    public function reject(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        if (! $user->bypassesRbac() && ! $user->can('manage_hr_applications')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $validated = $request->validate([
            'reviewer_notes' => 'nullable|string',
        ]);

        $query = HrApplication::query();
        if ($user->bypassesRbac()) {
            $query->withoutGlobalScope('tenant');
        }
        $application = $query->findOrFail($id);

        if ($application->status === 'hired') {
            return response()->json([
                'success' => false,
                'message' => 'Cannot reject a hired application.',
            ], 422);
        }

        $application->update([
            'status' => 'rejected',
            'reviewer_id' => $user->id,
            'reviewed_at' => now(),
            'reviewer_notes' => $validated['reviewer_notes'] ?? $application->reviewer_notes,
        ]);

        return response()->json([
            'success' => true,
            'data' => $application,
            'message' => 'Application rejected.',
        ]);
    }

    /**
     * Download the applicant's resume.
     */
    public function downloadResume(Request $request, int $id)
    {
        $user = $request->user();

        if (! $user->bypassesRbac() && ! $user->can('view_hr_applications')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $query = HrApplication::query();
        if ($user->bypassesRbac()) {
            $query->withoutGlobalScope('tenant');
        }
        $application = $query->findOrFail($id);

        if (! $application->resume_path) {
            return response()->json(['success' => false, 'message' => 'No resume uploaded.'], 404);
        }

        if (! \Storage::disk('local')->exists($application->resume_path)) {
            return response()->json(['success' => false, 'message' => 'Resume file not found.'], 404);
        }

        return \Storage::disk('local')->download($application->resume_path);
    }

    /**
     * Hire an applicant — sets status to hired and creates a ClinicInvitation.
     */
    public function hire(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        if (! $user->bypassesRbac() && ! $user->can('manage_hr_applications')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $query = HrApplication::with('jobPosting');
        if ($user->bypassesRbac()) {
            $query->withoutGlobalScope('tenant');
        }
        $application = $query->findOrFail($id);

        if ($application->status === 'hired') {
            return response()->json([
                'success' => false,
                'message' => 'Application is already hired.',
            ], 422);
        }

        if ($application->status === 'rejected') {
            return response()->json([
                'success' => false,
                'message' => 'Cannot hire a rejected application. Un-reject first.',
            ], 422);
        }

        $jobPosting = $application->jobPosting;

        // Update application status
        $application->update([
            'status' => 'hired',
            'reviewer_id' => $user->id,
            'reviewed_at' => now(),
        ]);

        // Create a ClinicInvitation for the hired applicant
        $nameParts = explode(' ', $application->applicant_name);
        $firstName = $nameParts[0];
        $lastName = implode(' ', array_slice($nameParts, 1));

        $invitation = ClinicInvitation::create([
            'clinic_id' => $jobPosting->clinic_id,
            'email' => $application->applicant_email,
            'invited_by' => $user->id,
            'role' => 'staff',
            'first_name' => $firstName,
            'last_name' => $lastName,
        ]);

        return response()->json([
            'success' => true,
            'data' => [
                'application' => $application,
                'invitation' => $invitation,
            ],
            'message' => 'Applicant hired and clinic invitation created successfully.',
        ]);
    }

    /**
     * Public: Submit an application (no auth required).
     */
    public function publicApply(Request $request, int $id): JsonResponse
    {
        $validated = $request->validate([
            'applicant_name' => 'required|string|max:255',
            'applicant_email' => 'required|email|max:255',
            'applicant_phone' => 'nullable|string|max:50',
            'resume' => 'nullable|file|mimes:pdf,doc,docx|max:5120',
            'cover_letter' => 'nullable|string',
        ]);

        // Get the published job posting (no tenant scope)
        $jobPosting = HrJobPosting::withoutGlobalScope('tenant')
            ->published()
            ->findOrFail($id);

        // Check deadline
        if ($jobPosting->deadline && $jobPosting->deadline->isPast()) {
            return response()->json([
                'success' => false,
                'message' => 'The deadline for this job posting has passed.',
            ], 422);
        }

        // Check for duplicate application
        $exists = HrApplication::withoutGlobalScope('tenant')
            ->where('job_posting_id', $jobPosting->id)
            ->where('applicant_email', $validated['applicant_email'])
            ->whereNull('deleted_at')
            ->exists();

        if ($exists) {
            return response()->json([
                'success' => false,
                'message' => 'You have already applied for this position.',
            ], 422);
        }

        // Handle resume upload
        $resumePath = null;
        if ($request->hasFile('resume')) {
            $resumePath = $request->file('resume')->store('resumes', 'local');
        }

        $application = HrApplication::withoutGlobalScope('tenant')->create([
            'tenant_id' => $jobPosting->tenant_id,
            'job_posting_id' => $jobPosting->id,
            'applicant_name' => $validated['applicant_name'],
            'applicant_email' => $validated['applicant_email'],
            'applicant_phone' => $validated['applicant_phone'] ?? null,
            'resume_path' => $resumePath,
            'cover_letter' => $validated['cover_letter'] ?? null,
            'status' => 'submitted',
        ]);

        return response()->json([
            'success' => true,
            'data' => [
                'id' => $application->id,
                'applicant_name' => $application->applicant_name,
                'applicant_email' => $application->applicant_email,
                'status' => $application->status,
                'created_at' => $application->created_at,
            ],
            'message' => 'Application submitted successfully.',
        ], 201);
    }
}
