<?php

return [

    /*
    |--------------------------------------------------------------------------
    | Demo / Mock Data
    |--------------------------------------------------------------------------
    |
    | When enabled, `php artisan db:seed` also populates mock data: sample
    | tenants, clinics, staff, patients, products, consultations, orders and
    | the procurement/clinical demo records used for presentations.
    |
    | Reference data the application cannot run without — roles, permissions,
    | the platform administrator, platform settings, DSS skin conditions and
    | the Philippine statutory deduction tables — is ALWAYS seeded regardless
    | of this setting.
    |
    | Keep this false in production so no fabricated records reach live data.
    |
    */

    'demo_data' => env('SEED_DEMO_DATA', false),

];
