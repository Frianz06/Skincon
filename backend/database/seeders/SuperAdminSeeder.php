<?php

namespace Database\Seeders;

use App\Models\User;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;

class SuperAdminSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        // Check if platform admin already exists
        $existingAdmin = User::where('email', 'admin@dermaapp.com')->first();

        if ($existingAdmin) {
            $this->command->info('Platform admin already exists. Skipping...');
            return;
        }

        // Create platform admin user (no tenant_id - platform admin is platform-level)
        $admin = User::create([
            'tenant_id' => null, // Platform admin has no tenant
            'name' => 'Platform Admin',
            'email' => 'admin@dermaapp.com',
            'password' => Hash::make('Admin@123'),
            'user_type' => 'platform_admin',
            'phone_number' => '09123456789',
            'email_verified_at' => now(),
            'is_approved' => true,
            'approval_status' => 'approved',
            'access_level' => 0, // Platform admin access level
            'status' => 'active',
        ]);

        // Assign platform_admin role
        $admin->assignRole('platform_admin');

        $this->command->info('Platform admin created successfully!');
        $this->command->info('Email: admin@dermaapp.com');
        $this->command->info('Password: Admin@123');
    }
}
