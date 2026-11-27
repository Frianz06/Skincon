<?php

namespace App\Http\Controllers\Api;

use App\Events\PaymentCompleted;
use App\Http\Controllers\Controller;
use App\Models\Appointment;
use App\Models\ClinicHoliday;
use App\Models\Service;
use App\Models\ServiceSchedule;
use App\Models\ServiceBlockedDate;
use App\Services\BookingPolicyService;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Carbon\Carbon;

class AppointmentController extends Controller
{
    public function __construct(
        private readonly BookingPolicyService $bookingPolicy
    ) {}

    /**
     * Get list of appointments for the current user
     */
    public function index(Request $request)
    {
        $query = Appointment::with(['service', 'clinic', 'dermatologist', 'consultation'])
            ->forPatient(Auth::id());

        // Filter by status
        if ($request->has('status')) {
            $query->where('status', $request->status);
        }

        // Filter by date range
        if ($request->filled('date_from')) {
            $query->whereDate('appointment_date', '>=', $request->date_from);
        }
        if ($request->filled('date_to')) {
            $query->whereDate('appointment_date', '<=', $request->date_to);
        }

        // Filter upcoming/past
        if ($request->boolean('upcoming')) {
            $query->upcoming();
        }
        if ($request->boolean('past')) {
            $query->past();
        }

        // Order by appointment date
        $query->orderBy('appointment_date', 'desc')
            ->orderBy('appointment_time', 'desc');

        $appointments = $query->paginate($request->get('per_page', 15));

        return response()->json([
            'success' => true,
            'data' => $appointments->items(),
            'meta' => [
                'current_page' => $appointments->currentPage(),
                'last_page' => $appointments->lastPage(),
                'per_page' => $appointments->perPage(),
                'total' => $appointments->total(),
            ],
        ]);
    }

    /**
     * Get a single appointment
     */
    public function show($id)
    {
        $appointment = Appointment::with(['service', 'clinic', 'dermatologist', 'consultation'])
            ->where('id', $id)
            ->where(function ($query) {
                $query->where('patient_id', Auth::id())
                    ->orWhere('dermatologist_id', Auth::id());
            })
            ->firstOrFail();

        return response()->json([
            'success' => true,
            'data' => $appointment,
        ]);
    }

