<?php

namespace Database\Seeders;

use App\Models\HrTimeEntry;
use Carbon\Carbon;
use Illuminate\Database\Seeder;

/**
 * Generates realistic attendance records for employees in tenant 6
 * for March 1 - April 30, 2026 to test payroll computation.
 *
 * Patterns per employee:
 *   - Guinevere Bailey (ID:1): Reliable employee, occasionally late, some OT
 *   - Derma One (ID:2): Average employee, more lates, a few absences
 */
class AttendanceTestSeeder extends Seeder
{
    use SkipsWhenDemoDataDisabled;

    public function run(): void
    {
        if ($this->demoDataDisabled()) {
            return;
        }

        $tenantId = 6;
        $periodStart = Carbon::parse('2026-03-01');
        $periodEnd = Carbon::parse('2026-04-30');

        // Employee configs: [id, hire_date, pattern]
        $employees = [
            [
                'id' => 1,
                'hire_date' => '2026-03-15', // Only generate from hire date
                'pattern' => 'reliable',
            ],
            [
                'id' => 2,
                'hire_date' => '2026-03-23',
                'pattern' => 'average',
            ],
        ];

        // Schedule: Mon-Fri 08:00-17:00, 1hr lunch break
        $scheduleStart = '08:00:00';
        $scheduleEnd = '17:00:00';
        $breakMinutes = 60;
        $scheduledHours = 8.0;

        // Holiday on Mar 21 (already in DB)
        $holidays = ['2026-03-21'];

        // Days to skip (absences) per employee pattern
        $absenceDays = [
            // Guinevere: absent 1 day
            1 => ['2026-04-10'],
            // Derma One: absent 3 days
            2 => ['2026-03-27', '2026-04-08', '2026-04-22'],
        ];

        // Delete existing entries for clean re-run
        HrTimeEntry::where('tenant_id', $tenantId)
            ->whereIn('employee_id', [1, 2])
            ->whereBetween('date', [$periodStart, $periodEnd])
            ->delete();

        $created = 0;

        foreach ($employees as $emp) {
            $empId = $emp['id'];
            $hireDate = Carbon::parse($emp['hire_date']);
            $startDate = $periodStart->max($hireDate);
            $cursor = $startDate->copy();

            while ($cursor->lte($periodEnd)) {
                $dateStr = $cursor->format('Y-m-d');
                $dayOfWeek = $cursor->dayOfWeek; // 0=Sun, 6=Sat

                // Skip weekends (rest days per schedule)
                if ($dayOfWeek === 0 || $dayOfWeek === 6) {
                    // 10% chance of rest day work for Derma One
                    if ($empId === 2 && $dayOfWeek === 6 && rand(1, 100) <= 10) {
                        $this->createEntry($tenantId, $empId, $dateStr, $scheduleStart, $scheduleEnd, $breakMinutes, $scheduledHours, true, false, null);
                        $created++;
                    }
                    $cursor->addDay();
                    continue;
                }

                // Skip absence days
                if (in_array($dateStr, $absenceDays[$empId] ?? [])) {
                    $cursor->addDay();
                    continue;
                }

                // Check holiday
                $isHoliday = in_array($dateStr, $holidays);
                if ($isHoliday) {
                    // 50% chance of working on holiday
                    if (rand(1, 100) <= 50) {
                        $this->createEntry($tenantId, $empId, $dateStr, $scheduleStart, $scheduleEnd, $breakMinutes, $scheduledHours, false, true, 'regular');
                        $created++;
                    }
                    // If not working on holiday, employee still gets holiday pay (not absent)
                    $cursor->addDay();
                    continue;
                }

                // Normal work day - generate realistic clock in/out
                $this->createWorkDayEntry($tenantId, $empId, $dateStr, $emp['pattern'], $scheduleStart, $scheduleEnd, $breakMinutes, $scheduledHours);
                $created++;

                $cursor->addDay();
            }
        }

        $this->command->info("Created {$created} attendance records for 2 employees (Mar 1 - Apr 30, 2026).");
    }

