<?php

namespace App\Console\Commands;

use App\Models\HrEmployee;
use App\Models\User;
use App\Services\HrEmployeeService;
use Illuminate\Console\Command;

class BackfillHrEmployees extends Command
{
    protected $signature = 'hr:backfill-employees {--dry-run : Show what would be created without actually creating}';

    protected $description = 'Create HR employee records for existing tenant users who are missing them';

    public function handle(): int
    {
        $dryRun = $this->option('dry-run');

        if ($dryRun) {
            $this->info('DRY RUN — no records will be created.');
        }

        // Find users with tenant_id, not patient/super_admin, without an HR record
        $existingHrUserIds = HrEmployee::withTrashed()->pluck('user_id');

        $users = User::whereNotNull('tenant_id')
            ->whereNotIn('user_type', ['patient', 'platform_admin', 'super_admin'])
            ->whereNotIn('id', $existingHrUserIds)
            ->get();

        if ($users->isEmpty()) {
            $this->info('No users need HR records. All up to date!');
            return self::SUCCESS;
        }

        $this->info("Found {$users->count()} user(s) without HR records.");

        $created = 0;
        $failed = 0;

        foreach ($users as $user) {
            $line = "  [{$user->id}] {$user->name} ({$user->email}) — tenant #{$user->tenant_id}";

            if ($dryRun) {
                $this->line($line . ' → WOULD CREATE');
                $created++;
                continue;
            }

            $employee = HrEmployeeService::createForUser($user, [
                'date_hired' => $user->created_at->toDateString(),
            ]);

            if ($employee) {
                $this->line($line . " → Created {$employee->employee_number}");
                $created++;
            } else {
                $this->warn($line . ' → FAILED (check logs)');
                $failed++;
            }
        }

        $this->newLine();
        $this->info($dryRun ? "Would create {$created} HR record(s)." : "Created {$created} HR record(s).");

        if ($failed > 0) {
            $this->warn("Failed: {$failed}. Check storage/logs for details.");
        }

        return self::SUCCESS;
    }
}
