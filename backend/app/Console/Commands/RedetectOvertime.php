<?php

namespace App\Console\Commands;

use App\Models\HrPayrollConfig;
use App\Models\HrTimeEntry;
use Illuminate\Console\Command;

/**
 * Re-run OT detection on existing `hr_time_entries` rows.
 *
 * Needed because raw-SQL edits (e.g. manual UPDATEs of `clock_out` or
 * `total_hours` in the DB) bypass Eloquent and the controller's adjust
 * flow — so `overtime_status` stays at whatever it was and the UI never
 * shows the pending chip / Review OT button.
 *
 * By default, only rows with `overtime_status = 'none'` are touched so
 * HR-approved/rejected decisions are preserved. Pass `--force` to also
 * reset rows that are already pending/approved/rejected (HR will need
 * to re-review).
 */
class RedetectOvertime extends Command
{
    protected $signature = 'hr:redetect-overtime
        {--date= : Only process entries on this Y-m-d date}
        {--employee= : Only process this employee_id}
        {--tenant= : Only process this tenant_id}
        {--force : Also reset rows that are already pending/approved/rejected}
        {--dry-run : Show changes without writing}';

    protected $description = 'Re-run OT detection on hr_time_entries rows (fixes rows whose clock times were edited outside the Adjust flow).';

    public function handle(): int
    {
        $query = HrTimeEntry::withoutGlobalScopes()
            ->where('is_overtime_legacy', false)
            ->whereNotNull('clock_out')
            ->whereNotNull('scheduled_end');

        if ($date = $this->option('date')) {
            $query->whereDate('date', $date);
        }
        if ($employeeId = $this->option('employee')) {
            $query->where('employee_id', $employeeId);
        }
        if ($tenantId = $this->option('tenant')) {
            $query->where('tenant_id', $tenantId);
        }
        if (!$this->option('force')) {
            $query->where('overtime_status', 'none');
        }

        $entries = $query->get();
        $this->info("Found {$entries->count()} candidate entries.");

        if ($entries->isEmpty()) {
            return self::SUCCESS;
        }

        $configs = [];
        $changed = 0;
        $skipped = 0;

        foreach ($entries as $entry) {
            $tid = (int) $entry->tenant_id;
            $configs[$tid] ??= HrPayrollConfig::getForTenant($tid);
            $minOt = (int) $configs[$tid]->minimum_ot_minutes;

            $new = $entry->computeOvertimeFields($minOt);

            $diff = [];
            foreach ($new as $col => $val) {
                $cur = $entry->getAttribute($col);
                if ((string) $cur !== (string) $val) {
                    $diff[$col] = ['from' => $cur, 'to' => $val];
                }
            }

            if (!$diff) {
                $skipped++;
                continue;
            }

            $this->line("  #{$entry->id} {$entry->date}  employee={$entry->employee_id}");
            foreach ($diff as $col => $delta) {
                $this->line("    {$col}: " . json_encode($delta['from']) . ' → ' . json_encode($delta['to']));
            }

            if (!$this->option('dry-run')) {
                $entry->update($new);
            }
            $changed++;
        }

        $verb = $this->option('dry-run') ? 'would update' : 'updated';
        $this->info("Done. {$verb} {$changed}, skipped {$skipped} (no change needed).");

        return self::SUCCESS;
    }
}
