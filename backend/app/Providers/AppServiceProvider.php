<?php

namespace App\Providers;

use App\Models\Appointment;
use App\Models\Consultation;
use App\Models\Order;
use App\Models\Tenant;
use App\Observers\CrmAppointmentObserver;
use App\Observers\CrmConsultationObserver;
use App\Observers\CrmOrderObserver;
use App\Observers\ScmOrderObserver;
use App\Observers\TenantObserver;
use Illuminate\Auth\Notifications\ResetPassword;
use Illuminate\Support\Facades\Gate;
use Illuminate\Support\ServiceProvider;

class AppServiceProvider extends ServiceProvider
{
    /**
     * Register any application services.
     */
    public function register(): void
    {
        //
    }

    /**
     * Bootstrap any application services.
     */
    public function boot(): void
    {
        // Register TenantObserver for auto-creating Owner roles
        Tenant::observe(TenantObserver::class);

        // CRM observers — auto-sync customers from orders, consultations, appointments
        Order::observe(CrmOrderObserver::class);
        Consultation::observe(CrmConsultationObserver::class);
        Appointment::observe(CrmAppointmentObserver::class);

        // SCM observer — track stock movements from orders
        Order::observe(ScmOrderObserver::class);

        // Customize password reset URL to point to the Vue frontend
        ResetPassword::createUrlUsing(function ($user, string $token) {
            $frontendUrl = env('FRONTEND_URL', config('app.frontend_url', 'http://localhost:5173'));
            return $frontendUrl . '/reset-password?token=' . $token . '&email=' . urlencode($user->email);
        });

        // Super admin bypass: users with access_level = 0 bypass all permission/gate checks
        // This ensures Spatie's permission middleware also respects the bypassesRbac pattern
        Gate::before(function ($user, $ability) {
            if ($user->bypassesRbac()) {
                return true;
            }
        });
    }
}
