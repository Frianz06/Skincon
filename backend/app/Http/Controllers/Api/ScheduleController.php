<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\ClinicHoliday;
use App\Models\DermatologistProfile;
use App\Models\DermatologistSchedule;
use App\Models\DermatologistBlockedDate;
use App\Models\DermatologistBreakTime;
use App\Models\Consultation;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Http\JsonResponse;
use Carbon\Carbon;

class ScheduleController extends Controller
{
    /**
     * Resolve a dermatologist ID that may be a profile ID to the actual user ID.
     */
    private function resolveDermatologistUserId(int $id): int
    {
        $profile = DermatologistProfile::find($id);
        return $profile ? $profile->user_id : $id;
    }

    /**
     * Get dermatologist's schedule settings
     */
    public function index(Request $request): JsonResponse
    {
        $user = $request->user();

        if (!$user->isDermatologist()) {
            return response()->json([
                'success' => false,
                'message' => 'Only dermatologists can manage schedules',
            ], 403);
        }

        $schedules = $user->schedules()->orderBy('day_of_week')->get();

        // Attach break times for each day
        $breakTimes = DermatologistBreakTime::where('dermatologist_id', $user->id)
            ->orderBy('day_of_week')->orderBy('start_time')->get()
            ->groupBy('day_of_week');

        $schedules->each(function ($schedule) use ($breakTimes) {
            $schedule->break_times = $breakTimes->get($schedule->day_of_week, collect())->values();
        });

        return response()->json([
            'success' => true,
            'data' => $schedules,
        ]);
    }

    /**
     * Set or update schedule for a day
     */
    public function store(Request $request): JsonResponse
    {
        $user = $request->user();

        if (!$user->isDermatologist()) {
            return response()->json([
                'success' => false,
                'message' => 'Only dermatologists can manage schedules',
            ], 403);
        }

        $validated = $request->validate([
            'day_of_week' => 'required|integer|between:0,6',
            'start_time' => 'required|date_format:H:i',
            'end_time' => 'required|date_format:H:i|after:start_time',
            'slot_duration_minutes' => 'integer|min:15|max:120',
            'max_consultations_per_slot' => 'integer|min:1|max:5',
            'is_active' => 'boolean',
        ]);

        $schedule = DermatologistSchedule::updateOrCreate(
            [
                'dermatologist_id' => $user->id,
                'day_of_week' => $validated['day_of_week'],
            ],
            array_merge($validated, ['dermatologist_id' => $user->id])
        );

        return response()->json([
            'success' => true,
            'data' => $schedule,
            'message' => 'Schedule updated successfully',
        ]);
    }

    /**
     * Bulk update schedules for all days
     */
    public function bulkUpdate(Request $request): JsonResponse
    {
        $user = $request->user();

        if (!$user->isDermatologist()) {
            return response()->json([
                'success' => false,
                'message' => 'Only dermatologists can manage schedules',
            ], 403);
        }

        $validated = $request->validate([
            'schedules' => 'required|array',
            'schedules.*.day_of_week' => 'required|integer|between:0,6',
            'schedules.*.start_time' => 'required|date_format:H:i',
            'schedules.*.end_time' => 'required|date_format:H:i|after:schedules.*.start_time',
            'schedules.*.slot_duration_minutes' => 'integer|min:15|max:120',
            'schedules.*.is_active' => 'boolean',
        ]);

        foreach ($validated['schedules'] as $scheduleData) {
            DermatologistSchedule::updateOrCreate(
                [
                    'dermatologist_id' => $user->id,
                    'day_of_week' => $scheduleData['day_of_week'],
                ],
                array_merge($scheduleData, ['dermatologist_id' => $user->id])
            );
        }

        $schedules = $user->schedules()->orderBy('day_of_week')->get();

        return response()->json([
            'success' => true,
            'data' => $schedules,
            'message' => 'Schedules updated successfully',
        ]);
    }

    /**
     * Delete schedule for a day
     */
    public function destroy(Request $request, int $dayOfWeek): JsonResponse
    {
        $user = $request->user();

        if (!$user->isDermatologist()) {
            return response()->json([
                'success' => false,
                'message' => 'Only dermatologists can manage schedules',
            ], 403);
        }

        DermatologistSchedule::where('dermatologist_id', $user->id)
            ->where('day_of_week', $dayOfWeek)
            ->delete();

        return response()->json([
            'success' => true,
            'message' => 'Schedule removed',
        ]);
    }

