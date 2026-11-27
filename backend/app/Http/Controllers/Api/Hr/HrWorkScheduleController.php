<?php

namespace App\Http\Controllers\Api\Hr;

use App\Http\Controllers\Controller;
use App\Models\HrWorkSchedule;
use App\Models\HrWorkScheduleDay;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class HrWorkScheduleController extends Controller
{
    public function index(Request $request): JsonResponse
    {
        $user = $request->user();

        if (!$user->bypassesRbac() && !$user->can('view_hr_schedules') && !$user->can('manage_hr_schedules')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $query = HrWorkSchedule::with('days')
            ->withCount('employees');

        if ($request->filled('active_only')) {
            $query->active();
        }

        $schedules = $query->orderBy('is_default', 'desc')
            ->orderBy('name')
            ->get();

        return response()->json([
            'success' => true,
            'data' => $schedules,
        ]);
    }

    public function store(Request $request): JsonResponse
    {
        $user = $request->user();

        if (!$user->bypassesRbac() && !$user->can('manage_hr_schedules')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'code' => 'nullable|string|max:50',
            'description' => 'nullable|string',
            'is_default' => 'boolean',
            'days' => 'required|array|min:7|max:7',
            'days.*.day_of_week' => 'required|integer|between:0,6',
            'days.*.is_rest_day' => 'boolean',
            'days.*.start_time' => 'nullable|date_format:H:i',
            'days.*.end_time' => 'nullable|date_format:H:i',
            'days.*.break_start' => 'nullable|date_format:H:i',
            'days.*.break_end' => 'nullable|date_format:H:i',
            'days.*.total_hours' => 'nullable|numeric|min:0|max:24',
        ]);

        $tenantId = $request->user()->tenant_id ?? app('current_tenant')?->id;

        $schedule = DB::transaction(function () use ($validated, $tenantId) {
            // If setting as default, unset other defaults for this tenant only
            if (!empty($validated['is_default']) && $tenantId) {
                HrWorkSchedule::withoutGlobalScopes()
                    ->where('tenant_id', $tenantId)
                    ->where('is_default', true)
                    ->update(['is_default' => false]);
            }

            $schedule = HrWorkSchedule::create([
                'tenant_id' => $tenantId,
                'name' => $validated['name'],
                'code' => $validated['code'] ?? null,
                'description' => $validated['description'] ?? null,
                'is_default' => $validated['is_default'] ?? false,
            ]);

            foreach ($validated['days'] as $day) {
                HrWorkScheduleDay::create([
                    'work_schedule_id' => $schedule->id,
                    'day_of_week' => $day['day_of_week'],
                    'is_rest_day' => $day['is_rest_day'] ?? false,
                    'start_time' => $day['start_time'] ?? null,
                    'end_time' => $day['end_time'] ?? null,
                    'break_start' => $day['break_start'] ?? null,
                    'break_end' => $day['break_end'] ?? null,
                    'total_hours' => $day['total_hours'] ?? null,
                ]);
            }

            return $schedule;
        });

        $schedule->load('days');

        return response()->json([
            'success' => true,
            'data' => $schedule,
            'message' => 'Work schedule created successfully.',
        ], 201);
    }

    public function show(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        if (!$user->bypassesRbac() && !$user->can('view_hr_schedules') && !$user->can('manage_hr_schedules')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $schedule = HrWorkSchedule::with('days')
            ->withCount('employees')
            ->findOrFail($id);

        return response()->json([
            'success' => true,
            'data' => $schedule,
        ]);
    }

    public function update(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        if (!$user->bypassesRbac() && !$user->can('manage_hr_schedules')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $schedule = HrWorkSchedule::findOrFail($id);

        $validated = $request->validate([
            'name' => 'sometimes|string|max:255',
            'code' => 'nullable|string|max:50',
            'description' => 'nullable|string',
            'is_default' => 'boolean',
            'is_active' => 'boolean',
            'days' => 'sometimes|array|min:7|max:7',
            'days.*.day_of_week' => 'required_with:days|integer|between:0,6',
            'days.*.is_rest_day' => 'boolean',
            'days.*.start_time' => 'nullable|date_format:H:i',
            'days.*.end_time' => 'nullable|date_format:H:i',
            'days.*.break_start' => 'nullable|date_format:H:i',
            'days.*.break_end' => 'nullable|date_format:H:i',
            'days.*.total_hours' => 'nullable|numeric|min:0|max:24',
        ]);

        DB::transaction(function () use ($schedule, $validated) {
            if (!empty($validated['is_default'])) {
                HrWorkSchedule::withoutGlobalScopes()
                    ->where('tenant_id', $schedule->tenant_id)
                    ->where('is_default', true)
                    ->where('id', '!=', $schedule->id)
                    ->update(['is_default' => false]);
            }

            $schedule->update(collect($validated)->except('days')->toArray());

            if (isset($validated['days'])) {
                $schedule->days()->delete();
                foreach ($validated['days'] as $day) {
                    HrWorkScheduleDay::create([
                        'work_schedule_id' => $schedule->id,
                        'day_of_week' => $day['day_of_week'],
                        'is_rest_day' => $day['is_rest_day'] ?? false,
                        'start_time' => $day['start_time'] ?? null,
                        'end_time' => $day['end_time'] ?? null,
                        'break_start' => $day['break_start'] ?? null,
                        'break_end' => $day['break_end'] ?? null,
                        'total_hours' => $day['total_hours'] ?? null,
                    ]);
                }
            }
        });

        $schedule->load('days');

        return response()->json([
            'success' => true,
            'data' => $schedule,
            'message' => 'Work schedule updated successfully.',
        ]);
    }

    public function destroy(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        if (!$user->bypassesRbac() && !$user->can('manage_hr_schedules')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $schedule = HrWorkSchedule::withCount('employees')->findOrFail($id);

        if ($schedule->employees_count > 0) {
            return response()->json([
                'success' => false,
                'message' => "Cannot delete schedule: {$schedule->employees_count} employee(s) are still assigned to it.",
            ], 422);
        }

        $schedule->delete();

        return response()->json([
            'success' => true,
            'message' => 'Work schedule deleted successfully.',
        ]);
    }
}