    /**
     * Create a new appointment
     */
    public function store(Request $request)
    {
        $request->validate([
            'service_id' => 'required|exists:services,id',
            'clinic_id' => 'required|exists:clinics,id',
            'dermatologist_id' => 'nullable|exists:users,id',
            'consultation_id' => 'nullable|exists:consultations,id',
            'appointment_date' => 'required|date|after_or_equal:today',
            'appointment_time' => 'required|date_format:H:i:s,H:i',
            'patient_notes' => 'nullable|string|max:500',
        ]);

        try {
            DB::beginTransaction();

            $service = Service::findOrFail($request->service_id);
            $appointmentDate = Carbon::parse($request->appointment_date);
            $appointmentTime = $request->appointment_time;

            // Validate slot availability
            $dayOfWeek = $appointmentDate->dayOfWeek;
            $schedule = ServiceSchedule::where('service_id', $service->id)
                ->where('day_of_week', $dayOfWeek)
                ->where('is_active', true)
                ->first();

            if (!$schedule) {
                return response()->json([
                    'success' => false,
                    'message' => 'This service is not available on the selected day.',
                ], 422);
            }

            // Check if date is blocked
            $isBlocked = ServiceBlockedDate::where('service_id', $service->id)
                ->where('blocked_date', $appointmentDate->toDateString())
                ->where(function ($query) use ($appointmentTime) {
                    $query->whereNull('start_time')
                        ->orWhere(function ($q) use ($appointmentTime) {
                            $q->where('start_time', '<=', $appointmentTime)
                                ->where('end_time', '>=', $appointmentTime);
                        });
                })
                ->exists();

            if ($isBlocked) {
                return response()->json([
                    'success' => false,
                    'message' => 'This date/time is blocked for appointments.',
                ], 422);
            }

            // Check if date falls on a clinic holiday
            $isHoliday = ClinicHoliday::forClinic($request->clinic_id)
                ->forDate($appointmentDate)
                ->exists();

            if ($isHoliday) {
                return response()->json([
                    'success' => false,
                    'message' => 'This date falls on a clinic holiday. Please choose another date.',
                ], 422);
            }

            // Check slot capacity
            $existingBookings = Appointment::where('service_id', $service->id)
                ->whereDate('appointment_date', $appointmentDate)
                ->where('appointment_time', $appointmentTime)
                ->whereNotIn('status', [Appointment::STATUS_CANCELLED])
                ->count();

            if ($existingBookings >= $schedule->max_appointments_per_slot) {
                return response()->json([
                    'success' => false,
                    'message' => 'This time slot is fully booked.',
                ], 422);
            }

            // Derive tenant_id from the clinic
            $clinic = \App\Models\Clinic::find($request->clinic_id);
            $tenantId = $clinic ? $clinic->tenant_id : null;

            // Enforce minimum advance booking policy
            $appointmentDateTime = Carbon::parse($appointmentDate->toDateString() . ' ' . $appointmentTime);
            if (!$this->bookingPolicy->isBookable($clinic, $appointmentDateTime)) {
                DB::rollBack();
                $minAdvanceHours = $this->bookingPolicy->minAdvanceHours($clinic);
                return response()->json([
                    'success' => false,
                    'message' => "Appointments must be booked at least {$minAdvanceHours} hour(s) in advance.",
                ], 422);
            }

            // Compute downpayment based on clinic policy
            $totalAmount = $service->discounted_price ?? $service->price;
            $downpaymentPct = $clinic ? (float) $clinic->bookingPolicy('downpayment_percentage') : 0;
            $downpaymentAmount = $downpaymentPct > 0
                ? round($totalAmount * $downpaymentPct / 100, 2)
                : null;

            // Create appointment
            $appointment = Appointment::create([
                'appointment_number' => Appointment::generateAppointmentNumber(),
                'patient_id' => Auth::id(),
                'service_id' => $service->id,
                'clinic_id' => $request->clinic_id,
                'tenant_id' => $tenantId,
                'dermatologist_id' => $request->dermatologist_id,
                'consultation_id' => $request->consultation_id,
                'appointment_date' => $appointmentDate,
                'appointment_time' => $appointmentTime,
                'duration_minutes' => $service->duration_minutes,
                'service_price' => $totalAmount,
                'total_amount' => $totalAmount,
                'downpayment_amount' => $downpaymentAmount,
                'patient_notes' => $request->patient_notes,
                'status' => Appointment::STATUS_PENDING,
                'payment_status' => Appointment::PAYMENT_UNPAID,
            ]);

            DB::commit();

            $appointment->load(['service', 'clinic', 'dermatologist']);

            return response()->json([
                'success' => true,
                'message' => 'Appointment booked successfully!',
                'data' => $appointment,
            ], 201);

        } catch (\Exception $e) {
            DB::rollBack();
            return response()->json([
                'success' => false,
                'message' => 'Failed to create appointment: ' . $e->getMessage(),
            ], 500);
        }
    }

    /**
     * Cancel an appointment
     */
    public function cancel(Request $request, $id)
    {
        $request->validate([
            'cancellation_reason' => 'required|string|max:500',
        ]);

        $appointment = Appointment::where('id', $id)
            ->where('patient_id', Auth::id())
            ->firstOrFail();

        if (!$appointment->canBeCancelled()) {
            return response()->json([
                'success' => false,
                'message' => 'This appointment cannot be cancelled.',
            ], 422);
        }

        // Enforce cancellation window policy
        $clinic = $appointment->clinic;
        // appointment_time is cast to a Carbon instance; format it back to time-only before combining
        $appointmentDateTime = Carbon::parse(
            $appointment->appointment_date->toDateString() . ' ' . Carbon::parse($appointment->appointment_time)->format('H:i:s')
        );
        if (!$this->bookingPolicy->isCancellable($clinic, $appointmentDateTime)) {
            $cancellationWindow = $this->bookingPolicy->cancellationWindowHours($clinic);
            return response()->json([
                'success' => false,
                'message' => "Appointments can only be cancelled at least {$cancellationWindow} hour(s) before the schedule. Please contact the clinic directly.",
            ], 422);
        }

        $appointment->update([
            'status' => Appointment::STATUS_CANCELLED,
            'cancellation_reason' => $request->cancellation_reason,
            'cancelled_at' => now(),
            'cancelled_by' => Auth::id(),
        ]);

        $appointment->load(['service', 'clinic', 'dermatologist']);

        return response()->json([
            'success' => true,
            'message' => 'Appointment cancelled successfully.',
            'data' => $appointment,
        ]);
    }

