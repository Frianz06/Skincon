<?php

namespace Database\Seeders;

use App\Models\HrDepartment;
use App\Models\HrEmployee;
use App\Models\HrLeaveBalance;
use App\Models\HrLeaveRequest;
use App\Models\HrLeaveType;
use App\Models\HrPosition;
use App\Models\HrSalaryComponent;
use App\Models\HrTimeEntry;
use App\Models\User;
use App\Services\PayrollComputationService;
use App\Models\HrPayrollRun;
use Illuminate\Database\Seeder;
use Illuminate\Support\Carbon;

class HrPayrollSeeder extends Seeder
{
    use SkipsWhenDemoDataDisabled;

    /**
     * Seed HR & Payroll data for Owner One's tenant (tenant_id=6, clinic_id=9).
     *
     * Creates: departments, positions, employees, salary components,
     * attendance records, leave types/balances, and a computed payroll run.
     */
    public function run(): void
    {
        if ($this->demoDataDisabled()) {
            return;
        }

        $tenantId = 6;
        $clinicId = 9;

        // Resolve the 3 users under this tenant
        $ownerUser = User::find(86);   // Owner One
        $derma1User = User::find(87);  // Derma 1
        $derma2User = User::find(88);  // Derma Two

        if (!$ownerUser) {
            $this->command->error('Owner One (user 86) not found. Run ComprehensiveDataSeeder first.');
            return;
        }

        $this->command->info('Seeding HR & Payroll data for Owner One (Tenant #6)...');

        // ──────────────────────────────────────────────
        // 1. Departments
        // ──────────────────────────────────────────────
        $this->command->info('  → Creating departments...');

        $deptClinical = HrDepartment::updateOrCreate(
            ['tenant_id' => $tenantId, 'code' => 'CLINICAL'],
            ['clinic_id' => $clinicId, 'name' => 'Clinical Services', 'description' => 'Dermatology consultations and treatments', 'is_active' => true]
        );

        $deptAdmin = HrDepartment::updateOrCreate(
            ['tenant_id' => $tenantId, 'code' => 'ADMIN'],
            ['clinic_id' => $clinicId, 'name' => 'Administration', 'description' => 'Clinic administration and management', 'is_active' => true]
        );

        // ──────────────────────────────────────────────
        // 2. Positions
        // ──────────────────────────────────────────────
        $this->command->info('  → Creating positions...');

        $posClinicOwner = HrPosition::updateOrCreate(
            ['tenant_id' => $tenantId, 'code' => 'OWNER'],
            ['department_id' => $deptAdmin->id, 'title' => 'Clinic Owner / Director', 'salary_grade' => 'SG-5', 'is_active' => true]
        );

        $posDermatologist = HrPosition::updateOrCreate(
            ['tenant_id' => $tenantId, 'code' => 'DERMA'],
            ['department_id' => $deptClinical->id, 'title' => 'Dermatologist', 'salary_grade' => 'SG-4', 'is_active' => true]
        );

        // ──────────────────────────────────────────────
        // 3. Employees
        // ──────────────────────────────────────────────
        $this->command->info('  → Creating employee records...');

        // Owner One — already has an auto-created HR record, update it
        $empOwner = HrEmployee::updateOrCreate(
            ['tenant_id' => $tenantId, 'user_id' => $ownerUser->id],
            [
                'department_id' => $deptAdmin->id,
                'position_id' => $posClinicOwner->id,
                'employment_type' => 'full_time',
                'employment_status' => 'active',
                'date_hired' => '2025-06-01',
                'date_regularized' => '2025-12-01',
                'basic_salary' => 75000.00,
                'pay_frequency' => 'semi_monthly',
                'sss_number' => '33-1234567-8',
                'philhealth_number' => '12-123456789-0',
                'pagibig_number' => '1234-5678-9012',
                'tax_id_number' => '123-456-789-000',
                'emergency_contact_name' => 'Maria Silang',
                'emergency_contact_phone' => '09171234567',
            ]
        );

        // Derma 1
        $empDerma1 = HrEmployee::updateOrCreate(
            ['tenant_id' => $tenantId, 'user_id' => $derma1User->id],
            [
                'department_id' => $deptClinical->id,
                'position_id' => $posDermatologist->id,
                'employment_type' => 'full_time',
                'employment_status' => 'active',
                'date_hired' => '2025-08-15',
                'date_regularized' => '2026-02-15',
                'basic_salary' => 55000.00,
                'pay_frequency' => 'semi_monthly',
                'sss_number' => '33-7654321-0',
                'philhealth_number' => '12-987654321-0',
                'pagibig_number' => '9876-5432-1098',
                'tax_id_number' => '987-654-321-000',
                'emergency_contact_name' => 'Juan Dela Cruz',
                'emergency_contact_phone' => '09189876543',
            ]
        );

        // Derma Two
        $empDerma2 = HrEmployee::updateOrCreate(
            ['tenant_id' => $tenantId, 'user_id' => $derma2User->id],
            [
                'department_id' => $deptClinical->id,
                'position_id' => $posDermatologist->id,
                'employment_type' => 'part_time',
                'employment_status' => 'active',
                'date_hired' => '2025-10-01',
                'basic_salary' => 35000.00,
                'pay_frequency' => 'semi_monthly',
                'sss_number' => '33-1112233-4',
                'philhealth_number' => '12-111222333-0',
                'pagibig_number' => '1111-2222-3333',
                'tax_id_number' => '111-222-333-000',
                'emergency_contact_name' => 'Ana Santos',
                'emergency_contact_phone' => '09201112233',
            ]
        );

        // Set department head
        $deptClinical->update(['head_employee_id' => $empDerma1->id]);
        $deptAdmin->update(['head_employee_id' => $empOwner->id]);

        $employees = [$empOwner, $empDerma1, $empDerma2];

        // ──────────────────────────────────────────────
        // 4. Salary Components (PH-standard)
        // ──────────────────────────────────────────────
        $this->command->info('  → Creating salary components...');

        $salaryComponents = [
            // Earnings
            [
                'name' => 'Rice Subsidy',
                'code' => 'RICE_SUB',
                'type' => 'earning',
                'category' => 'allowance',
                'is_taxable' => false,
                'is_mandatory' => false,
                'computation_type' => 'fixed',
                'default_amount' => 2000.00,
                'sort_order' => 10,
            ],
            [
                'name' => 'Transportation Allowance',
                'code' => 'TRANSPO',
                'type' => 'earning',
                'category' => 'allowance',
                'is_taxable' => false,
                'is_mandatory' => false,
                'computation_type' => 'fixed',
                'default_amount' => 1500.00,
                'sort_order' => 20,
            ],
            [
                'name' => 'Clothing Allowance',
                'code' => 'CLOTHING',
                'type' => 'earning',
                'category' => 'allowance',
                'is_taxable' => false,
                'is_mandatory' => false,
                'computation_type' => 'fixed',
                'default_amount' => 500.00,
                'sort_order' => 30,
            ],
            // Deductions — PH Government Mandatories
            [
                'name' => 'SSS Contribution',
                'code' => 'SSS',
                'type' => 'deduction',
                'category' => 'government',
                'is_taxable' => false,
                'is_mandatory' => true,
                'computation_type' => 'percentage',
                'percentage_base' => 'basic_salary',
                'percentage_value' => 0.045, // 4.5% employee share
                'sort_order' => 100,
            ],
            [
                'name' => 'PhilHealth Contribution',
                'code' => 'PHILHEALTH',
                'type' => 'deduction',
                'category' => 'government',
                'is_taxable' => false,
                'is_mandatory' => true,
                'computation_type' => 'percentage',
                'percentage_base' => 'basic_salary',
                'percentage_value' => 0.025, // 2.5% employee share (5% total split)
                'sort_order' => 110,
            ],
            [
                'name' => 'Pag-IBIG Contribution',
                'code' => 'PAGIBIG',
                'type' => 'deduction',
                'category' => 'government',
                'is_taxable' => false,
                'is_mandatory' => true,
                'computation_type' => 'fixed',
                'default_amount' => 200.00, // Standard Pag-IBIG cap
                'sort_order' => 120,
            ],
            [
                'name' => 'Withholding Tax',
                'code' => 'WTAX',
                'type' => 'deduction',
                'category' => 'tax',
                'is_taxable' => false,
                'is_mandatory' => true,
                'computation_type' => 'percentage',
                'percentage_base' => 'basic_salary',
                'percentage_value' => 0.10, // Simplified 10% (actual is bracket-based)
                'sort_order' => 130,
            ],
        ];

        foreach ($salaryComponents as $component) {
            HrSalaryComponent::updateOrCreate(
                ['tenant_id' => $tenantId, 'code' => $component['code']],
                array_merge($component, ['tenant_id' => $tenantId, 'is_active' => true])
            );
        }

        // ──────────────────────────────────────────────
        // 5. Leave Types
        // ──────────────────────────────────────────────
        $this->command->info('  → Creating leave types...');

        $leaveTypes = [
            ['name' => 'Vacation Leave', 'code' => 'VL', 'default_days_per_year' => 15, 'is_paid' => true, 'is_carry_over' => true, 'max_carry_over_days' => 5, 'requires_document' => false],
            ['name' => 'Sick Leave', 'code' => 'SL', 'default_days_per_year' => 15, 'is_paid' => true, 'is_carry_over' => false, 'max_carry_over_days' => 0, 'requires_document' => true],
            ['name' => 'Emergency Leave', 'code' => 'EL', 'default_days_per_year' => 3, 'is_paid' => true, 'is_carry_over' => false, 'max_carry_over_days' => 0, 'requires_document' => false],
            ['name' => 'Maternity Leave', 'code' => 'ML', 'default_days_per_year' => 105, 'is_paid' => true, 'is_carry_over' => false, 'max_carry_over_days' => 0, 'requires_document' => true],
            ['name' => 'Paternity Leave', 'code' => 'PL', 'default_days_per_year' => 7, 'is_paid' => true, 'is_carry_over' => false, 'max_carry_over_days' => 0, 'requires_document' => true],
        ];

        $createdLeaveTypes = [];
        foreach ($leaveTypes as $lt) {
            $createdLeaveTypes[$lt['code']] = HrLeaveType::updateOrCreate(
                ['tenant_id' => $tenantId, 'code' => $lt['code']],
                array_merge($lt, ['tenant_id' => $tenantId, 'is_active' => true])
            );
        }

        // ──────────────────────────────────────────────
        // 6. Leave Balances (2026)
        // ──────────────────────────────────────────────
        $this->command->info('  → Creating leave balances...');

        foreach ($employees as $emp) {
            foreach (['VL', 'SL', 'EL'] as $code) {
                $lt = $createdLeaveTypes[$code];

                // Simulate some usage for realism
                $used = match (true) {
                    $emp->id === $empOwner->id && $code === 'VL' => 3,
                    $emp->id === $empOwner->id && $code === 'SL' => 1,
                    $emp->id === $empDerma1->id && $code === 'VL' => 5,
                    $emp->id === $empDerma1->id && $code === 'SL' => 2,
                    $emp->id === $empDerma2->id && $code === 'VL' => 1,
                    default => 0,
                };

                HrLeaveBalance::updateOrCreate(
                    ['employee_id' => $emp->id, 'leave_type_id' => $lt->id, 'year' => 2026],
                    [
                        'tenant_id' => $tenantId,
                        'total_days' => $lt->default_days_per_year,
                        'used_days' => $used,
                        'pending_days' => 0,
                        'remaining_days' => $lt->default_days_per_year - $used,
                        'carried_over_days' => $code === 'VL' ? 2 : 0,
                    ]
                );
            }
        }

        // ──────────────────────────────────────────────
        // 7. Leave Requests (sample)
        // ──────────────────────────────────────────────
        $this->command->info('  → Creating sample leave requests...');

        // Derma 1 took VL Jan 6-10 (approved)
        HrLeaveRequest::updateOrCreate(
            ['tenant_id' => $tenantId, 'employee_id' => $empDerma1->id, 'start_date' => '2026-01-06'],
            [
                'leave_type_id' => $createdLeaveTypes['VL']->id,
                'end_date' => '2026-01-10',
                'total_days' => 5,
                'is_half_day' => false,
                'reason' => 'Family vacation',
                'status' => 'approved',
                'reviewed_by' => $ownerUser->id,
                'reviewed_at' => '2026-01-03 10:00:00',
            ]
        );

        // Owner took SL Jan 20 (approved)
        HrLeaveRequest::updateOrCreate(
            ['tenant_id' => $tenantId, 'employee_id' => $empOwner->id, 'start_date' => '2026-01-20'],
            [
                'leave_type_id' => $createdLeaveTypes['SL']->id,
                'end_date' => '2026-01-20',
                'total_days' => 1,
                'is_half_day' => false,
                'reason' => 'Medical check-up',
                'status' => 'approved',
                'reviewed_by' => $ownerUser->id,
                'reviewed_at' => '2026-01-19 14:00:00',
            ]
        );

        // ──────────────────────────────────────────────
        // 8. Attendance / Time Entries (Jan 1-31, 2026)
        // ──────────────────────────────────────────────
        $this->command->info('  → Generating attendance records for Jan 2026...');

        // Delete existing time entries for this period to avoid duplicates
        $existingEmployeeIds = collect($employees)->pluck('id')->toArray();
        HrTimeEntry::whereIn('employee_id', $existingEmployeeIds)
            ->where('date', '>=', '2026-01-01')
            ->where('date', '<=', '2026-01-31')
            ->delete();

        $janStart = Carbon::parse('2026-01-01');
        $janEnd = Carbon::parse('2026-01-31');

        // Days Derma 1 is on leave (VL: Jan 6-10)
        $derma1LeaveDays = collect();
        for ($d = Carbon::parse('2026-01-06'); $d->lte(Carbon::parse('2026-01-10')); $d->addDay()) {
            $derma1LeaveDays->push($d->toDateString());
        }

        // Day Owner is on SL (Jan 20)
        $ownerLeaveDays = collect(['2026-01-20']);

        $cursor = $janStart->copy();
        while ($cursor->lte($janEnd)) {
            // Skip weekends
            if ($cursor->isWeekend()) {
                $cursor->addDay();
                continue;
            }

            $dateStr = $cursor->toDateString();

            foreach ($employees as $emp) {
                // Skip leave days
                if ($emp->id === $empDerma1->id && $derma1LeaveDays->contains($dateStr)) {
                    $cursor; // just skip
                    continue;
                }
                if ($emp->id === $empOwner->id && $ownerLeaveDays->contains($dateStr)) {
                    continue;
                }

                // Part-time Derma Two works Mon/Wed/Fri only
                if ($emp->id === $empDerma2->id && in_array($cursor->dayOfWeek, [Carbon::TUESDAY, Carbon::THURSDAY])) {
                    continue;
                }

                $this->createTimeEntry($emp, $dateStr, $tenantId);
            }

            $cursor->addDay();
        }

        // Also seed Feb 1-8 attendance for current period
        $this->command->info('  → Generating attendance records for Feb 1-8, 2026...');

        HrTimeEntry::whereIn('employee_id', $existingEmployeeIds)
            ->where('date', '>=', '2026-02-01')
            ->where('date', '<=', '2026-02-08')
            ->delete();

        $febStart = Carbon::parse('2026-02-01');
        $febEnd = Carbon::parse('2026-02-08');
        $cursor = $febStart->copy();

        while ($cursor->lte($febEnd)) {
            if ($cursor->isWeekend()) {
                $cursor->addDay();
                continue;
            }

            $dateStr = $cursor->toDateString();

            foreach ($employees as $emp) {
                if ($emp->id === $empDerma2->id && in_array($cursor->dayOfWeek, [Carbon::TUESDAY, Carbon::THURSDAY])) {
                    continue;
                }

                $this->createTimeEntry($emp, $dateStr, $tenantId);
            }

            $cursor->addDay();
        }

        // ──────────────────────────────────────────────
        // 9. Payroll Runs (computed via service)
        // ──────────────────────────────────────────────
        $this->command->info('  → Creating payroll runs...');

        // January 1st half (Jan 1-15)
        $pr1 = HrPayrollRun::updateOrCreate(
            ['tenant_id' => $tenantId, 'payroll_number' => 'PR-202601-0001'],
            [
                'period_start' => '2026-01-01',
                'period_end' => '2026-01-15',
                'pay_date' => '2026-01-15',
                'pay_frequency' => 'semi_monthly',
                'status' => 'released',
                'created_by' => $ownerUser->id,
                'approved_by' => $ownerUser->id,
                'approved_at' => '2026-01-14 16:00:00',
                'released_by' => $ownerUser->id,
                'released_at' => '2026-01-15 09:00:00',
                'notes' => 'January 2026 - 1st Half',
            ]
        );

        // January 2nd half (Jan 16-31)
        $pr2 = HrPayrollRun::updateOrCreate(
            ['tenant_id' => $tenantId, 'payroll_number' => 'PR-202601-0002'],
            [
                'period_start' => '2026-01-16',
                'period_end' => '2026-01-31',
                'pay_date' => '2026-01-31',
                'pay_frequency' => 'semi_monthly',
                'status' => 'released',
                'created_by' => $ownerUser->id,
                'approved_by' => $ownerUser->id,
                'approved_at' => '2026-01-30 16:00:00',
                'released_by' => $ownerUser->id,
                'released_at' => '2026-01-31 09:00:00',
                'notes' => 'January 2026 - 2nd Half',
            ]
        );

        // February 1st half (Feb 1-15) — still draft
        $pr3 = HrPayrollRun::updateOrCreate(
            ['tenant_id' => $tenantId, 'payroll_number' => 'PR-202602-0001'],
            [
                'period_start' => '2026-02-01',
                'period_end' => '2026-02-15',
                'pay_date' => '2026-02-15',
                'pay_frequency' => 'semi_monthly',
                'status' => 'draft',
                'created_by' => $ownerUser->id,
                'notes' => 'February 2026 - 1st Half',
            ]
        );

        // ──────────────────────────────────────────────
        // 10. Compute Payroll Items via Service
        // ──────────────────────────────────────────────
        $this->command->info('  → Computing payroll for all runs...');

        $payrollService = new PayrollComputationService();

        foreach ([$pr1, $pr2, $pr3] as $run) {
            $run->refresh();
            $payrollService->computePayroll($run);
            $run->refresh();
            $this->command->info("    ✓ {$run->payroll_number}: {$run->employee_count} employees, Net ₱" . number_format($run->total_net, 2));
        }

        // ──────────────────────────────────────────────
        // Done
        // ──────────────────────────────────────────────
        $this->command->info('');
        $this->command->info('✅ HR & Payroll seeding complete!');
        $this->command->info("   Departments: 2");
        $this->command->info("   Positions: 2");
        $this->command->info("   Employees: 3");
        $this->command->info("   Salary Components: " . count($salaryComponents));
        $this->command->info("   Leave Types: " . count($leaveTypes));
        $this->command->info("   Payroll Runs: 3 (2 released, 1 draft)");

        $totalTimeEntries = HrTimeEntry::whereIn('employee_id', $existingEmployeeIds)->count();
        $this->command->info("   Time Entries: {$totalTimeEntries}");
    }

