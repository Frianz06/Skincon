<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Appointment;
use App\Models\Clinic;
use App\Models\Consultation;
use App\Models\CredentialSubmission;
use App\Models\DermatologistSchedule;
use App\Models\Order;
use App\Models\Product;
use App\Models\Service;
use App\Models\User;
use App\Services\PermissionCatalogService;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Carbon\Carbon;

class DashboardController extends Controller
{
    /**
     * Get dashboard data based on user permissions
     * Dashboard widget visibility is DERIVED from resource permissions
     * No explicit view_dashboard_* permissions - widgets appear based on what you can view
     */
    public function index(Request $request): JsonResponse
    {
        $user = $request->user();
        $widgets = [];
        
        // Get derived widget visibility from PermissionCatalogService
        $widgetVisibility = PermissionCatalogService::dashboardWidgets($user);

        // Super Admin / Platform widgets
        if ($widgetVisibility['credentials'] ?? false) {
            $widgets['credentials'] = $this->getCredentialStats();
        }

        if ($widgetVisibility['users'] ?? false) {
            $widgets['users'] = $this->getUserStats();
        }

        if ($widgetVisibility['clinics'] ?? false) {
            $widgets['clinics'] = $this->getClinicStats();
        }

        // Tenant / Clinic widgets
        if ($widgetVisibility['consultations'] ?? false) {
            $widgets['consultations'] = $this->getConsultationStats($user);
        }

        if ($widgetVisibility['appointments'] ?? false) {
            $widgets['appointments'] = $this->getAppointmentStats($user);
        }

        if ($widgetVisibility['orders'] ?? false) {
            $widgets['orders'] = $this->getOrderStats($user);
        }

        if ($widgetVisibility['products'] ?? false) {
            $widgets['products'] = $this->getProductStats($user);
        }

        if ($widgetVisibility['services'] ?? false) {
            $widgets['services'] = $this->getServiceStats($user);
        }

        // Dermatologist-specific widgets
        if ($widgetVisibility['schedule'] ?? false) {
            $widgets['schedule'] = $this->getScheduleStats($user);
        }

        if ($widgetVisibility['revenue'] ?? false) {
            $widgets['revenue'] = $this->getRevenueStats($user);
        }

        return response()->json([
            'success' => true,
            'data' => [
                'user' => [
                    'name' => $user->name,
                    'roles' => $user->getRoleNames(),
                    'permissions' => $user->getAllPermissions()->pluck('name'),
                    'is_patient' => $user->hasRole('patient') || $user->user_type === 'patient',
                ],
                'widgets' => $widgets,
                'widget_visibility' => $widgetVisibility, // For debugging
            ],
        ]);
    }

    /**
     * Credential verification stats (Super Admin)
     */
    private function getCredentialStats(): array
    {
        return [
            'total' => CredentialSubmission::count(),
            'pending' => CredentialSubmission::whereIn('status', ['pending', 'under_review'])->count(),
            'approved' => CredentialSubmission::where('status', 'approved')->count(),
            'rejected' => CredentialSubmission::where('status', 'rejected')->count(),
            'recent' => CredentialSubmission::with('user:id,name,email')
                ->latest()
                ->take(5)
                ->get()
                ->map(fn ($s) => [
                    'id' => $s->id,
                    'user_name' => $s->user?->name,
                    'status' => $s->status,
                    'created_at' => $s->created_at,
                ]),
        ];
    }

    /**
     * User stats (Super Admin)
     */
    private function getUserStats(): array
    {
        return [
            'total' => User::count(),
            'patients' => User::where('user_type', 'patient')->count(),
            'dermatologists' => User::where('user_type', 'dermatologist')->count(),
            'pending_approval' => User::where('approval_status', 'pending')
                ->where('user_type', 'dermatologist')
                ->count(),
            'new_this_week' => User::where('created_at', '>=', Carbon::now()->subWeek())->count(),
        ];
    }

    /**
     * Clinic stats (Super Admin)
     */
    private function getClinicStats(): array
    {
        return [
            'total' => Clinic::count(),
            'active' => Clinic::where('is_active', true)->count(),
            'inactive' => Clinic::where('is_active', false)->count(),
        ];
    }