    /**
     * Confirm cash payment for an appointment
     */
    public function confirmCashPayment(Request $request, $id)
    {
        $appointment = Appointment::where('id', $id)
            ->where('patient_id', Auth::id())
            ->firstOrFail();

        if ($appointment->payment_status === Appointment::PAYMENT_PAID) {
            return response()->json([
                'success' => false,
                'message' => 'This appointment is already paid.',
            ], 422);
        }

        $appointment->update([
            'payment_method' => 'cash',
        ]);

        $appointment->load(['service', 'clinic']);

        return response()->json([
            'success' => true,
            'message' => 'Cash payment selected. Please pay at the clinic. Awaiting clinic confirmation.',
            'data' => $appointment,
        ]);
    }

    /**
     * Get QR code for appointment
     */
    public function getQrCode($id)
    {
        $appointment = Appointment::where('id', $id)
            ->where('patient_id', Auth::id())
            ->firstOrFail();

        // Generate a simple QR code data string
        $qrData = json_encode([
            'appointment_number' => $appointment->appointment_number,
            'patient_id' => $appointment->patient_id,
            'date' => $appointment->appointment_date->format('Y-m-d'),
            'time' => $appointment->appointment_time,
        ]);

        return response()->json([
            'success' => true,
            'data' => [
                'qr_data' => $qrData,
                'appointment_number' => $appointment->appointment_number,
            ],
        ]);
    }

    // =============================================
    // CLINIC/ADMIN ENDPOINTS
    // =============================================

    /**
     * Get all appointments for clinic management (web admin)
     */
    public function clinicIndex(Request $request)
    {
        $user = $request->user();
        $query = Appointment::with(['service', 'clinic', 'patient', 'dermatologist']);

        // Filter by clinic for owner/staff
        if ($user->hasRole('owner')) {
            $ownedClinic = $user->ownedClinic;
            if ($ownedClinic) {
                $query->where('clinic_id', $ownedClinic->id);
            } else {
                $query->whereRaw('1 = 0');
            }
        } elseif ($user->hasRole('staff')) {
            $invitedClinic = $user->invitedClinic;
            if ($invitedClinic) {
                $query->where('clinic_id', $invitedClinic->id);
            } else {
                $query->whereRaw('1 = 0');
            }
        } elseif ($user->hasRole('branch_manager')) {
            $clinicIds = $user->clinics()->pluck('clinics.id');
            if ($clinicIds->isNotEmpty()) {
                $query->whereIn('clinic_id', $clinicIds);
            } else {
                $query->whereRaw('1 = 0');
            }
        }
        // platform_admin sees all

        // Filter by status
        if ($request->has('status') && $request->status !== 'all') {
            $query->where('status', $request->status);
        }

        // Filter by date range
        if ($request->filled('date_from')) {
            $query->whereDate('appointment_date', '>=', $request->date_from);
        }
        if ($request->filled('date_to')) {
            $query->whereDate('appointment_date', '<=', $request->date_to);
        }

        // Filter by service
        if ($request->has('service_id')) {
            $query->where('service_id', $request->service_id);
        }

        // Search by patient name or appointment number
        if ($request->has('search') && $request->search) {
            $search = $request->search;
            $query->where(function ($q) use ($search) {
                $q->where('appointment_number', 'like', "%{$search}%")
                    ->orWhereHas('patient', function ($pq) use ($search) {
                        $pq->where('name', 'like', "%{$search}%")
                            ->orWhere('email', 'like', "%{$search}%");
                    });
            });
        }

        // Order by appointment date
        $query->orderBy('appointment_date', 'desc')
            ->orderBy('appointment_time', 'desc');

        $appointments = $query->paginate($request->get('per_page', 15));

        return response()->json([
            'success' => true,
            'data' => $appointments->items(),
            'meta' => [
                'current_page' => $appointments->currentPage(),
                'last_page' => $appointments->lastPage(),
                'per_page' => $appointments->perPage(),
                'total' => $appointments->total(),
                'from' => $appointments->firstItem(),
                'to' => $appointments->lastItem(),
            ],
        ]);
    }

