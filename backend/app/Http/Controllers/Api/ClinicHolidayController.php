<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\ClinicHoliday;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class ClinicHolidayController extends Controller
{
    /**
     * List holidays for a clinic with optional filters.
     */
    public function index(Request $request): JsonResponse
    {
        $user = $request->user();

        if (!$user->bypassesRbac() && !$user->can('view_clinic_holidays')) {
            return response()->json([
                'success' => false,
                'message' => 'Unauthorized.',
            ], 403);
        }

        $query = ClinicHoliday::with('clinic:id,name');

        // Tenant scoping for non-super-admin
        if (!$user->bypassesRbac()) {
            $query->where('tenant_id', $user->tenant_id);
        }

        // Filter by clinic
        if ($request->filled('clinic_id')) {
            $query->forClinic($request->clinic_id);
        }

        // Filter by year
        if ($request->filled('year')) {
            $query->forYear((int) $request->year);
        }

        // Filter by type
        if ($request->filled('type')) {
            $query->where('type', $request->type);
        }

        $holidays = $query->orderBy('date')->paginate($request->get('per_page', 15));

        return response()->json([
            'success' => true,
            'data' => $holidays->items(),
            'meta' => [
                'current_page' => $holidays->currentPage(),
                'last_page' => $holidays->lastPage(),
                'per_page' => $holidays->perPage(),
                'total' => $holidays->total(),
            ],
        ]);
    }

    /**
     * Create a new clinic holiday.
     */
    public function store(Request $request): JsonResponse
    {
        $user = $request->user();

        if (!$user->bypassesRbac() && !$user->can('manage_clinic_holidays')) {
            return response()->json([
                'success' => false,
                'message' => 'Unauthorized.',
            ], 403);
        }

        $validated = $request->validate([
            'clinic_id' => 'required|exists:clinics,id',
            'name' => 'required|string|max:255',
            'date' => 'required|date',
            'type' => 'nullable|in:holiday,blackout',
            'is_recurring' => 'nullable|boolean',
            'reason' => 'nullable|string',
        ]);

        // Determine tenant_id
        $tenantId = $user->bypassesRbac()
            ? \App\Models\Clinic::findOrFail($validated['clinic_id'])->tenant_id
            : $user->tenant_id;

        $holiday = ClinicHoliday::create([
            'tenant_id' => $tenantId,
            'clinic_id' => $validated['clinic_id'],
            'name' => $validated['name'],
            'date' => $validated['date'],
            'type' => $validated['type'] ?? 'holiday',
            'is_recurring' => $validated['is_recurring'] ?? false,
            'reason' => $validated['reason'] ?? null,
        ]);

        return response()->json([
            'success' => true,
            'data' => $holiday,
            'message' => 'Clinic holiday created successfully.',
        ], 201);
    }

    /**
     * Show a single clinic holiday.
     */
    public function show(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        if (!$user->bypassesRbac() && !$user->can('view_clinic_holidays')) {
            return response()->json([
                'success' => false,
                'message' => 'Unauthorized.',
            ], 403);
        }

        $query = ClinicHoliday::query();

        if (!$user->bypassesRbac()) {
            $query->where('tenant_id', $user->tenant_id);
        }

        $holiday = $query->findOrFail($id);

        return response()->json([
            'success' => true,
            'data' => $holiday,
        ]);
    }

    /**
     * Update a clinic holiday.
     */
    public function update(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        if (!$user->bypassesRbac() && !$user->can('manage_clinic_holidays')) {
            return response()->json([
                'success' => false,
                'message' => 'Unauthorized.',
            ], 403);
        }

        $query = ClinicHoliday::query();

        if (!$user->bypassesRbac()) {
            $query->where('tenant_id', $user->tenant_id);
        }

        $holiday = $query->findOrFail($id);

        $validated = $request->validate([
            'name' => 'sometimes|required|string|max:255',
            'date' => 'sometimes|required|date',
            'type' => 'sometimes|in:holiday,blackout',
            'is_recurring' => 'sometimes|boolean',
            'reason' => 'nullable|string',
        ]);

        $holiday->update($validated);

        return response()->json([
            'success' => true,
            'data' => $holiday,
            'message' => 'Clinic holiday updated successfully.',
        ]);
    }

    /**
     * Soft delete a clinic holiday.
     */
    public function destroy(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        if (!$user->bypassesRbac() && !$user->can('manage_clinic_holidays')) {
            return response()->json([
                'success' => false,
                'message' => 'Unauthorized.',
            ], 403);
        }

        $query = ClinicHoliday::query();

        if (!$user->bypassesRbac()) {
            $query->where('tenant_id', $user->tenant_id);
        }

        $holiday = $query->findOrFail($id);
        $holiday->delete();

        return response()->json([
            'success' => true,
            'message' => 'Clinic holiday deleted successfully.',
        ]);
    }

    /**
     * Get all holidays for a year grouped by month.
     */
    public function calendar(Request $request, int $year): JsonResponse
    {
        $user = $request->user();

        if (!$user->bypassesRbac() && !$user->can('view_clinic_holidays')) {
            return response()->json([
                'success' => false,
                'message' => 'Unauthorized.',
            ], 403);
        }

        $query = ClinicHoliday::forYear($year);

        if (!$user->bypassesRbac()) {
            $query->where('tenant_id', $user->tenant_id);
        }

        if ($request->filled('clinic_id')) {
            $query->forClinic($request->clinic_id);
        }

        $holidays = $query->orderBy('date')->get();

        // Group by month
        $grouped = $holidays->groupBy(function ($holiday) {
            return $holiday->date->format('Y-m');
        })->map(function ($monthHolidays, $month) {
            return [
                'month' => $month,
                'month_name' => \Carbon\Carbon::parse($month . '-01')->format('F Y'),
                'count' => $monthHolidays->count(),
                'holidays' => $monthHolidays->values(),
            ];
        })->values();

        return response()->json([
            'success' => true,
            'data' => [
                'year' => $year,
                'total_holidays' => $holidays->count(),
                'months' => $grouped,
            ],
        ]);
    }
}
