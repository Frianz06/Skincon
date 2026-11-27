<?php

use App\Models\Clinic;
use App\Models\Tenant;
use App\Models\User;
use Illuminate\Database\Migrations\Migration;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Str;

return new class extends Migration
{
    /**
     * Run the migrations.
     *
     * This migration creates tenants from existing clinic data and backfills
     * tenant_id on all related tables. It converts the old clinic=tenant model
     * to the new true multi-tenancy model.
     *
     * Strategy:
     * 1. For each clinic with an owner, create a tenant
     * 2. Set the clinic's tenant_id
     * 3. Set the owner's tenant_id
     * 4. Set all invited staff's tenant_id
     * 5. Backfill tenant_id on all entity tables
     */
    public function up(): void
    {
        DB::transaction(function () {
            // Get all clinics with owners
            $clinics = DB::table('clinics')
                ->whereNotNull('owner_id')
                ->whereNull('deleted_at')
                ->get();

            Log::info("Starting tenant migration for {$clinics->count()} clinics");

            foreach ($clinics as $clinic) {
                // Create tenant from clinic data
                $tenantId = DB::table('tenants')->insertGetId([
                    'name' => $clinic->name,
                    'slug' => $this->generateUniqueSlug($clinic->slug ?? $clinic->name),
                    'billing_email' => $clinic->email,
                    'subscription_plan' => $clinic->subscription_plan ?? 'free',
                    'subscription_expires_at' => $clinic->subscription_expires_at,
                    'settings' => $clinic->settings,
                    'is_active' => $clinic->is_active ?? true,
                    'created_at' => now(),
                    'updated_at' => now(),
                ]);

                Log::info("Created tenant #{$tenantId} for clinic #{$clinic->id}: {$clinic->name}");

                // Update clinic with tenant_id
                DB::table('clinics')
                    ->where('id', $clinic->id)
                    ->update(['tenant_id' => $tenantId]);

                // Update owner with tenant_id
                DB::table('users')
                    ->where('id', $clinic->owner_id)
                    ->update(['tenant_id' => $tenantId]);

                // Update all staff invited by this clinic
                $staffUpdated = DB::table('users')
                    ->where('invited_by_clinic_id', $clinic->id)
                    ->update(['tenant_id' => $tenantId]);

                Log::info("Updated {$staffUpdated} staff members for clinic #{$clinic->id}");

                // Backfill tenant_id on products
                DB::table('products')
                    ->where('clinic_id', $clinic->id)
                    ->update(['tenant_id' => $tenantId]);

                // Backfill tenant_id on services
                DB::table('services')
                    ->where('clinic_id', $clinic->id)
                    ->update(['tenant_id' => $tenantId]);

                // Backfill tenant_id on orders
                DB::table('orders')
                    ->where('clinic_id', $clinic->id)
                    ->update(['tenant_id' => $tenantId]);

                // Backfill tenant_id on consultations
                DB::table('consultations')
                    ->where('clinic_id', $clinic->id)
                    ->update(['tenant_id' => $tenantId]);

                // Backfill tenant_id on appointments
                DB::table('appointments')
                    ->where('clinic_id', $clinic->id)
                    ->update(['tenant_id' => $tenantId]);

                // Backfill tenant_id on carts
                DB::table('carts')
                    ->where('clinic_id', $clinic->id)
                    ->update(['tenant_id' => $tenantId]);
            }

            Log::info("Tenant migration completed successfully");
        });
    }

    /**
     * Generate a unique slug for the tenant.
     */
    private function generateUniqueSlug(string $name): string
    {
        $slug = Str::slug($name);
        $originalSlug = $slug;
        $counter = 1;

        while (DB::table('tenants')->where('slug', $slug)->exists()) {
            $slug = $originalSlug . '-' . $counter;
            $counter++;
        }

        return $slug;
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        // Clear tenant_id from all tables
        DB::table('carts')->update(['tenant_id' => null]);
        DB::table('appointments')->update(['tenant_id' => null]);
        DB::table('consultations')->update(['tenant_id' => null]);
        DB::table('orders')->update(['tenant_id' => null]);
        DB::table('services')->update(['tenant_id' => null]);
        DB::table('products')->update(['tenant_id' => null]);
        DB::table('users')->update(['tenant_id' => null]);
        DB::table('clinics')->update(['tenant_id' => null]);

        // Delete all tenants
        DB::table('tenants')->delete();
    }
};