    /**
     * Get a single appointment for clinic view
     */
    public function clinicShow(Request $request, $id)
    {
        $user = $request->user();
        $query = Appointment::with(['service', 'clinic', 'patient', 'dermatologist', 'consultation'])
            ->where('id', $id);

        // Filter by clinic for owner/staff
        if ($user->hasRole('owner')) {
            $ownedClinic = $user->ownedClinic;
            if ($ownedClinic) {
                $query->where('clinic_id', $ownedClinic->id);
            } else {
                $query->whereRaw('1 = 0');
            }
        } elseif ($user->hasRole('staff')) {
            $invitedClinic = $user->invitedClinic;
            if ($invitedClinic) {
                $query->where('clinic_id', $invitedClinic->id);
            } else {
                $query->whereRaw('1 = 0');
            }
        } elseif ($user->hasRole('branch_manager')) {
            $clinicIds = $user->clinics()->pluck('clinics.id');
            if ($clinicIds->isNotEmpty()) {
                $query->whereIn('clinic_id', $clinicIds);
            } else {
                $query->whereRaw('1 = 0');
            }
        }

        $appointment = $query->first();

        if (!$appointment) {
            return response()->json([
                'success' => false,
                'message' => 'Appointment not found or you do not have access.',
            ], 404);
        }

        return response()->json([
            'success' => true,
            'data' => $appointment,
        ]);
    }

    /**
     * Confirm/Approve an appointment (clinic action)
     */
    public function confirm(Request $request, $id)
    {
        $appointment = $this->getAppointmentForClinic($request->user(), $id);

        if (!$appointment) {
            return response()->json([
                'success' => false,
                'message' => 'Appointment not found or you do not have access.',
            ], 404);
        }

        if ($appointment->status !== Appointment::STATUS_PENDING) {
            return response()->json([
                'success' => false,
                'message' => 'Only pending appointments can be confirmed.',
            ], 422);
        }

        $appointment->update([
            'status' => Appointment::STATUS_CONFIRMED,
        ]);

        $appointment->load(['service', 'clinic', 'patient']);

        return response()->json([
            'success' => true,
            'message' => 'Appointment confirmed successfully.',
            'data' => $appointment,
        ]);
    }

    /**
     * Start an appointment (clinic action)
     */
    public function start(Request $request, $id)
    {
        $appointment = $this->getAppointmentForClinic($request->user(), $id);

        if (!$appointment) {
            return response()->json([
                'success' => false,
                'message' => 'Appointment not found or you do not have access.',
            ], 404);
        }

        if ($appointment->status !== Appointment::STATUS_CONFIRMED) {
            return response()->json([
                'success' => false,
                'message' => 'Only confirmed appointments can be started.',
            ], 422);
        }

        $appointment->update([
            'status' => Appointment::STATUS_IN_PROGRESS,
            'started_at' => now(),
        ]);

        $appointment->load(['service', 'clinic', 'patient']);

        return response()->json([
            'success' => true,
            'message' => 'Appointment started.',
            'data' => $appointment,
        ]);
    }