    private function createWorkDayEntry(int $tenantId, int $empId, string $date, string $pattern, string $schedStart, string $schedEnd, int $breakMin, float $schedHours): void
    {
        // Generate clock-in time based on pattern
        if ($pattern === 'reliable') {
            // Reliable: usually on time or early, rarely late
            $roll = rand(1, 100);
            if ($roll <= 60) {
                // On time or early (7:45-8:00)
                $clockInMinutes = rand(-15, 0);
            } elseif ($roll <= 85) {
                // Slightly late (1-10 min)
                $clockInMinutes = rand(1, 10);
            } elseif ($roll <= 95) {
                // Late (11-30 min)
                $clockInMinutes = rand(11, 30);
            } else {
                // Very late (31-60 min)
                $clockInMinutes = rand(31, 60);
            }
        } else {
            // Average: more often late
            $roll = rand(1, 100);
            if ($roll <= 40) {
                $clockInMinutes = rand(-10, 0);
            } elseif ($roll <= 65) {
                $clockInMinutes = rand(1, 15);
            } elseif ($roll <= 85) {
                $clockInMinutes = rand(16, 45);
            } else {
                $clockInMinutes = rand(46, 90);
            }
        }

        // Generate clock-out time
        if ($pattern === 'reliable') {
            $roll = rand(1, 100);
            if ($roll <= 30) {
                // OT: 30min to 2hrs extra
                $clockOutMinutes = rand(30, 120);
            } elseif ($roll <= 80) {
                // On time (0-10 min after)
                $clockOutMinutes = rand(0, 10);
            } else {
                // Slightly early (1-15 min before)
                $clockOutMinutes = rand(-15, -1);
            }
        } else {
            $roll = rand(1, 100);
            if ($roll <= 15) {
                $clockOutMinutes = rand(30, 90);
            } elseif ($roll <= 60) {
                $clockOutMinutes = rand(0, 10);
            } else {
                // Early leave (1-30 min)
                $clockOutMinutes = rand(-30, -1);
            }
        }

        $clockIn = Carbon::parse("{$date} {$schedStart}")->addMinutes($clockInMinutes);
        $clockOut = Carbon::parse("{$date} {$schedEnd}")->addMinutes($clockOutMinutes);

        // Calculate metrics
        $isLate = $clockInMinutes > 0;
        $lateMinutes = max(0, $clockInMinutes);

        $actualEndOfSchedule = Carbon::parse("{$date} {$schedEnd}");
        $isUndertime = $clockOut->lt($actualEndOfSchedule);
        $undertimeMinutes = $isUndertime ? (int) $clockOut->diffInMinutes($actualEndOfSchedule) : 0;

        $totalMinutes = (int) $clockIn->diffInMinutes($clockOut) - $breakMin;
        $totalHours = round(max(0, $totalMinutes / 60), 2);

        $overtimeHours = 0;
        if ($totalHours > $schedHours) {
            $overtimeHours = round($totalHours - $schedHours, 2);
        }

        HrTimeEntry::create([
            'tenant_id' => $tenantId,
            'employee_id' => $empId,
            'date' => $date,
            'clock_in' => $clockIn,
            'clock_out' => $clockOut,
            'scheduled_start' => $schedStart,
            'scheduled_end' => $schedEnd,
            'break_minutes' => $breakMin,
            'total_hours' => $totalHours,
            'overtime_hours' => $overtimeHours,
            'status' => 'clocked_out',
            'is_late' => $isLate,
            'late_minutes' => $lateMinutes,
            'is_undertime' => $isUndertime,
            'undertime_minutes' => $undertimeMinutes,
            'is_rest_day_work' => false,
            'is_holiday_work' => false,
            'holiday_type' => null,
        ]);
    }

    private function createEntry(int $tenantId, int $empId, string $date, string $schedStart, string $schedEnd, int $breakMin, float $schedHours, bool $isRestDay, bool $isHoliday, ?string $holidayType): void
    {
        // Clock in on time, clock out on time for special days
        $clockIn = Carbon::parse("{$date} {$schedStart}")->addMinutes(rand(-5, 5));
        $clockOut = Carbon::parse("{$date} {$schedEnd}")->addMinutes(rand(0, 30));

        $totalMinutes = (int) $clockIn->diffInMinutes($clockOut) - $breakMin;
        $totalHours = round(max(0, $totalMinutes / 60), 2);
        $overtimeHours = round(max(0, $totalHours - $schedHours), 2);

        HrTimeEntry::create([
            'tenant_id' => $tenantId,
            'employee_id' => $empId,
            'date' => $date,
            'clock_in' => $clockIn,
            'clock_out' => $clockOut,
            'scheduled_start' => $schedStart,
            'scheduled_end' => $schedEnd,
            'break_minutes' => $breakMin,
            'total_hours' => $totalHours,
            'overtime_hours' => $overtimeHours,
            'status' => 'clocked_out',
            'is_late' => false,
            'late_minutes' => 0,
            'is_undertime' => false,
            'undertime_minutes' => 0,
            'is_rest_day_work' => $isRestDay,
            'is_holiday_work' => $isHoliday,
            'holiday_type' => $holidayType,
        ]);
    }
}
