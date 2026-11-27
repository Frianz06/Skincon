<?php

namespace Database\Seeders;

use App\Models\HrEmployee;
use App\Models\HrPayrollConfig;
use App\Models\HrTimeEntry;
use App\Models\Tenant;
use Carbon\Carbon;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;

/**
 * One-off seeder that wipes and regenerates realistic attendance data for a single tenant
 * so we can visually verify the overtime approval flow. Run via:
 *   php artisan db:seed --class=TenantAttendanceDemoSeeder
 *
 * Tenant ID is hardcoded — adjust the constant below to retarget.
 */
class TenantAttendanceDemoSeeder extends Seeder
{
    use SkipsWhenDemoDataDisabled;

    private const TENANT_ID = 6;
    private const DAYS_BACK = 30;

    public function run(): void
    {
        if ($this->demoDataDisabled()) {
            return;
        }

        $tenant = Tenant::find(self::TENANT_ID);
        if (!$tenant) {
            $this->command->error('Tenant ' . self::TENANT_ID . ' not found.');
            return;
        }

        $deleted = DB::table('hr_time_entries')->where('tenant_id', self::TENANT_ID)->delete();
        $this->command->info("Deleted {$deleted} existing time entries for tenant {$tenant->name}.");

        $employees = HrEmployee::with('workSchedule.days')
            ->where('tenant_id', self::TENANT_ID)
            ->get();

        if ($employees->isEmpty()) {
            $this->command->warn('No employees found for this tenant.');
            return;
        }

        $config = HrPayrollConfig::getForTenant(self::TENANT_ID);
        $minOt = (int) $config->minimum_ot_minutes;
        $grace = (int) $config->grace_period_minutes;

        $today = Carbon::today();
        $created = 0;

        foreach ($employees as $idx => $employee) {
            $schedule = $employee->workSchedule;
            if (!$schedule) continue;

            $days = $schedule->days->keyBy('day_of_week');
            // Stagger scenarios across the 3 employees so each shows a different pattern.
            $employeeOffset = $idx;

            for ($dayOffset = self::DAYS_BACK; $dayOffset >= 0; $dayOffset--) {
                $date = $today->copy()->subDays($dayOffset);
                $dayConfig = $days->get($date->dayOfWeek);

                // Skip rest days — no entry generated.
                if (!$dayConfig || $dayConfig->is_rest_day) continue;

                // Skip about 5% of days entirely (absent).
                if ($dayOffset > 2 && random_int(1, 100) <= 5) continue;

                $scenario = $this->pickScenario($dayOffset, $employeeOffset);
                $this->createEntry($employee, $date, $dayConfig, $scenario, $minOt, $grace);
                $created++;
            }
        }

        $this->command->info("Created {$created} time entries across {$employees->count()} employees.");
        $this->command->info('Scenarios: on-time, late, undertime, pending OT, approved OT, rejected OT.');
    }

    /**
     * Pick a scenario deterministically so we always get a good spread.
     * Uses dayOffset so the most recent days carry pending OT (visible for review).
     */
    private function pickScenario(int $dayOffset, int $employeeOffset): string
    {
        // Most recent 3 working days per employee → pending OT (needs review).
        if ($dayOffset <= 2 + $employeeOffset) return 'ot_pending';

        // Rotate through scenarios by day for variety.
        $bucket = ($dayOffset + $employeeOffset) % 10;
        return match ($bucket) {
            0 => 'ot_approved',
            1 => 'ot_rejected',
            2 => 'late',
            3 => 'undertime',
            4 => 'ot_pending_small', // below min_ot threshold — should NOT be flagged
            default => 'on_time',
        };
    }