    /**
     * Complete an appointment (clinic action)
     */
    public function complete(Request $request, $id)
    {
        $appointment = $this->getAppointmentForClinic($request->user(), $id);

        if (!$appointment) {
            return response()->json([
                'success' => false,
                'message' => 'Appointment not found or you do not have access.',
            ], 404);
        }

        if (!in_array($appointment->status, [Appointment::STATUS_CONFIRMED, Appointment::STATUS_IN_PROGRESS])) {
            return response()->json([
                'success' => false,
                'message' => 'This appointment cannot be completed.',
            ], 422);
        }

        $updateData = [
            'status' => Appointment::STATUS_COMPLETED,
            'completed_at' => now(),
            'clinic_notes' => $request->clinic_notes,
        ];

        // Only mark as paid if it's a cash/pay-at-clinic or partially paid (balance settled at clinic)
        if ($appointment->payment_status !== Appointment::PAYMENT_PAID) {
            $updateData['payment_status'] = Appointment::PAYMENT_PAID;
            $updateData['amount_paid'] = $appointment->total_amount;
            $updateData['paid_at'] = now();
            if (!$appointment->payment_method) {
                $updateData['payment_method'] = 'cash';
            }
        }

        $appointment->update($updateData);

        $appointment->load(['service', 'clinic', 'patient']);

        return response()->json([
            'success' => true,
            'message' => 'Appointment completed successfully.',
            'data' => $appointment,
        ]);
    }

    /**
     * Mark as no-show (clinic action)
     */
    public function noShow(Request $request, $id)
    {
        $appointment = $this->getAppointmentForClinic($request->user(), $id);

        if (!$appointment) {
            return response()->json([
                'success' => false,
                'message' => 'Appointment not found or you do not have access.',
            ], 404);
        }

        if (!in_array($appointment->status, [Appointment::STATUS_PENDING, Appointment::STATUS_CONFIRMED])) {
            return response()->json([
                'success' => false,
                'message' => 'This appointment cannot be marked as no-show.',
            ], 422);
        }

        $appointment->update([
            'status' => Appointment::STATUS_NO_SHOW,
        ]);

        $appointment->load(['service', 'clinic', 'patient']);

        return response()->json([
            'success' => true,
            'message' => 'Appointment marked as no-show.',
            'data' => $appointment,
        ]);
    }

    /**
     * Reject/Cancel an appointment (clinic action)
     */
    public function reject(Request $request, $id)
    {
        $request->validate([
            'cancellation_reason' => 'required|string|max:500',
        ]);

        $appointment = $this->getAppointmentForClinic($request->user(), $id);

        if (!$appointment) {
            return response()->json([
                'success' => false,
                'message' => 'Appointment not found or you do not have access.',
            ], 404);
        }

        if (!in_array($appointment->status, [Appointment::STATUS_PENDING, Appointment::STATUS_CONFIRMED])) {
            return response()->json([
                'success' => false,
                'message' => 'This appointment cannot be rejected.',
            ], 422);
        }

        $appointment->update([
            'status' => Appointment::STATUS_CANCELLED,
            'cancellation_reason' => $request->cancellation_reason,
            'cancelled_at' => now(),
            'cancelled_by' => Auth::id(),
        ]);

        $appointment->load(['service', 'clinic', 'patient']);

        return response()->json([
            'success' => true,
            'message' => 'Appointment rejected.',
            'data' => $appointment,
        ]);
    }

    /**
     * Assign a dermatologist to an appointment (owner/clinic admin action).
     */
    public function assignDermatologist(Request $request, $id)
    {
        $request->validate([
            'dermatologist_id' => 'required|exists:users,id',
        ]);

        $appointment = $this->getAppointmentForClinic($request->user(), $id);

        if (!$appointment) {
            return response()->json([
                'success' => false,
                'message' => 'Appointment not found or you do not have access.',
            ], 404);
        }

        if (in_array($appointment->status, [Appointment::STATUS_CANCELLED, Appointment::STATUS_COMPLETED])) {
            return response()->json([
                'success' => false,
                'message' => 'Cannot assign a doctor to a completed or cancelled appointment.',
            ], 422);
        }

        // Verify dermatologist belongs to the same clinic
        $dermatologist = \App\Models\User::find($request->dermatologist_id);
        if (!$dermatologist) {
            return response()->json([
                'success' => false,
                'message' => 'Dermatologist not found.',
            ], 404);
        }

        $appointment->update([
            'dermatologist_id' => $request->dermatologist_id,
        ]);

        $appointment->load(['service', 'clinic', 'patient', 'dermatologist']);

        return response()->json([
            'success' => true,
            'message' => 'Dermatologist assigned to appointment.',
            'data' => $appointment,
        ]);
    }