    /**
     * Create a realistic time entry for an employee on a given date.
     */
    private function createTimeEntry(HrEmployee $employee, string $date, int $tenantId): void
    {
        // Randomize arrival: 70% on time, 20% slightly late, 10% more late
        $rand = mt_rand(1, 100);
        if ($rand <= 70) {
            // On time: 8:30-9:00
            $clockInMinute = mt_rand(30, 59);
            $clockInHour = 8;
        } elseif ($rand <= 90) {
            // Slightly late: 9:01-9:15
            $clockInHour = 9;
            $clockInMinute = mt_rand(1, 15);
        } else {
            // Late: 9:16-9:45
            $clockInHour = 9;
            $clockInMinute = mt_rand(16, 45);
        }

        $clockIn = Carbon::parse("{$date} {$clockInHour}:" . str_pad($clockInMinute, 2, '0', STR_PAD_LEFT) . ':00');

        // Randomize departure: mostly 5-6 PM, some overtime, some undertime
        $rand2 = mt_rand(1, 100);
        if ($rand2 <= 60) {
            // Normal: 5:00-5:30 PM
            $clockOutHour = 17;
            $clockOutMinute = mt_rand(0, 30);
        } elseif ($rand2 <= 80) {
            // Slight overtime: 5:31-6:30 PM
            $clockOutHour = mt_rand(17, 18);
            $clockOutMinute = $clockOutHour === 17 ? mt_rand(31, 59) : mt_rand(0, 30);
        } elseif ($rand2 <= 90) {
            // Long overtime: 7:00-8:00 PM
            $clockOutHour = mt_rand(19, 20);
            $clockOutMinute = mt_rand(0, 30);
        } else {
            // Early out (undertime): 4:00-4:45 PM
            $clockOutHour = 16;
            $clockOutMinute = mt_rand(0, 45);
        }

        $clockOut = Carbon::parse("{$date} {$clockOutHour}:" . str_pad($clockOutMinute, 2, '0', STR_PAD_LEFT) . ':00');

        // Break: 30 or 60 minutes
        $breakMinutes = mt_rand(0, 1) ? 60 : 30;

        // Calculate totals
        $totalMinutes = $clockIn->diffInMinutes($clockOut) - $breakMinutes;
        $totalHours = round($totalMinutes / 60, 2);

        // Expected: 9AM start, 8h day
        $expectedStart = Carbon::parse("{$date} 09:00:00");
        $isLate = $clockIn->isAfter($expectedStart);
        $lateMinutes = $isLate ? $clockIn->diffInMinutes($expectedStart) : 0;

        // Undertime: less than 8 hours
        $isUndertime = $totalHours < 8;
        $undertimeMinutes = $isUndertime ? (int) ((8 - $totalHours) * 60) : 0;

        // Overtime: more than 8 standard hours
        $overtimeHours = max(0, round($totalHours - 8, 2));

        $status = 'clocked_out';

        HrTimeEntry::updateOrCreate(
            ['employee_id' => $employee->id, 'date' => $date],
            [
                'tenant_id' => $tenantId,
                'clock_in' => $clockIn,
                'clock_out' => $clockOut,
                'break_minutes' => $breakMinutes,
                'total_hours' => $totalHours,
                'overtime_hours' => $overtimeHours,
                'status' => $status,
                'is_late' => $isLate,
                'late_minutes' => $lateMinutes,
                'is_undertime' => $isUndertime,
                'undertime_minutes' => $undertimeMinutes,
            ]
        );
    }
}