    /**
     * Get blocked dates
     */
    public function blockedDates(Request $request): JsonResponse
    {
        $user = $request->user();

        if (!$user->isDermatologist()) {
            return response()->json([
                'success' => false,
                'message' => 'Only dermatologists can manage blocked dates',
            ], 403);
        }

        $blockedDates = $user->blockedDates()
            ->upcoming()
            ->orderBy('blocked_date')
            ->get();

        return response()->json([
            'success' => true,
            'data' => $blockedDates,
        ]);
    }

    /**
     * Add blocked date
     */
    public function addBlockedDate(Request $request): JsonResponse
    {
        $user = $request->user();

        if (!$user->isDermatologist()) {
            return response()->json([
                'success' => false,
                'message' => 'Only dermatologists can manage blocked dates',
            ], 403);
        }

        $validated = $request->validate([
            'blocked_date' => 'required|date|after_or_equal:today',
            'start_time'   => 'nullable|date_format:H:i|required_with:end_time',
            'end_time'     => 'nullable|date_format:H:i|required_with:start_time|after:start_time',
            'reason'       => 'nullable|string|max:255',
        ]);

        $blockedDate = DermatologistBlockedDate::create([
            'dermatologist_id' => $user->id,
            ...$validated,
        ]);

        return response()->json([
            'success' => true,
            'data' => $blockedDate,
            'message' => 'Blocked date added',
        ], 201);
    }

    /**
     * Remove blocked date
     */
    public function removeBlockedDate(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        $blockedDate = DermatologistBlockedDate::where('dermatologist_id', $user->id)
            ->findOrFail($id);

        $blockedDate->delete();

        return response()->json([
            'success' => true,
            'message' => 'Blocked date removed',
        ]);
    }

    /**
     * Get break times for the authenticated dermatologist
     */
    public function getBreakTimes(Request $request): JsonResponse
    {
        $user = $request->user();

        if (!$user->isDermatologist()) {
            return response()->json(['success' => false, 'message' => 'Only dermatologists can manage break times'], 403);
        }

        $breakTimes = DermatologistBreakTime::where('dermatologist_id', $user->id)
            ->orderBy('day_of_week')->orderBy('start_time')->get();

        return response()->json(['success' => true, 'data' => $breakTimes]);
    }

    /**
     * Add a break time for a specific day of the week
     */
    public function addBreakTime(Request $request): JsonResponse
    {
        $user = $request->user();

        if (!$user->isDermatologist()) {
            return response()->json(['success' => false, 'message' => 'Only dermatologists can manage break times'], 403);
        }

        $validated = $request->validate([
            'day_of_week'  => 'required|integer|between:0,6',
            'start_time'   => 'required|date_format:H:i',
            'end_time'     => 'required|date_format:H:i|after:start_time',
            'label'        => 'nullable|string|max:100',
        ]);

        // Ensure a schedule exists and is active for that day
        $schedule = DermatologistSchedule::where('dermatologist_id', $user->id)
            ->where('day_of_week', $validated['day_of_week'])
            ->where('is_active', true)
            ->first();

        if (!$schedule) {
            return response()->json([
                'success' => false,
                'message' => 'No active schedule found for that day. Please enable the day first.',
            ], 422);
        }

        // Ensure break is within working hours (use Carbon to avoid string comparison issues)
        $breakStart    = Carbon::createFromFormat('H:i', $validated['start_time']);
        $breakEnd      = Carbon::createFromFormat('H:i', $validated['end_time']);
        $scheduleStart = Carbon::createFromFormat('H:i', substr($schedule->start_time, 0, 5));
        $scheduleEnd   = Carbon::createFromFormat('H:i', substr($schedule->end_time, 0, 5));

        if ($breakStart->lt($scheduleStart) || $breakEnd->gt($scheduleEnd)) {
            return response()->json([
                'success' => false,
                'message' => 'Break time must be within the working hours (' . $scheduleStart->format('g:i A') . ' – ' . $scheduleEnd->format('g:i A') . ').',
            ], 422);
        }

        $breakTime = DermatologistBreakTime::create([
            'dermatologist_id' => $user->id,
            ...$validated,
        ]);

        return response()->json(['success' => true, 'data' => $breakTime, 'message' => 'Break time added'], 201);
    }

