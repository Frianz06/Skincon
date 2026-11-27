<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\ClinicHoliday;
use App\Models\Service;
use App\Models\ServiceSchedule;
use App\Models\ServiceBlockedDate;
use App\Models\Appointment;
use App\Services\BookingPolicyService;
use Illuminate\Http\Request;
use Illuminate\Http\JsonResponse;
use Carbon\Carbon;

class ServiceScheduleController extends Controller
{
    public function __construct(
        private readonly BookingPolicyService $bookingPolicy
    ) {}

    /**
     * Get service's schedule settings
     */
    public function index(int $serviceId): JsonResponse
    {
        $service = Service::findOrFail($serviceId);

        $schedules = $service->schedules()->orderBy('day_of_week')->get();

        return response()->json([
            'success' => true,
            'data' => [
                'service' => [
                    'id' => $service->id,
                    'name' => $service->name,
                    'duration_minutes' => $service->duration_minutes,
                    'max_daily_slots' => $service->max_daily_slots,
                ],
                'schedules' => $schedules,
            ],
        ]);
    }

    /**
     * Set or update schedule for a day
     */
    public function store(Request $request, int $serviceId): JsonResponse
    {
        $service = Service::findOrFail($serviceId);

        $validated = $request->validate([
            'day_of_week' => 'required|integer|between:0,6',
            'start_time' => 'required|date_format:H:i',
            'end_time' => 'required|date_format:H:i|after:start_time',
            'slot_duration_minutes' => 'integer|min:15|max:240',
            'max_appointments_per_slot' => 'integer|min:1|max:20',
            'is_active' => 'boolean',
        ]);

        $schedule = ServiceSchedule::updateOrCreate(
            [
                'service_id' => $service->id,
                'day_of_week' => $validated['day_of_week'],
            ],
            array_merge($validated, ['service_id' => $service->id])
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
    public function bulkUpdate(Request $request, int $serviceId): JsonResponse
    {
        $service = Service::findOrFail($serviceId);

        $validated = $request->validate([
            'schedules' => 'required|array',
            'schedules.*.day_of_week' => 'required|integer|between:0,6',
            'schedules.*.start_time' => 'required|date_format:H:i',
            'schedules.*.end_time' => 'required|date_format:H:i|after:schedules.*.start_time',
            'schedules.*.slot_duration_minutes' => 'integer|min:15|max:240',
            'schedules.*.max_appointments_per_slot' => 'integer|min:1|max:20',
            'schedules.*.is_active' => 'boolean',
        ]);

        foreach ($validated['schedules'] as $scheduleData) {
            ServiceSchedule::updateOrCreate(
                [
                    'service_id' => $service->id,
                    'day_of_week' => $scheduleData['day_of_week'],
                ],
                array_merge($scheduleData, ['service_id' => $service->id])
            );
        }

        $schedules = $service->schedules()->orderBy('day_of_week')->get();

        return response()->json([
            'success' => true,
            'data' => $schedules,
            'message' => 'Schedules updated successfully',
        ]);
    }

    /**
     * Delete schedule for a day
     */
    public function destroy(int $serviceId, int $dayOfWeek): JsonResponse
    {
        $service = Service::findOrFail($serviceId);

        ServiceSchedule::where('service_id', $service->id)
            ->where('day_of_week', $dayOfWeek)
            ->delete();

        return response()->json([
            'success' => true,
            'message' => 'Schedule removed',
        ]);
    }

    /**
     * Get blocked dates for a service
     */
    public function blockedDates(int $serviceId): JsonResponse
    {
        $service = Service::findOrFail($serviceId);

        $blockedDates = $service->blockedDates()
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
    public function addBlockedDate(Request $request, int $serviceId): JsonResponse
    {
        $service = Service::findOrFail($serviceId);

        $validated = $request->validate([
            'blocked_date' => 'required|date|after_or_equal:today',
            'start_time' => 'nullable|date_format:H:i',
            'end_time' => 'nullable|date_format:H:i|after:start_time',
            'reason' => 'nullable|string|max:255',
        ]);

        $blockedDate = ServiceBlockedDate::create([
            'service_id' => $service->id,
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
    public function removeBlockedDate(int $serviceId, int $id): JsonResponse
    {
        $service = Service::findOrFail($serviceId);

        $blockedDate = ServiceBlockedDate::where('service_id', $service->id)
            ->findOrFail($id);

        $blockedDate->delete();

        return response()->json([
            'success' => true,
            'message' => 'Blocked date removed',
        ]);
    }

    /**
     * Get available slots for a service on a specific date
     * (Public endpoint for patients)
     */
    public function availableSlots(Request $request, int $serviceId): JsonResponse
    {
        $validated = $request->validate([
            'date' => 'required|date|after_or_equal:today',
        ]);

        $service = Service::findOrFail($serviceId);
        $date = Carbon::parse($validated['date']);
        $dayOfWeek = $date->dayOfWeek;

        // Get schedule for that day
        $schedule = ServiceSchedule::where('service_id', $serviceId)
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

        // Check if date is blocked
        $isBlocked = ServiceBlockedDate::where('service_id', $serviceId)
            ->whereDate('blocked_date', $date)
            ->where(function ($query) {
                $query->whereNull('start_time'); // Full day block
            })
            ->exists();

        if ($isBlocked) {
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

        // Check if date falls on a clinic holiday
        if ($service->clinic_id) {
            $isHoliday = ClinicHoliday::forClinic($service->clinic_id)->forDate($date)->exists();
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

        // Generate time slots
        $allSlots = $schedule->generateTimeSlots();

        // Booked counts for this date, keyed by H:i so they can be matched to slots.
        $bookedCounts = Appointment::where('service_id', $serviceId)
            ->whereDate('appointment_date', $date)
            ->whereNotIn('status', [Appointment::STATUS_CANCELLED])
            ->get(['appointment_time'])
            ->countBy(fn ($appointment) => Carbon::parse($appointment->appointment_time)->format('H:i'));

        $clinic = $service->clinic;
        $capacity = (int) $schedule->max_appointments_per_slot;

        // Only surface slots the booking endpoint would actually accept — a slot
        // inside the advance window or already at capacity is dropped, not shown.
        $slots = [];
        foreach ($allSlots as $slot) {
            $slotAt = Carbon::parse($date->toDateString() . ' ' . $slot['start']);

            if (!$this->bookingPolicy->isBookable($clinic, $slotAt)) {
                continue;
            }

            $remaining = $capacity - (int) ($bookedCounts[$slot['start']] ?? 0);

            if ($remaining <= 0) {
                continue;
            }

            $slots[] = [
                'start_time' => $slot['start'],
                'end_time' => $slot['end'],
                'formatted_start' => $slot['formatted_start'],
                'formatted_end' => $slot['formatted_end'],
                'is_available' => true,
                'remaining_slots' => $remaining,
            ];
        }

        return response()->json([
            'success' => true,
            'data' => [
                'date' => $date->toDateString(),
                'day_name' => $date->format('l'),
                'service' => [
                    'id' => $service->id,
                    'name' => $service->name,
                    'duration_minutes' => $service->duration_minutes,
                    'max_daily_slots' => $service->max_daily_slots,
                ],
                'available' => count($slots) > 0,
                'message' => count($slots) > 0 ? null : 'No slots remaining for this date.',
                'slots' => $slots,
                'total_slots' => count($slots),
            ],
        ]);
    }

    /**
     * Get available dates for a service (next 30 days)
     */
    public function availableDates(int $serviceId): JsonResponse
    {
        $service = Service::findOrFail($serviceId);

        // Get all active schedules for this service, keyed by weekday so each
        // candidate date can be tested against the booking window.
        $schedulesByDay = ServiceSchedule::where('service_id', $serviceId)
            ->where('is_active', true)
            ->with('service')
            ->get()
            ->keyBy('day_of_week');

        $schedules = $schedulesByDay->keys()->all();

        // Get blocked dates for the next 30 days
        $blockedDates = ServiceBlockedDate::where('service_id', $serviceId)
            ->whereDate('blocked_date', '>=', now())
            ->whereDate('blocked_date', '<=', now()->addDays(30))
            ->whereNull('start_time') // Full day blocks
            ->pluck('blocked_date')
            ->map(fn($d) => Carbon::parse($d)->toDateString())
            ->toArray();

        // Get clinic holidays for the service's clinic
        $clinicHolidayDates = [];
        if ($service->clinic_id) {
            $clinicHolidayDates = ClinicHoliday::forClinic($service->clinic_id)
                ->whereDate('date', '>=', now()->toDateString())
                ->whereDate('date', '<=', now()->addDays(30)->toDateString())
                ->pluck('date')
                ->map(fn($d) => Carbon::parse($d)->toDateString())
                ->toArray();
        }

        // Generate available dates for the next 30 days
        $availableDates = [];
        for ($i = 0; $i <= 30; $i++) {
            $date = now()->addDays($i);
            $dateString = $date->toDateString();

            $isScheduled = in_array($date->dayOfWeek, $schedules);
            $isBlocked = in_array($dateString, $blockedDates);
            $isHoliday = in_array($dateString, $clinicHolidayDates);
            $isReachable = $isScheduled && $this->hasBookableSlot(
                $schedulesByDay->get($date->dayOfWeek),
                $date,
                $service->clinic
            );

            if ($isReachable && !$isBlocked && !$isHoliday) {
                $availableDates[] = [
                    'date' => $dateString,
                    'day_name' => $date->format('l'),
                    'formatted' => $date->format('M d, Y'),
                    'is_available' => true,
                ];
            }
        }

        return response()->json([
            'success' => true,
            'data' => [
                'service' => [
                    'id' => $service->id,
                    'name' => $service->name,
                ],
                'available_dates' => $availableDates,
            ],
        ]);
    }

    /**
     * Does this day still have at least one slot inside the booking window?
     * Keeps the date picker from offering a day whose slot list is empty.
     */
    private function hasBookableSlot(?ServiceSchedule $schedule, Carbon $date, $clinic): bool
    {
        if (!$schedule) {
            return false;
        }

        foreach ($schedule->generateTimeSlots() as $slot) {
            $slotAt = Carbon::parse($date->toDateString() . ' ' . $slot['start']);
            if ($this->bookingPolicy->isBookable($clinic, $slotAt)) {
                return true;
            }
        }

        return false;
    }
}