    /**
     * Get clinic dermatologists available for assignment.
     */
    public function clinicDermatologists(Request $request)
    {
        $user = $request->user();

        $clinicId = null;
        if ($user->bypassesRbac()) {
            $clinicId = $request->query('clinic_id');
        } elseif ($user->hasRole('owner')) {
            $clinicId = $user->ownedClinic?->id;
        } elseif ($user->hasRole('branch_manager') || $user->hasRole('staff')) {
            $clinicId = $user->invited_by_clinic_id;
        }

        if (!$clinicId) {
            return response()->json(['success' => true, 'data' => []]);
        }

        // Get dermatologists in this clinic (either as owner or invited staff)
        $dermatologists = \App\Models\User::where(function ($q) use ($clinicId) {
                // Owners who own this clinic and are also dermatologists
                $q->whereHas('ownedClinic', function ($q2) use ($clinicId) {
                    $q2->where('id', $clinicId);
                })->where('is_also_dermatologist', true);
            })
            ->orWhere(function ($q) use ($clinicId) {
                // Invited dermatologists
                $q->where('invited_by_clinic_id', $clinicId)
                  ->where(function ($q2) {
                      $q2->where('user_type', 'dermatologist')
                         ->orWhereHas('roles', function ($q3) {
                             $q3->where('name', 'dermatologist');
                         });
                  });
            })
            ->select('id', 'name', 'email', 'user_type')
            ->orderBy('name')
            ->get();

        return response()->json([
            'success' => true,
            'data' => $dermatologists,
        ]);
    }

    /**
     * Get appointment statistics for dashboard
     */
    public function statistics(Request $request)
    {
        $user = $request->user();
        $today = now()->toDateString();

        // Build base query with clinic filter
        $baseQuery = function () use ($user) {
            $query = Appointment::query();

            if ($user->hasRole('owner')) {
                $ownedClinic = $user->ownedClinic;
                if ($ownedClinic) {
                    $query->where('clinic_id', $ownedClinic->id);
                } else {
                    $query->whereRaw('1 = 0');
                }
            } elseif ($user->hasRole('staff')) {
                $invitedClinic = $user->invitedClinic;
                if ($invitedClinic) {
                    $query->where('clinic_id', $invitedClinic->id);
                } else {
                    $query->whereRaw('1 = 0');
                }
            } elseif ($user->hasRole('branch_manager')) {
                $clinicIds = $user->clinics()->pluck('clinics.id');
                if ($clinicIds->isNotEmpty()) {
                    $query->whereIn('clinic_id', $clinicIds);
                } else {
                    $query->whereRaw('1 = 0');
                }
            }
            // platform_admin sees all

            return $query;
        };

        $stats = [
            'pending' => $baseQuery()->where('status', Appointment::STATUS_PENDING)->count(),
            'confirmed' => $baseQuery()->where('status', Appointment::STATUS_CONFIRMED)->count(),
            'today' => $baseQuery()->whereDate('appointment_date', $today)
                ->whereNotIn('status', [Appointment::STATUS_CANCELLED])
                ->count(),
            'completed_this_week' => $baseQuery()->where('status', Appointment::STATUS_COMPLETED)
                ->whereBetween('completed_at', [now()->startOfWeek(), now()->endOfWeek()])
                ->count(),
        ];

        return response()->json([
            'success' => true,
            'data' => $stats,
        ]);
    }

    /**
     * Get appointment for clinic management with access control.
     */
    private function getAppointmentForClinic($user, $id)
    {
        $query = Appointment::where('id', $id);

        if ($user->hasRole('owner')) {
            $ownedClinic = $user->ownedClinic;
            if ($ownedClinic) {
                $query->where('clinic_id', $ownedClinic->id);
            } else {
                return null;
            }
        } elseif ($user->hasRole('staff')) {
            $invitedClinic = $user->invitedClinic;
            if ($invitedClinic) {
                $query->where('clinic_id', $invitedClinic->id);
            } else {
                return null;
            }
        } elseif ($user->hasRole('branch_manager')) {
            $clinicIds = $user->clinics()->pluck('clinics.id');
            if ($clinicIds->isNotEmpty()) {
                $query->whereIn('clinic_id', $clinicIds);
            } else {
                return null;
            }
        }
        // platform_admin can access all

        return $query->first();
    }