    /**
     * Remove a break time
     */
    public function removeBreakTime(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        $breakTime = DermatologistBreakTime::where('dermatologist_id', $user->id)->findOrFail($id);
        $breakTime->delete();

        return response()->json(['success' => true, 'message' => 'Break time removed']);
    }

    /**
     * [Admin] Get a dermatologist's schedule (for owner/branch_manager)
     */
    public function adminIndex(Request $request, int $dermatologistId): JsonResponse
    {
        $user = $request->user();
        $dermatologist = \App\Models\User::findOrFail($dermatologistId);

        // Verify the dermatologist belongs to the same clinic
        if (!$user->bypassesRbac() && $dermatologist->tenant_id !== $user->tenant_id) {
            return response()->json([
                'success' => false,
                'message' => 'This dermatologist is not in your clinic.',
            ], 403);
        }

        $schedules = DermatologistSchedule::where('dermatologist_id', $dermatologistId)
            ->orderBy('day_of_week')
            ->get();

        // Attach break times — consistent with index()
        $breakTimes = DermatologistBreakTime::where('dermatologist_id', $dermatologistId)
            ->orderBy('day_of_week')->orderBy('start_time')->get()
            ->groupBy('day_of_week');

        $schedules->each(function ($schedule) use ($breakTimes) {
            $schedule->break_times = $breakTimes->get($schedule->day_of_week, collect())->values();
        });

        return response()->json([
            'success' => true,
            'data' => $schedules,
        ]);
    }

    /**
     * [Admin] Bulk update a dermatologist's schedule (for owner/branch_manager)
     */
    public function adminBulkUpdate(Request $request, int $dermatologistId): JsonResponse
    {
        $user = $request->user();
        $dermatologist = \App\Models\User::findOrFail($dermatologistId);

        // Verify the dermatologist belongs to the same clinic
        if (!$user->bypassesRbac() && $dermatologist->tenant_id !== $user->tenant_id) {
            return response()->json([
                'success' => false,
                'message' => 'This dermatologist is not in your clinic.',
            ], 403);
        }

        $validated = $request->validate([
            'schedules' => 'required|array',
            'schedules.*.day_of_week' => 'required|integer|between:0,6',
            'schedules.*.start_time' => 'required|date_format:H:i',
            'schedules.*.end_time' => 'required|date_format:H:i|after:schedules.*.start_time',
            'schedules.*.slot_duration_minutes' => 'integer|min:15|max:120',
            'schedules.*.is_active' => 'boolean',
        ]);

        foreach ($validated['schedules'] as $scheduleData) {
            DermatologistSchedule::updateOrCreate(
                [
                    'dermatologist_id' => $dermatologistId,
                    'day_of_week' => $scheduleData['day_of_week'],
                ],
                array_merge($scheduleData, ['dermatologist_id' => $dermatologistId])
            );
        }

        $schedules = DermatologistSchedule::where('dermatologist_id', $dermatologistId)
            ->orderBy('day_of_week')
            ->get();

        return response()->json([
            'success' => true,
            'data' => $schedules,
            'message' => 'Dermatologist schedule updated successfully',
        ]);
    }

    // ─── Admin Break Time Management ─────────────────────────────────────────

    private function verifyAdminAccessToDermatologist(int $adminUserId, int $dermatologistId): bool
    {
        $admin = User::find($adminUserId);
        $dermatologist = User::find($dermatologistId);
        if (!$admin || !$dermatologist) return false;
        return $admin->bypassesRbac() || $dermatologist->tenant_id === $admin->tenant_id;
    }

    public function adminGetBreakTimes(Request $request, int $dermatologistId): JsonResponse
    {
        if (!$this->verifyAdminAccessToDermatologist($request->user()->id, $dermatologistId)) {
            return response()->json(['success' => false, 'message' => 'This dermatologist is not in your clinic.'], 403);
        }

        $breakTimes = DermatologistBreakTime::where('dermatologist_id', $dermatologistId)
            ->orderBy('day_of_week')->orderBy('start_time')->get();

        return response()->json(['success' => true, 'data' => $breakTimes]);
    }

