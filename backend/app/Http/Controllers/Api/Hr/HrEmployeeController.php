<?php

namespace App\Http\Controllers\Api\Hr;

use App\Http\Controllers\Controller;
use App\Models\HrEmployee;
use App\Models\User;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class HrEmployeeController extends Controller
{
    /**
     * List employees with filters.
     */
    public function index(Request $request): JsonResponse
    {
        $user = $request->user();

        if (! $user->bypassesRbac() && ! $user->can('view_hr_employees')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $query = HrEmployee::with([
            'user:id,name,email,profile_photo_path',
            'user.roles:id,name',
            'clinic:id,name',
            'department:id,name',
            'position:id,title',
            'workSchedule:id,name,code',
        ]);

        // Apply filters
        if ($request->filled('clinic_id')) {
            $query->forClinic($request->clinic_id);
        }

        if ($request->filled('department_id')) {
            $query->forDepartment($request->department_id);
        }

        if ($request->filled('employment_status')) {
            $query->status($request->employment_status);
        }

        if ($request->filled('employment_type')) {
            $query->where('employment_type', $request->employment_type);
        }

        if ($request->filled('user_id')) {
            $query->where('user_id', $request->user_id);
        }

        if ($request->filled('role')) {
            $query->whereHas('user.roles', function ($q) use ($request) {
                $q->where('name', $request->role);
            });
        }

        if ($request->filled('search')) {
            $search = $request->search;
            $query->where(function ($q) use ($search) {
                $q->where('employee_number', 'like', "%{$search}%")
                  ->orWhereHas('user', function ($uq) use ($search) {
                      $uq->where('name', 'like', "%{$search}%")
                         ->orWhere('email', 'like', "%{$search}%");
                  });
            });
        }

        $employees = $query->orderBy('employee_number')
            ->paginate($request->get('per_page', 15));

        return response()->json([
            'success' => true,
            'data' => $employees->items(),
            'meta' => [
                'current_page' => $employees->currentPage(),
                'last_page' => $employees->lastPage(),
                'per_page' => $employees->perPage(),
                'total' => $employees->total(),
            ],
        ]);
    }

    /**
     * Create an employee record (link existing user to HR).
     */
    public function store(Request $request): JsonResponse
    {
        $user = $request->user();

        if (! $user->bypassesRbac() && ! $user->can('manage_hr_employees')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $validated = $request->validate([
            'user_id' => 'required|exists:users,id|unique:hr_employees,user_id',
            'clinic_id' => 'nullable|exists:clinics,id',
            'department_id' => 'nullable|exists:hr_departments,id',
            'position_id' => 'nullable|exists:hr_positions,id',
            'work_schedule_id' => 'nullable|exists:hr_work_schedules,id',
            'employment_type' => 'sometimes|in:full_time,part_time,contract,probationary',
            'employment_status' => 'sometimes|in:active,on_leave,suspended,terminated,resigned',
            'date_hired' => 'sometimes|date',
            'date_regularized' => 'nullable|date|after_or_equal:date_hired',
            'basic_salary' => 'sometimes|numeric|min:0',
            'pay_frequency' => 'sometimes|in:monthly,semi_monthly,weekly',
            'bank_name' => 'nullable|string|max:255',
            'bank_account_number' => 'nullable|string|max:255',
            'bank_account_name' => 'nullable|string|max:255',
            'tax_id_number' => 'nullable|string|max:50',
            'sss_number' => 'nullable|string|max:50',
            'philhealth_number' => 'nullable|string|max:50',
            'pagibig_number' => 'nullable|string|max:50',
            'emergency_contact_name' => 'nullable|string|max:255',
            'emergency_contact_phone' => 'nullable|string|max:50',
            'emergency_contact_relationship' => 'nullable|string|max:100',
            'notes' => 'nullable|string',
        ]);

        // Apply defaults for optional fields
        $validated = array_merge([
            'employment_type' => 'full_time',
            'date_hired' => now()->toDateString(),
            'basic_salary' => 0,
            'pay_frequency' => 'semi_monthly',
        ], $validated);

        $employee = DB::transaction(function () use ($validated) {
            return HrEmployee::create($validated);
        });

        $employee->load([
            'user:id,name,email,profile_photo_path',
            'department:id,name',
            'position:id,title',
        ]);

        return response()->json([
            'success' => true,
            'data' => $employee,
            'message' => 'Employee record created successfully.',
        ], 201);
    }

    /**
     * Show a single employee.
     */
    public function show(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        if (! $user->bypassesRbac() && ! $user->can('view_hr_employees')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $employee = HrEmployee::with([
            'user:id,name,email,profile_photo_path,phone_number',
            'clinic:id,name',
            'department:id,name,code',
            'position:id,title,code,salary_grade',
            'workSchedule:id,name,code',
        ])->findOrFail($id);

        return response()->json([
            'success' => true,
            'data' => $employee,
        ]);
    }

    /**
     * Update an employee record.
     */
    public function update(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        if (! $user->bypassesRbac() && ! $user->can('manage_hr_employees')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $employee = HrEmployee::findOrFail($id);

        $validated = $request->validate([
            'clinic_id' => 'nullable|exists:clinics,id',
            'department_id' => 'nullable|exists:hr_departments,id',
            'position_id' => 'nullable|exists:hr_positions,id',
            'work_schedule_id' => 'nullable|exists:hr_work_schedules,id',
            'employment_type' => 'sometimes|in:full_time,part_time,contract,probationary',
            'employment_status' => 'sometimes|in:active,on_leave,suspended,terminated,resigned',
            'date_hired' => 'sometimes|date',
            'date_regularized' => 'nullable|date',
            'date_separated' => 'nullable|date',
            'basic_salary' => 'sometimes|numeric|min:0',
            'pay_frequency' => 'sometimes|in:monthly,semi_monthly,weekly',
            'bank_name' => 'nullable|string|max:255',
            'bank_account_number' => 'nullable|string|max:255',
            'bank_account_name' => 'nullable|string|max:255',
            'tax_id_number' => 'nullable|string|max:50',
            'sss_number' => 'nullable|string|max:50',
            'philhealth_number' => 'nullable|string|max:50',
            'pagibig_number' => 'nullable|string|max:50',
            'emergency_contact_name' => 'nullable|string|max:255',
            'emergency_contact_phone' => 'nullable|string|max:50',
            'emergency_contact_relationship' => 'nullable|string|max:100',
            'notes' => 'nullable|string',
        ]);

        // If status changed to terminated/resigned, auto-set date_separated
        if (
            isset($validated['employment_status']) &&
            in_array($validated['employment_status'], ['terminated', 'resigned']) &&
            empty($validated['date_separated'])
        ) {
            $validated['date_separated'] = now()->toDateString();
        }

        $employee->update($validated);
        $employee->load([
            'user:id,name,email,profile_photo_path',
            'department:id,name',
            'position:id,title',
            'workSchedule:id,name,code',
        ]);

        return response()->json([
            'success' => true,
            'data' => $employee,
            'message' => 'Employee record updated successfully.',
        ]);
    }

    /**
     * Delete an employee record (soft delete).
     */
    public function destroy(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        if (! $user->bypassesRbac() && ! $user->can('manage_hr_employees')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $employee = HrEmployee::findOrFail($id);
        $employee->delete();

        return response()->json([
            'success' => true,
            'message' => 'Employee record deleted successfully.',
        ]);
    }

    /**
     * Get summary stats for HR dashboard.
     */
    public function summary(Request $request): JsonResponse
    {
        $user = $request->user();

        if (! $user->bypassesRbac() && ! $user->can('view_hr_employees')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $totalActive = HrEmployee::active()->count();
        $totalOnLeave = HrEmployee::status('on_leave')->count();
        $totalSuspended = HrEmployee::status('suspended')->count();
        $newHiresThisMonth = HrEmployee::where('date_hired', '>=', now()->startOfMonth())->count();

        // Department breakdown
        $departmentBreakdown = HrEmployee::active()
            ->select('department_id', DB::raw('count(*) as count'))
            ->groupBy('department_id')
            ->with('department:id,name')
            ->get()
            ->map(fn($item) => [
                'department' => $item->department?->name ?? 'Unassigned',
                'count' => $item->count,
            ]);

        // Employment type breakdown
        $typeBreakdown = HrEmployee::active()
            ->select('employment_type', DB::raw('count(*) as count'))
            ->groupBy('employment_type')
            ->pluck('count', 'employment_type');

        return response()->json([
            'success' => true,
            'data' => [
                'total_active' => $totalActive,
                'total_on_leave' => $totalOnLeave,
                'total_suspended' => $totalSuspended,
                'new_hires_this_month' => $newHiresThisMonth,
                'department_breakdown' => $departmentBreakdown,
                'employment_type_breakdown' => $typeBreakdown,
            ],
        ]);
    }

    /**
     * Assign a work schedule to an employee.
     */
    public function assignSchedule(Request $request, int $id): JsonResponse
    {
        $user = $request->user();

        if (! $user->bypassesRbac() && ! $user->can('manage_hr_employees') && ! $user->can('manage_hr_schedules')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $employee = HrEmployee::findOrFail($id);

        $validated = $request->validate([
            'work_schedule_id' => 'nullable|exists:hr_work_schedules,id',
        ]);

        $employee->update(['work_schedule_id' => $validated['work_schedule_id']]);
        $employee->load('workSchedule:id,name,code');

        return response()->json([
            'success' => true,
            'data' => $employee,
            'message' => 'Work schedule assigned successfully.',
        ]);
    }

    /**
     * Get users that are not yet linked to an HR employee record.
     * Scoped to the current tenant's users only.
     */
    public function availableUsers(Request $request): JsonResponse
    {
        $user = $request->user();

        if (! $user->bypassesRbac() && ! $user->can('manage_hr_employees')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $linkedUserIds = HrEmployee::pluck('user_id');

        $query = User::whereNotIn('id', $linkedUserIds)
            ->where('user_type', '!=', 'patient')
            ->where('user_type', '!=', 'platform_admin')
            ->select('id', 'name', 'email', 'user_type')
            ->orderBy('name');

        // Scope to current tenant's users (non-platform_admin sees only their tenant)
        if (! $user->bypassesRbac() && $user->tenant_id) {
            $query->where('tenant_id', $user->tenant_id);
        }

        return response()->json([
            'success' => true,
            'data' => $query->get(),
        ]);
    }
}