    /**
     * Rate a completed appointment (patient only).
     */
    public function rate(Request $request, $id)
    {
        $user = $request->user();
        $appointment = Appointment::where('patient_id', $user->id)->findOrFail($id);

        if ($appointment->status !== Appointment::STATUS_COMPLETED) {
            return response()->json([
                'success' => false,
                'message' => 'Can only rate completed appointments.',
            ], 422);
        }

        if ($appointment->rating) {
            return response()->json([
                'success' => false,
                'message' => 'Appointment already rated.',
            ], 422);
        }

        $validated = $request->validate([
            'rating' => 'required|integer|between:1,5',
            'review' => 'nullable|string|max:1000',
        ]);

        $appointment->update([
            'rating' => $validated['rating'],
            'review' => $validated['review'] ?? null,
            'reviewed_at' => now(),
        ]);

        // Auto-update service average rating
        if ($appointment->service_id) {
            $avg = Appointment::where('service_id', $appointment->service_id)
                ->whereNotNull('rating')->avg('rating');
            $count = Appointment::where('service_id', $appointment->service_id)
                ->whereNotNull('rating')->count();

            \App\Models\Service::where('id', $appointment->service_id)->update([
                'average_rating' => round($avg, 2),
                'total_reviews' => $count,
            ]);
        }

        return response()->json([
            'success' => true,
            'data' => $appointment,
            'message' => 'Thank you for your feedback!',
        ]);
    }

    /**
     * Create PayMongo payment session for an appointment.
     */
    public function createPaymentSession(Request $request, $id)
    {
        $user = Auth::user();
        $appointment = Appointment::where('id', $id)
            ->where('patient_id', $user->id)
            ->firstOrFail();

        if ($appointment->payment_status === Appointment::PAYMENT_PAID) {
            return response()->json(['success' => false, 'message' => 'Appointment is already paid.'], 422);
        }

        $request->validate([
            'payment_method' => 'required|in:gcash,card,maya',
            'payment_type' => 'nullable|in:full,downpayment',
        ]);

        $paymentMethod = $request->input('payment_method');
        $paymentType = $request->input('payment_type', 'full');

        // Downpayment only allowed when a downpayment amount is set and nothing has been paid yet
        if ($paymentType === 'downpayment' && (!$appointment->downpayment_amount || $appointment->amount_paid > 0)) {
            $paymentType = 'full';
        }

        $chargeAmount = $paymentType === 'downpayment'
            ? (float) $appointment->downpayment_amount
            : (float) $appointment->total_amount - (float) $appointment->amount_paid;

        $paymongoService = new \App\Services\PayMongoService();
        $frontendUrl = config('app.frontend_url', 'http://localhost:5173');

        $description = $paymentType === 'downpayment'
            ? "Downpayment for appointment {$appointment->appointment_number}"
            : "Appointment {$appointment->appointment_number}";

        $session = $paymongoService->createCheckoutSession([
            'amount' => $chargeAmount,
            'description' => $description,
            'payment_methods' => \App\Services\PayMongoService::mapPaymentMethods($paymentMethod),
            'success_url' => "{$frontendUrl}/my-appointments/{$appointment->id}?payment=success",
            'cancel_url' => "{$frontendUrl}/my-appointments/{$appointment->id}?payment=cancelled",
            'metadata' => [
                'appointment_id' => $appointment->id,
                'patient_id' => $user->id,
                'payment_method' => $paymentMethod,
                'payment_type' => $paymentType,
                'amount' => (string) $chargeAmount,
            ],
            'billing' => [
                'name' => $user->name,
                'email' => $user->email,
                'phone' => $this->formatPhoneForPayMongo($user->phone_number),
            ],
        ]);

        if (!$session) {
            return response()->json(['success' => false, 'message' => 'Failed to create payment session. Please try again.'], 500);
        }

        $appointment->update([
            'payment_reference' => $session['checkout_session_id'],
            'payment_method' => $paymentMethod,
        ]);

        return response()->json([
            'success' => true,
            'data' => [
                'checkout_url' => $session['checkout_url'],
                'session_id' => $session['checkout_session_id'],
            ],
            'message' => 'Payment session created.',
        ]);
    }