    public function adminAddBreakTime(Request $request, int $dermatologistId): JsonResponse
    {
        if (!$this->verifyAdminAccessToDermatologist($request->user()->id, $dermatologistId)) {
            return response()->json(['success' => false, 'message' => 'This dermatologist is not in your clinic.'], 403);
        }

        $validated = $request->validate([
            'day_of_week' => 'required|integer|between:0,6',
            'start_time'  => 'required|date_format:H:i',
            'end_time'    => 'required|date_format:H:i|after:start_time',
            'label'       => 'nullable|string|max:100',
        ]);

        $schedule = DermatologistSchedule::where('dermatologist_id', $dermatologistId)
            ->where('day_of_week', $validated['day_of_week'])
            ->where('is_active', true)->first();

        if (!$schedule) {
            return response()->json(['success' => false, 'message' => 'No active schedule for that day.'], 422);
        }

        $breakStart    = Carbon::createFromFormat('H:i', $validated['start_time']);
        $breakEnd      = Carbon::createFromFormat('H:i', $validated['end_time']);
        $scheduleStart = Carbon::createFromFormat('H:i', substr($schedule->start_time, 0, 5));
        $scheduleEnd   = Carbon::createFromFormat('H:i', substr($schedule->end_time, 0, 5));

        if ($breakStart->lt($scheduleStart) || $breakEnd->gt($scheduleEnd)) {
            return response()->json([
                'success' => false,
                'message' => 'Break time must be within working hours (' . $scheduleStart->format('g:i A') . ' – ' . $scheduleEnd->format('g:i A') . ').',
            ], 422);
        }

        $breakTime = DermatologistBreakTime::create(['dermatologist_id' => $dermatologistId, ...$validated]);

        return response()->json(['success' => true, 'data' => $breakTime, 'message' => 'Break time added'], 201);
    }

    public function adminRemoveBreakTime(Request $request, int $dermatologistId, int $breakTimeId): JsonResponse
    {
        if (!$this->verifyAdminAccessToDermatologist($request->user()->id, $dermatologistId)) {
            return response()->json(['success' => false, 'message' => 'This dermatologist is not in your clinic.'], 403);
        }

        $breakTime = DermatologistBreakTime::where('dermatologist_id', $dermatologistId)->findOrFail($breakTimeId);
        $breakTime->delete();

        return response()->json(['success' => true, 'message' => 'Break time removed']);
    }