    private function createEntry(HrEmployee $employee, Carbon $date, $dayConfig, string $scenario, int $minOt, int $grace): void
    {
        $dateStr = $date->toDateString();
        $scheduledStart = Carbon::parse($dateStr . ' ' . $dayConfig->start_time);
        $scheduledEnd = Carbon::parse($dateStr . ' ' . $dayConfig->end_time);

        [$clockIn, $clockOut, $overrides] = $this->scenarioTimes($scenario, $scheduledStart, $scheduledEnd);

        $lateMinutes = 0;
        $isLate = false;
        if ($clockIn->isAfter($scheduledStart->copy()->addMinutes($grace))) {
            $isLate = true;
            $lateMinutes = (int) $scheduledStart->diffInMinutes($clockIn);
        }

        $undertimeMinutes = 0;
        $isUndertime = false;
        if ($clockOut->isBefore($scheduledEnd)) {
            $isUndertime = true;
            $undertimeMinutes = (int) $clockOut->diffInMinutes($scheduledEnd);
        }

        $breakMinutes = method_exists($dayConfig, 'getBreakMinutes') ? $dayConfig->getBreakMinutes() : 60;
        $totalHours = round(($clockIn->diffInMinutes($clockOut) - $breakMinutes) / 60, 2);

        // Overtime detection
        $detectedOtMinutes = 0;
        $overtimeStatus = 'none';
        $overtimeType = null;
        if ($clockOut->isAfter($scheduledEnd)) {
            $otMinutes = (int) $scheduledEnd->diffInMinutes($clockOut);
            if ($otMinutes >= $minOt) {
                $detectedOtMinutes = $otMinutes;
                $overtimeStatus = 'pending';
                $overtimeType = 'regular';
            }
        }

        // Apply scenario-specific OT final state
        $overtimeHours = 0;
        $approvedOtHours = 0;
        $otApprovedBy = null;
        $otApprovedAt = null;
        $otNotes = null;

        if ($overtimeStatus === 'pending' && isset($overrides['resolve_ot'])) {
            $resolve = $overrides['resolve_ot'];
            if ($resolve === 'approve_full') {
                $overtimeStatus = 'approved';
                $approvedOtHours = round($detectedOtMinutes / 60, 2);
                $overtimeHours = $approvedOtHours;
                $otApprovedBy = $employee->user_id;
                $otApprovedAt = $clockOut->copy()->addHours(2);
                $otNotes = 'Approved full hours.';
            } elseif ($resolve === 'approve_partial') {
                $overtimeStatus = 'approved';
                $detectedHours = $detectedOtMinutes / 60;
                $approvedOtHours = round($detectedHours - 0.5, 2); // cut 30 min
                if ($approvedOtHours < 0) $approvedOtHours = 0;
                $overtimeHours = $approvedOtHours;
                $otApprovedBy = $employee->user_id;
                $otApprovedAt = $clockOut->copy()->addHours(2);
                $otNotes = 'Approved partial: actual productive OT was shorter than clocked time.';
            } elseif ($resolve === 'reject') {
                $overtimeStatus = 'rejected';
                $otApprovedBy = $employee->user_id;
                $otApprovedAt = $clockOut->copy()->addHours(2);
                $otNotes = 'OT was not pre-approved by manager.';
            }
        }

        HrTimeEntry::create([
            'tenant_id' => $employee->tenant_id,
            'clinic_id' => $employee->clinic_id,
            'employee_id' => $employee->id,
            'date' => $dateStr,
            'clock_in' => $clockIn,
            'clock_out' => $clockOut,
            'break_minutes' => $breakMinutes,
            'total_hours' => $totalHours,
            'overtime_hours' => $overtimeHours,
            'detected_overtime_minutes' => $detectedOtMinutes,
            'overtime_status' => $overtimeStatus,
            'overtime_type' => $overtimeType,
            'approved_overtime_hours' => $approvedOtHours,
            'overtime_approved_by' => $otApprovedBy,
            'overtime_approved_at' => $otApprovedAt,
            'overtime_notes' => $otNotes,
            'status' => 'clocked_out',
            'is_late' => $isLate,
            'late_minutes' => $lateMinutes,
            'is_undertime' => $isUndertime,
            'undertime_minutes' => $undertimeMinutes,
            'scheduled_start' => $dayConfig->start_time,
            'scheduled_end' => $dayConfig->end_time,
            'is_rest_day_work' => false,
            'is_holiday_work' => false,
        ]);
    }

    /**
     * Returns [clockIn, clockOut, overrides] for a scenario.
     * Overrides may include { resolve_ot: approve_full|approve_partial|reject }
     * to post-process detected OT into its final state.
     */
    private function scenarioTimes(string $scenario, Carbon $start, Carbon $end): array
    {
        return match ($scenario) {
            'on_time' => [
                $start->copy()->subMinutes(random_int(2, 10)),
                $end->copy()->addMinutes(random_int(0, 10)),
                [],
            ],
            'late' => [
                $start->copy()->addMinutes(random_int(20, 45)),
                $end->copy()->addMinutes(random_int(0, 8)),
                [],
            ],
            'undertime' => [
                $start->copy()->subMinutes(random_int(0, 5)),
                $end->copy()->subMinutes(random_int(30, 90)),
                [],
            ],
            'ot_pending' => [
                $start->copy()->subMinutes(random_int(0, 10)),
                $end->copy()->addMinutes(random_int(45, 180)),
                [],
            ],
            'ot_pending_small' => [
                $start->copy()->subMinutes(random_int(0, 5)),
                $end->copy()->addMinutes(random_int(5, 20)),
                [],
            ],
            'ot_approved' => [
                $start->copy()->subMinutes(random_int(0, 5)),
                $end->copy()->addMinutes(random_int(60, 120)),
                ['resolve_ot' => random_int(0, 1) ? 'approve_full' : 'approve_partial'],
            ],
            'ot_rejected' => [
                $start->copy()->subMinutes(random_int(0, 5)),
                $end->copy()->addMinutes(random_int(45, 90)),
                ['resolve_ot' => 'reject'],
            ],
            default => [
                $start->copy(),
                $end->copy(),
                [],
            ],
        };
    }
}
