<?php

namespace App\Console\Commands;

use App\Models\User;
use Illuminate\Console\Command;
use Spatie\Permission\Models\Role;

class ManageUserRoles extends Command
{
    /**
     * The name and signature of the console command.
     *
     * @var string
     */
    protected $signature = 'user:roles
                            {email : The email of the user}
                            {--add=* : Roles to add}
                            {--remove=* : Roles to remove}
                            {--sync=* : Sync roles (replace all existing)}
                            {--list : List current roles}';

    /**
     * The console command description.
     *
     * @var string
     */
    protected $description = 'Manage user roles - add, remove, or sync roles for a user';

    /**
     * Execute the console command.
     */
    public function handle()
    {
        $email = $this->argument('email');
        $user = User::where('email', $email)->first();

        if (!$user) {
            $this->error("User not found with email: $email");
            return 1;
        }

        $this->info("User: {$user->name} ({$user->email})");
        $this->info("Current roles: " . $user->getRoleNames()->implode(', ') ?: 'None');

        // List roles only
        if ($this->option('list')) {
            $this->newLine();
            $this->table(
                ['Role', 'Guard'],
                $user->roles->map(fn($r) => [$r->name, $r->guard_name])->toArray()
            );

            $this->newLine();
            $this->info('Available roles:');
            $this->table(
                ['Role', 'Guard'],
                Role::all()->map(fn($r) => [$r->name, $r->guard_name])->toArray()
            );
            return 0;
        }

        // Sync roles (replace all)
        $syncRoles = $this->option('sync');
        if (!empty($syncRoles)) {
            // Validate roles exist
            foreach ($syncRoles as $role) {
                if (!Role::where('name', $role)->exists()) {
                    $this->error("Role not found: $role");
                    return 1;
                }
            }

            $user->syncRoles($syncRoles);
            $this->info("✅ Roles synchronized: " . implode(', ', $syncRoles));
            return 0;
        }

        // Add roles
        $addRoles = $this->option('add');
        if (!empty($addRoles)) {
            foreach ($addRoles as $role) {
                if (!Role::where('name', $role)->exists()) {
                    $this->error("Role not found: $role");
                    continue;
                }
                if ($user->hasRole($role)) {
                    $this->warn("User already has role: $role");
                    continue;
                }
                $user->assignRole($role);
                $this->info("✅ Added role: $role");
            }
        }

        // Remove roles
        $removeRoles = $this->option('remove');
        if (!empty($removeRoles)) {
            foreach ($removeRoles as $role) {
                if (!$user->hasRole($role)) {
                    $this->warn("User doesn't have role: $role");
                    continue;
                }
                $user->removeRole($role);
                $this->info("✅ Removed role: $role");
            }
        }

        $this->newLine();
        $this->info("Updated roles: " . $user->fresh()->getRoleNames()->implode(', ') ?: 'None');

        // Clear permission cache
        app()[\Spatie\Permission\PermissionRegistrar::class]->forgetCachedPermissions();

        return 0;
    }
}