    /**
     * Verify PayMongo payment for an appointment.
     */
    public function verifyPayment(Request $request, $id)
    {
        $user = Auth::user();
        $appointment = Appointment::where('id', $id)
            ->where('patient_id', $user->id)
            ->with(['clinic.tenant'])
            ->firstOrFail();

        if ($appointment->payment_status === Appointment::PAYMENT_PAID) {
            return response()->json(['success' => true, 'message' => 'Payment already verified.', 'data' => $appointment]);
        }

        $sessionId = $appointment->payment_reference;
        if (!$sessionId) {
            return response()->json(['success' => false, 'message' => 'No payment session found.'], 422);
        }

        $paymongoService = new \App\Services\PayMongoService();
        $session = $paymongoService->getCheckoutSession($sessionId);

        if (!$session || empty($session['payments'])) {
            return response()->json(['success' => false, 'message' => 'Payment not yet completed. Please complete payment first.'], 422);
        }

        // Payment verified — update payment status only; clinic staff must confirm the appointment
        $paymentType = $session['metadata']['payment_type'] ?? 'full';
        $paidAmount = isset($session['metadata']['amount'])
            ? (float) $session['metadata']['amount']
            : (float) $appointment->total_amount;

        // Guard against double-counting a re-verified downpayment session
        if ($paymentType === 'downpayment'
            && (float) $appointment->amount_paid >= (float) $appointment->downpayment_amount
            && (float) $appointment->amount_paid > 0) {
            return response()->json(['success' => true, 'message' => 'Downpayment already verified.', 'data' => $appointment]);
        }

        $newAmountPaid = (float) $appointment->amount_paid + $paidAmount;
        $isFullyPaid = $newAmountPaid >= (float) $appointment->total_amount;

        $appointment->update([
            'payment_status' => $isFullyPaid ? Appointment::PAYMENT_PAID : Appointment::PAYMENT_PARTIAL,
            'amount_paid' => min($newAmountPaid, (float) $appointment->total_amount),
            'paid_at' => $isFullyPaid ? now() : $appointment->paid_at,
            'payment_reference' => $sessionId,
            'payment_method' => $session['metadata']['payment_method'] ?? $appointment->payment_method,
        ]);

        // Dispatch commission event for the amount actually collected
        try {
            if ($appointment->clinic?->tenant) {
                PaymentCompleted::dispatch(
                    $appointment->clinic->tenant->id,
                    'appointment',
                    $appointment->id,
                    $paidAmount
                );
            }
        } catch (\Exception $e) {
            \Illuminate\Support\Facades\Log::error('Appointment payment event failed: ' . $e->getMessage());
        }

        $appointment->load(['service', 'clinic', 'dermatologist']);

        return response()->json([
            'success' => true,
            'message' => 'Payment verified successfully!',
            'data' => $appointment,
        ]);
    }

    /**
     * Mark appointment as cash payment (pay at clinic).
     */
    public function markCashPayment(Request $request, $id)
    {
        $appointment = Appointment::where('id', $id)
            ->where('patient_id', Auth::id())
            ->firstOrFail();

        if ($appointment->payment_status === Appointment::PAYMENT_PAID) {
            return response()->json(['success' => false, 'message' => 'Already paid.'], 422);
        }

        $appointment->update([
            'payment_method' => 'cash',
        ]);

        $appointment->load(['service', 'clinic']);

        return response()->json([
            'success' => true,
            'message' => 'Cash payment selected. Please pay at the clinic. Awaiting clinic confirmation.',
            'data' => $appointment,
        ]);
    }

    /**
     * Format phone number for PayMongo billing (E.164 format).
     */
    private function formatPhoneForPayMongo(?string $phone): string
    {
        if (!$phone) return '+639000000000';
        $phone = preg_replace('/[^0-9]/', '', $phone);
        if (str_starts_with($phone, '09') && strlen($phone) === 11) {
            return '+63' . substr($phone, 1);
        }
        if (str_starts_with($phone, '639') && strlen($phone) === 12) {
            return '+' . $phone;
        }
        if (str_starts_with($phone, '+')) return $phone;
        return '+63' . $phone;
    }
}