    /**
     * Consultation stats (Clinic Admin / Dermatologist)
     */
    private function getConsultationStats(User $user): array
    {
        $query = Consultation::query();

        // If not super admin and doesn't bypass RBAC, scope to user's consultations
        if (!$user->hasRole('platform_admin') && !$user->bypassesRbac()) {
            if ($user->hasRole('patient') || $user->user_type === 'patient') {
                $query->where('patient_id', $user->id);
            } elseif ($user->hasRole('dermatologist')) {
                $query->where('dermatologist_id', $user->id);
            } elseif ($user->hasRole('owner')) {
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
        }

        $baseQuery = clone $query;

        return [
            'total' => (clone $query)->count(),
            'pending' => (clone $query)->where('status', 'pending')->count(),
            'assigned' => (clone $query)->where('status', 'assigned')->count(),
            'in_progress' => (clone $query)->where('status', 'in_progress')->count(),
            'completed' => (clone $query)->where('status', 'completed')->count(),
            'today' => (clone $query)->whereDate('scheduled_at', Carbon::today())->count(),
            'upcoming' => (clone $query)
                ->whereIn('status', ['pending', 'assigned'])
                ->where('scheduled_at', '>=', Carbon::today())
                ->orderBy('scheduled_at')
                ->take(5)
                ->get()
                ->map(fn ($c) => [
                    'id' => $c->id,
                    'patient_name' => $c->patient?->name,
                    'scheduled_at' => $c->scheduled_at,
                    'status' => $c->status,
                ]),
        ];
    }

    /**
     * Appointment stats (Clinic Admin)
     */
    private function getAppointmentStats(User $user): array
    {
        $query = Appointment::query();

        // Scope based on role
        if (!$user->hasRole('platform_admin') && !$user->bypassesRbac()) {
            if ($user->hasRole('patient') || $user->user_type === 'patient') {
                $query->where('user_id', $user->id);
            } elseif ($user->hasRole('owner')) {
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
        }

        return [
            'total' => (clone $query)->count(),
            'pending' => (clone $query)->where('status', 'pending')->count(),
            'confirmed' => (clone $query)->where('status', 'confirmed')->count(),
            'completed' => (clone $query)->where('status', 'completed')->count(),
            'cancelled' => (clone $query)->where('status', 'cancelled')->count(),
            'today' => (clone $query)->whereDate('appointment_date', Carbon::today())->count(),
            'this_week' => (clone $query)
                ->whereBetween('appointment_date', [Carbon::now()->startOfWeek(), Carbon::now()->endOfWeek()])
                ->count(),
        ];
    }

    /**
     * Order stats (Clinic Admin)
     */
    private function getOrderStats(User $user): array
    {
        $query = Order::query();

        // Scope based on role
        if (!$user->hasRole('platform_admin') && !$user->bypassesRbac()) {
            if ($user->hasRole('patient') || $user->user_type === 'patient') {
                $query->where('user_id', $user->id);
            } elseif ($user->hasRole('owner')) {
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
        }

        return [
            'total' => (clone $query)->count(),
            'pending' => (clone $query)->where('status', 'pending')->count(),
            'processing' => (clone $query)->where('status', 'processing')->count(),
            'shipped' => (clone $query)->where('status', 'shipped')->count(),
            'delivered' => (clone $query)->where('status', 'delivered')->count(),
            'completed' => (clone $query)->where('status', 'completed')->count(),
            'cancelled' => (clone $query)->whereIn('status', ['cancelled', 'rejected'])->count(),
            'total_revenue' => (clone $query)->where('status', 'completed')->sum('total_amount'),
            'today_revenue' => (clone $query)
                ->where('status', 'completed')
                ->whereDate('created_at', Carbon::today())
                ->sum('total_amount'),
        ];
    }

    /**
     * Product stats (Clinic Admin)
     */
    private function getProductStats(User $user): array
    {
        $query = Product::query();

        // Scope based on role
        if (!$user->hasRole('platform_admin') && !$user->bypassesRbac()) {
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
        }

        return [
            'total' => (clone $query)->count(),
            'active' => (clone $query)->where('is_active', true)->count(),
            'low_stock' => (clone $query)->where('stock_quantity', '<=', 10)->where('stock_quantity', '>', 0)->count(),
            'out_of_stock' => (clone $query)->where('stock_quantity', 0)->count(),
        ];
    }

    /**
     * Service stats (Clinic Admin)
     */
    private function getServiceStats(User $user): array
    {
        $query = Service::query();

        // Scope based on role
        if (!$user->hasRole('platform_admin') && !$user->bypassesRbac()) {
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
        }

        return [
            'total' => (clone $query)->count(),
            'active' => (clone $query)->where('is_active', true)->count(),
            'inactive' => (clone $query)->where('is_active', false)->count(),
        ];
    }

    /**
     * Schedule stats (Dermatologist)
     */
    private function getScheduleStats(User $user): array
    {
        $today = Carbon::today();
        $tomorrow = Carbon::tomorrow();

        // Get dermatologist's schedule
        $schedules = DermatologistSchedule::where('dermatologist_id', $user->id)->get();

        $todayDayName = strtolower($today->format('l'));
        $todaySchedule = $schedules->where('day_of_week', $todayDayName)->where('is_available', true)->first();

        return [
            'available_days' => $schedules->where('is_available', true)->count(),
            'today_available' => $todaySchedule ? true : false,
            'today_hours' => $todaySchedule ? [
                'start' => $todaySchedule->start_time,
                'end' => $todaySchedule->end_time,
            ] : null,
            'upcoming_consultations' => Consultation::where('dermatologist_id', $user->id)
                ->whereIn('status', ['pending', 'assigned', 'in_progress'])
                ->where('scheduled_at', '>=', $today)
                ->count(),
        ];
    }

    /**
     * Revenue stats (Clinic Admin)
     */
    private function getRevenueStats(User $user): array
    {
        $orderQuery = Order::where('status', 'completed');
        $appointmentQuery = Appointment::where('status', 'completed');

        // Scope based on role
        if (!$user->hasRole('platform_admin') && !$user->bypassesRbac()) {
            if ($user->hasRole('owner')) {
                $ownedClinic = $user->ownedClinic;
                if ($ownedClinic) {
                    $orderQuery->where('clinic_id', $ownedClinic->id);
                    $appointmentQuery->where('clinic_id', $ownedClinic->id);
                } else {
                    $orderQuery->whereRaw('1 = 0');
                    $appointmentQuery->whereRaw('1 = 0');
                }
            } elseif ($user->hasRole('staff')) {
                $invitedClinic = $user->invitedClinic;
                if ($invitedClinic) {
                    $orderQuery->where('clinic_id', $invitedClinic->id);
                    $appointmentQuery->where('clinic_id', $invitedClinic->id);
                } else {
                    $orderQuery->whereRaw('1 = 0');
                    $appointmentQuery->whereRaw('1 = 0');
                }
            } elseif ($user->hasRole('branch_manager')) {
                $clinicIds = $user->clinics()->pluck('clinics.id');
                if ($clinicIds->isNotEmpty()) {
                    $orderQuery->whereIn('clinic_id', $clinicIds);
                    $appointmentQuery->whereIn('clinic_id', $clinicIds);
                } else {
                    $orderQuery->whereRaw('1 = 0');
                    $appointmentQuery->whereRaw('1 = 0');
                }
            }
        }

        $today = Carbon::today();
        $thisWeekStart = Carbon::now()->startOfWeek();
        $thisMonthStart = Carbon::now()->startOfMonth();

        return [
            'orders' => [
                'today' => (clone $orderQuery)->whereDate('created_at', $today)->sum('total_amount'),
                'this_week' => (clone $orderQuery)->where('created_at', '>=', $thisWeekStart)->sum('total_amount'),
                'this_month' => (clone $orderQuery)->where('created_at', '>=', $thisMonthStart)->sum('total_amount'),
                'total' => (clone $orderQuery)->sum('total_amount'),
            ],
            'appointments' => [
                'today' => (clone $appointmentQuery)->whereDate('appointment_date', $today)->sum('total_amount'),
                'this_week' => (clone $appointmentQuery)->where('appointment_date', '>=', $thisWeekStart)->sum('total_amount'),
                'this_month' => (clone $appointmentQuery)->where('appointment_date', '>=', $thisMonthStart)->sum('total_amount'),
                'total' => (clone $appointmentQuery)->sum('total_amount'),
            ],
        ];
    }
}
