<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Appointment;
use App\Models\Consultation;
use App\Models\Order;
use App\Models\User;
use Carbon\Carbon;
use Carbon\CarbonPeriod;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class AnalyticsController extends Controller
{
    /**
     * Get consultation trends over time
     */
    public function consultationTrends(Request $request): JsonResponse
    {
        $user = $request->user();
        $days = (int) $request->get('days', 30);
        $days = min($days, 365); // Max 1 year

        $startDate = Carbon::now()->subDays($days)->startOfDay();
        $endDate = Carbon::now()->endOfDay();

        $query = Consultation::query()
            ->whereBetween('created_at', [$startDate, $endDate]);

        // Apply tenant scoping
        if (!$user->bypassesRbac()) {
            $clinicId = $this->getUserClinicId($user);
            if ($clinicId) {
                $query->where('clinic_id', $clinicId);
            } else {
                return response()->json([
                    'success' => true,
                    'data' => ['labels' => [], 'datasets' => []],
                ]);
            }
        }

        // Group by date
        $consultations = $query
            ->selectRaw('DATE(created_at) as date, status, COUNT(*) as count')
            ->groupBy('date', 'status')
            ->orderBy('date')
            ->get();

        // Generate date range
        $period = CarbonPeriod::create($startDate, $endDate);
        $labels = [];
        $allData = [];
        $completedData = [];
        $pendingData = [];
        $cancelledData = [];

        foreach ($period as $date) {
            $dateStr = $date->format('Y-m-d');
            $labels[] = $date->format('M d');

            $dayData = $consultations->where('date', $dateStr);
            $allData[] = $dayData->sum('count');
            $completedData[] = $dayData->where('status', 'completed')->sum('count');
            $pendingData[] = $dayData->where('status', 'pending')->sum('count');
            $cancelledData[] = $dayData->where('status', 'cancelled')->sum('count');
        }

        return response()->json([
            'success' => true,
            'data' => [
                'labels' => $labels,
                'datasets' => [
                    [
                        'label' => 'All Consultations',
                        'data' => $allData,
                        'borderColor' => '#3B82F6',
                        'backgroundColor' => 'rgba(59, 130, 246, 0.1)',
                        'fill' => true,
                    ],
                    [
                        'label' => 'Completed',
                        'data' => $completedData,
                        'borderColor' => '#10B981',
                        'backgroundColor' => 'rgba(16, 185, 129, 0.1)',
                        'fill' => true,
                    ],
                    [
                        'label' => 'Pending',
                        'data' => $pendingData,
                        'borderColor' => '#F59E0B',
                        'backgroundColor' => 'rgba(245, 158, 11, 0.1)',
                        'fill' => true,
                    ],
                ],
            ],
        ]);
    }

    /**
     * Get revenue trends over time
     */
    public function revenueTrends(Request $request): JsonResponse
    {
        $user = $request->user();
        $days = (int) $request->get('days', 30);
        $days = min($days, 365);

        $startDate = Carbon::now()->subDays($days)->startOfDay();
        $endDate = Carbon::now()->endOfDay();

        // Orders revenue
        $orderQuery = Order::query()
            ->where('status', 'completed')
            ->whereBetween('created_at', [$startDate, $endDate]);

        // Appointments revenue
        $appointmentQuery = Appointment::query()
            ->where('status', 'completed')
            ->whereBetween('appointment_date', [$startDate, $endDate]);

        // Apply tenant scoping
        if (!$user->bypassesRbac()) {
            $clinicId = $this->getUserClinicId($user);
            if ($clinicId) {
                $orderQuery->where('clinic_id', $clinicId);
                $appointmentQuery->where('clinic_id', $clinicId);
            } else {
                return response()->json([
                    'success' => true,
                    'data' => ['labels' => [], 'datasets' => []],
                ]);
            }
        }

        $orders = $orderQuery
            ->selectRaw('DATE(created_at) as date, SUM(total_amount) as revenue')
            ->groupBy('date')
            ->orderBy('date')
            ->get()
            ->keyBy('date');

        $appointments = $appointmentQuery
            ->selectRaw('DATE(appointment_date) as date, SUM(total_amount) as revenue')
            ->groupBy('date')
            ->orderBy('date')
            ->get()
            ->keyBy('date');

        // Generate date range
        $period = CarbonPeriod::create($startDate, $endDate);
        $labels = [];
        $orderData = [];
        $appointmentData = [];
        $totalData = [];

        foreach ($period as $date) {
            $dateStr = $date->format('Y-m-d');
            $labels[] = $date->format('M d');

            $orderRevenue = $orders->get($dateStr)->revenue ?? 0;
            $appointmentRevenue = $appointments->get($dateStr)->revenue ?? 0;

            $orderData[] = round((float) $orderRevenue, 2);
            $appointmentData[] = round((float) $appointmentRevenue, 2);
            $totalData[] = round((float) $orderRevenue + (float) $appointmentRevenue, 2);
        }

        return response()->json([
            'success' => true,
            'data' => [
                'labels' => $labels,
                'datasets' => [
                    [
                        'label' => 'Total Revenue',
                        'data' => $totalData,
                        'borderColor' => '#8B5CF6',
                        'backgroundColor' => 'rgba(139, 92, 246, 0.1)',
                        'fill' => true,
                    ],
                    [
                        'label' => 'Product Orders',
                        'data' => $orderData,
                        'borderColor' => '#10B981',
                        'backgroundColor' => 'rgba(16, 185, 129, 0.1)',
                        'fill' => true,
                    ],
                    [
                        'label' => 'Service Bookings',
                        'data' => $appointmentData,
                        'borderColor' => '#3B82F6',
                        'backgroundColor' => 'rgba(59, 130, 246, 0.1)',
                        'fill' => true,
                    ],
                ],
            ],
        ]);
    }

    /**
     * Get user growth trends (Super Admin only)
     */
    public function userGrowth(Request $request): JsonResponse
    {
        $user = $request->user();

        // Only super admin can view user growth
        if (!$user->bypassesRbac() && !$user->hasRole('platform_admin')) {
            return response()->json([
                'success' => false,
                'message' => 'Unauthorized',
            ], 403);
        }

        $days = (int) $request->get('days', 30);
        $days = min($days, 365);

        $startDate = Carbon::now()->subDays($days)->startOfDay();
        $endDate = Carbon::now()->endOfDay();

        $users = User::query()
            ->whereBetween('created_at', [$startDate, $endDate])
            ->selectRaw('DATE(created_at) as date, user_type, COUNT(*) as count')
            ->groupBy('date', 'user_type')
            ->orderBy('date')
            ->get();

        // Generate date range
        $period = CarbonPeriod::create($startDate, $endDate);
        $labels = [];
        $patientData = [];
        $dermatologistData = [];
        $totalData = [];

        foreach ($period as $date) {
            $dateStr = $date->format('Y-m-d');
            $labels[] = $date->format('M d');

            $dayData = $users->where('date', $dateStr);
            $patients = $dayData->where('user_type', 'patient')->sum('count');
            $dermatologists = $dayData->where('user_type', 'dermatologist')->sum('count');

            $patientData[] = $patients;
            $dermatologistData[] = $dermatologists;
            $totalData[] = $patients + $dermatologists;
        }

        return response()->json([
            'success' => true,
            'data' => [
                'labels' => $labels,
                'datasets' => [
                    [
                        'label' => 'Total Users',
                        'data' => $totalData,
                        'borderColor' => '#6366F1',
                        'backgroundColor' => 'rgba(99, 102, 241, 0.1)',
                        'fill' => true,
                    ],
                    [
                        'label' => 'Patients',
                        'data' => $patientData,
                        'borderColor' => '#10B981',
                        'backgroundColor' => 'rgba(16, 185, 129, 0.1)',
                        'fill' => true,
                    ],
                    [
                        'label' => 'Dermatologists',
                        'data' => $dermatologistData,
                        'borderColor' => '#F59E0B',
                        'backgroundColor' => 'rgba(245, 158, 11, 0.1)',
                        'fill' => true,
                    ],
                ],
            ],
        ]);
    }

    /**
     * Get order status distribution
     */
    public function orderDistribution(Request $request): JsonResponse
    {
        $user = $request->user();

        $query = Order::query();

        // Apply tenant scoping
        if (!$user->bypassesRbac()) {
            $clinicId = $this->getUserClinicId($user);
            if ($clinicId) {
                $query->where('clinic_id', $clinicId);
            } else {
                return response()->json([
                    'success' => true,
                    'data' => ['labels' => [], 'datasets' => []],
                ]);
            }
        }

        $distribution = $query
            ->selectRaw('status, COUNT(*) as count')
            ->groupBy('status')
            ->get();

        $labels = [];
        $data = [];
        $colors = [
            'pending' => '#F59E0B',
            'processing' => '#3B82F6',
            'shipped' => '#8B5CF6',
            'delivered' => '#10B981',
            'completed' => '#059669',
            'cancelled' => '#EF4444',
            'rejected' => '#DC2626',
        ];
        $backgroundColors = [];

        foreach ($distribution as $item) {
            $labels[] = ucfirst($item->status);
            $data[] = $item->count;
            $backgroundColors[] = $colors[$item->status] ?? '#6B7280';
        }

        return response()->json([
            'success' => true,
            'data' => [
                'labels' => $labels,
                'datasets' => [
                    [
                        'data' => $data,
                        'backgroundColor' => $backgroundColors,
                    ],
                ],
            ],
        ]);
    }

    /**
     * Get consultation status distribution
     */
    public function consultationDistribution(Request $request): JsonResponse
    {
        $user = $request->user();

        $query = Consultation::query();

        // Apply tenant scoping
        if (!$user->bypassesRbac()) {
            $clinicId = $this->getUserClinicId($user);
            if ($clinicId) {
                $query->where('clinic_id', $clinicId);
            } elseif ($user->hasRole('dermatologist')) {
                $query->where('dermatologist_id', $user->id);
            } else {
                return response()->json([
                    'success' => true,
                    'data' => ['labels' => [], 'datasets' => []],
                ]);
            }
        }

        $distribution = $query
            ->selectRaw('status, COUNT(*) as count')
            ->groupBy('status')
            ->get();

        $labels = [];
        $data = [];
        $colors = [
            'pending' => '#F59E0B',
            'assigned' => '#3B82F6',
            'in_progress' => '#8B5CF6',
            'completed' => '#10B981',
            'cancelled' => '#EF4444',
        ];
        $backgroundColors = [];

        foreach ($distribution as $item) {
            $labels[] = ucfirst(str_replace('_', ' ', $item->status));
            $data[] = $item->count;
            $backgroundColors[] = $colors[$item->status] ?? '#6B7280';
        }

        return response()->json([
            'success' => true,
            'data' => [
                'labels' => $labels,
                'datasets' => [
                    [
                        'data' => $data,
                        'backgroundColor' => $backgroundColors,
                    ],
                ],
            ],
        ]);
    }

    /**
     * Get summary statistics for analytics dashboard
     */
    public function summary(Request $request): JsonResponse
    {
        $user = $request->user();
        $days = (int) $request->get('days', 30);

        $startDate = Carbon::now()->subDays($days)->startOfDay();
        $previousStartDate = Carbon::now()->subDays($days * 2)->startOfDay();
        $previousEndDate = $startDate;

        $summary = [];

        // Apply tenant scoping for queries
        $clinicId = null;
        if (!$user->bypassesRbac()) {
            $clinicId = $this->getUserClinicId($user);
        }

        // Consultations
        $consultationQuery = Consultation::query();
        $prevConsultationQuery = Consultation::query();
        if ($clinicId) {
            $consultationQuery->where('clinic_id', $clinicId);
            $prevConsultationQuery->where('clinic_id', $clinicId);
        } elseif (!$user->bypassesRbac() && $user->hasRole('dermatologist')) {
            $consultationQuery->where('dermatologist_id', $user->id);
            $prevConsultationQuery->where('dermatologist_id', $user->id);
        }

        $currentConsultations = (clone $consultationQuery)->where('created_at', '>=', $startDate)->count();
        $previousConsultations = (clone $prevConsultationQuery)
            ->whereBetween('created_at', [$previousStartDate, $previousEndDate])
            ->count();

        $summary['consultations'] = [
            'current' => $currentConsultations,
            'previous' => $previousConsultations,
            'change' => $previousConsultations > 0
                ? round((($currentConsultations - $previousConsultations) / $previousConsultations) * 100, 1)
                : ($currentConsultations > 0 ? 100 : 0),
        ];

        // Revenue (Orders + Appointments)
        if ($clinicId || $user->bypassesRbac()) {
            $orderQuery = Order::where('status', 'completed');
            $prevOrderQuery = Order::where('status', 'completed');
            $appointmentQuery = Appointment::where('status', 'completed');
            $prevAppointmentQuery = Appointment::where('status', 'completed');

            if ($clinicId) {
                $orderQuery->where('clinic_id', $clinicId);
                $prevOrderQuery->where('clinic_id', $clinicId);
                $appointmentQuery->where('clinic_id', $clinicId);
                $prevAppointmentQuery->where('clinic_id', $clinicId);
            }

            $currentRevenue = (clone $orderQuery)->where('created_at', '>=', $startDate)->sum('total_amount')
                + (clone $appointmentQuery)->where('appointment_date', '>=', $startDate)->sum('total_amount');

            $previousRevenue = (clone $prevOrderQuery)
                    ->whereBetween('created_at', [$previousStartDate, $previousEndDate])
                    ->sum('total_amount')
                + (clone $prevAppointmentQuery)
                    ->whereBetween('appointment_date', [$previousStartDate, $previousEndDate])
                    ->sum('total_amount');

            $summary['revenue'] = [
                'current' => round((float) $currentRevenue, 2),
                'previous' => round((float) $previousRevenue, 2),
                'change' => $previousRevenue > 0
                    ? round((($currentRevenue - $previousRevenue) / $previousRevenue) * 100, 1)
                    : ($currentRevenue > 0 ? 100 : 0),
            ];
        }

        // Orders
        if ($clinicId || $user->bypassesRbac()) {
            $orderQuery = Order::query();
            $prevOrderQuery = Order::query();

            if ($clinicId) {
                $orderQuery->where('clinic_id', $clinicId);
                $prevOrderQuery->where('clinic_id', $clinicId);
            }

            $currentOrders = (clone $orderQuery)->where('created_at', '>=', $startDate)->count();
            $previousOrders = (clone $prevOrderQuery)
                ->whereBetween('created_at', [$previousStartDate, $previousEndDate])
                ->count();

            $summary['orders'] = [
                'current' => $currentOrders,
                'previous' => $previousOrders,
                'change' => $previousOrders > 0
                    ? round((($currentOrders - $previousOrders) / $previousOrders) * 100, 1)
                    : ($currentOrders > 0 ? 100 : 0),
            ];
        }

        // User growth (Super Admin only)
        if ($user->bypassesRbac() || $user->hasRole('platform_admin')) {
            $currentUsers = User::where('created_at', '>=', $startDate)->count();
            $previousUsers = User::whereBetween('created_at', [$previousStartDate, $previousEndDate])->count();

            $summary['users'] = [
                'current' => $currentUsers,
                'previous' => $previousUsers,
                'change' => $previousUsers > 0
                    ? round((($currentUsers - $previousUsers) / $previousUsers) * 100, 1)
                    : ($currentUsers > 0 ? 100 : 0),
            ];
        }

        return response()->json([
            'success' => true,
            'data' => [
                'period' => $days,
                'summary' => $summary,
            ],
        ]);
    }

    /**
     * Helper to get user's clinic ID based on role
     */
    private function getUserClinicId(User $user): ?int
    {
        if ($user->hasRole('owner')) {
            return $user->ownedClinic?->id;
        }

        if ($user->hasRole('staff')) {
            return $user->invitedClinic?->id;
        }

        if ($user->hasRole('branch_manager')) {
            return $user->clinics()->first()?->id;
        }

        return null;
    }
}