    /**
     * Get available slots for a dermatologist on a specific date
     * (Public endpoint for patients)
     */
    public function availableSlots(Request $request, int $dermatologistId): JsonResponse
    {
        $dermatologistId = $this->resolveDermatologistUserId($dermatologistId);

        $validated = $request->validate([
            'date' => 'required|date|after_or_equal:today',
        ]);

        $date = Carbon::parse($validated['date']);
        $dayOfWeek = $date->dayOfWeek;

        // Get schedule for that day
        $schedule = DermatologistSchedule::where('dermatologist_id', $dermatologistId)
            ->where('day_of_week', $dayOfWeek)
            ->where('is_active', true)
            ->first();

        if (!$schedule) {
            return response()->json([
                'success' => true,
                'data' => [
                    'date' => $date->toDateString(),
                    'available' => false,
                    'message' => 'No schedule available for this day',
                    'slots' => [],
                ],
            ]);
        }

        // Fetch all block records for this date
        $blockRecords = DermatologistBlockedDate::where('dermatologist_id', $dermatologistId)
            ->whereDate('blocked_date', $date)
            ->get();

        // If any full-day block exists, the whole day is unavailable
        if ($blockRecords->where('start_time', null)->isNotEmpty()) {
            return response()->json([
                'success' => true,
                'data' => [
                    'date' => $date->toDateString(),
                    'available' => false,
                    'message' => 'This date is blocked',
                    'slots' => [],
                ],
            ]);
        }

        // Collect partial block ranges (start_time/end_time are stored as H:i strings)
        $partialBlocks = $blockRecords
            ->whereNotNull('start_time')
            ->map(fn($b) => [
                'start' => Carbon::parse($date->toDateString() . ' ' . $b->start_time),
                'end'   => Carbon::parse($date->toDateString() . ' ' . $b->end_time),
            ]);

        // Collect recurring break times for this day of week
        $breakTimeRanges = DermatologistBreakTime::where('dermatologist_id', $dermatologistId)
            ->where('day_of_week', $dayOfWeek)
            ->get()
            ->map(fn($b) => [
                'start' => Carbon::parse($date->toDateString() . ' ' . $b->start_time),
                'end'   => Carbon::parse($date->toDateString() . ' ' . $b->end_time),
                'label' => $b->label,
            ]);

        // Check if date falls on a clinic holiday
        $dermatologist = User::find($dermatologistId);
        if ($dermatologist) {
            $clinicId = $dermatologist->invited_by_clinic_id;
            if ($clinicId) {
                $isHoliday = ClinicHoliday::forClinic($clinicId)->forDate($date)->exists();
                if ($isHoliday) {
                    return response()->json([
                        'success' => true,
                        'data' => [
                            'date' => $date->toDateString(),
                            'available' => false,
                            'message' => 'This date is a clinic holiday',
                            'slots' => [],
                        ],
                    ]);
                }
            }
        }

        // Generate time slots
        $allSlots = $schedule->generateTimeSlots();
        $slotDuration = $schedule->slot_duration_minutes ?? 30;

        // Get existing bookings for that date
        $bookedSlots = Consultation::where('dermatologist_id', $dermatologistId)
            ->whereDate('scheduled_at', $date)
            ->whereNotIn('status', ['cancelled'])
            ->pluck('scheduled_at')
            ->map(fn($dt) => Carbon::parse($dt)->format('H:i'))
            ->toArray();

        // Mark slots as available/booked/blocked/break
        $slots = array_map(function ($slot) use ($bookedSlots, $partialBlocks, $breakTimeRanges, $date, $slotDuration) {
            $isBooked = in_array($slot['start'], $bookedSlots);

            $slotStart = Carbon::parse($date->toDateString() . ' ' . $slot['start']);
            $slotEnd   = $slotStart->copy()->addMinutes($slotDuration);

            // Check overlap with one-off blocked date ranges
            $isBlocked = $partialBlocks->contains(function ($block) use ($slotStart, $slotEnd) {
                return $slotStart->lt($block['end']) && $slotEnd->gt($block['start']);
            });

            // Check overlap with recurring break times
            $isBreak = false;
            $breakLabel = null;
            foreach ($breakTimeRanges as $break) {
                if ($slotStart->lt($break['end']) && $slotEnd->gt($break['start'])) {
                    $isBreak = true;
                    $breakLabel = $break['label'];
                    break;
                }
            }

            return [
                ...$slot,
                'available' => !$isBooked && !$isBlocked && !$isBreak,
                'booked'    => $isBooked,
                'blocked'   => $isBlocked,
                'is_break'  => $isBreak,
                'break_label' => $breakLabel,
            ];
        }, $allSlots);

        return response()->json([
            'success' => true,
            'data' => [
                'date' => $date->toDateString(),
                'day_name' => $date->format('l'),
                'available' => true,
                'slot_duration' => $schedule->slot_duration_minutes,
                'slots' => $slots,
            ],
        ]);
    }

    /**
     * Get available dates for a dermatologist (next 30 days)
     */
    public function availableDates(Request $request, int $dermatologistId): JsonResponse
    {
        $dermatologistId = $this->resolveDermatologistUserId($dermatologistId);

        $schedules = DermatologistSchedule::where('dermatologist_id', $dermatologistId)
            ->where('is_active', true)
            ->get()
            ->keyBy('day_of_week');

        if ($schedules->isEmpty()) {
            return response()->json([
                'success' => true,
                'data' => [],
                'message' => 'Dermatologist has no schedule set',
            ]);
        }

        $blockedDates = DermatologistBlockedDate::where('dermatologist_id', $dermatologistId)
            ->where('blocked_date', '>=', now()->toDateString())
            ->whereNull('start_time') // Only full day blocks
            ->pluck('blocked_date')
            ->map(fn($d) => Carbon::parse($d)->toDateString())
            ->toArray();

        // Pre-fetch all break times grouped by day_of_week (avoids N+1 in the loop)
        $allBreakTimes = DermatologistBreakTime::where('dermatologist_id', $dermatologistId)
            ->get()
            ->groupBy('day_of_week');

        // Get clinic holidays for the dermatologist's clinic
        $dermatologist = User::find($dermatologistId);
        $clinicHolidayDates = [];
        if ($dermatologist && $dermatologist->invited_by_clinic_id) {
            $clinicHolidayDates = ClinicHoliday::forClinic($dermatologist->invited_by_clinic_id)
                ->whereDate('date', '>=', now()->toDateString())
                ->whereDate('date', '<=', now()->addDays(30)->toDateString())
                ->pluck('date')
                ->map(fn($d) => Carbon::parse($d)->toDateString())
                ->toArray();
        }

        $availableDates = [];
        $startDate = now();
        $endDate = now()->addDays(30);

        while ($startDate->lte($endDate)) {
            $dayOfWeek = $startDate->dayOfWeek;
            $dateString = $startDate->toDateString();

            if (isset($schedules[$dayOfWeek]) && !in_array($dateString, $blockedDates) && !in_array($dateString, $clinicHolidayDates)) {
                $schedule = $schedules[$dayOfWeek];

                // Calculate total slots and available slots
                // Parse times on the same date to avoid Carbon date confusion
                $baseDate = $startDate->copy()->startOfDay();
                $startTime = $baseDate->copy()->setTimeFromTimeString($schedule->start_time);
                $endTime = $baseDate->copy()->setTimeFromTimeString($schedule->end_time);
                $slotDuration = $schedule->slot_duration_minutes ?? 30;
                $totalMinutes = $startTime->diffInMinutes($endTime, false); // false = don't use absolute value

                // Ensure positive value (end should be after start)
                if ($totalMinutes < 0) {
                    $totalMinutes = abs($totalMinutes);
                }

                $totalSlots = (int) floor($totalMinutes / $slotDuration);

                // Check booked consultations for this date
                $bookedCount = Consultation::where('dermatologist_id', $dermatologistId)
                    ->whereDate('scheduled_at', $dateString)
                    ->whereIn('status', ['pending', 'assigned', 'in_progress', 'scheduled'])
                    ->count();

                // Count partial-blocked slots for this date
                $partialBlockedCount = 0;
                $partialBlocksForDate = DermatologistBlockedDate::where('dermatologist_id', $dermatologistId)
                    ->whereDate('blocked_date', $dateString)
                    ->whereNotNull('start_time')
                    ->get();
                foreach ($partialBlocksForDate as $block) {
                    $blockStart = Carbon::parse($dateString . ' ' . $block->start_time);
                    $blockEnd   = Carbon::parse($dateString . ' ' . $block->end_time);
                    $blockMinutes = max(0, $blockStart->diffInMinutes($blockEnd));
                    $partialBlockedCount += (int) floor($blockMinutes / $slotDuration);
                }

                // Count recurring break time slots for this day of week (pre-fetched above)
                $breakTimeCount = 0;
                $breakTimesForDay = $allBreakTimes->get($dayOfWeek, collect());
                foreach ($breakTimesForDay as $break) {
                    $breakStart = Carbon::parse($dateString . ' ' . $break->start_time);
                    $breakEnd   = Carbon::parse($dateString . ' ' . $break->end_time);
                    $breakMinutes = max(0, $breakStart->diffInMinutes($breakEnd));
                    $breakTimeCount += (int) floor($breakMinutes / $slotDuration);
                }

                $availableSlots = max(0, $totalSlots - $bookedCount - $partialBlockedCount - $breakTimeCount);

                $availableDates[] = [
                    'date' => $dateString,
                    'day_name' => $startDate->format('l'),
                    'formatted_date' => $startDate->format('M d, Y'),
                    'start_time' => $schedule->formatted_start_time,
                    'end_time' => $schedule->formatted_end_time,
                    'is_available' => $availableSlots > 0,
                    'total_slots' => $totalSlots,
                    'available_slots' => $availableSlots,
                ];
            }

            $startDate->addDay();
        }

        return response()->json([
            'success' => true,
            'data' => $availableDates,
        ]);
    }
}
