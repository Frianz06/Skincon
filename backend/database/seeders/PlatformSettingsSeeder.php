<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\PlatformSetting;

class PlatformSettingsSeeder extends Seeder
{
    public function run(): void
    {
        $settings = [
            // Commission settings
            ['key' => 'commission_rate_products', 'value' => '5', 'type' => 'float', 'group' => 'commission', 'description' => 'Commission rate (%) on product orders'],
            ['key' => 'commission_rate_consultations', 'value' => '8', 'type' => 'float', 'group' => 'commission', 'description' => 'Commission rate (%) on consultations'],
            ['key' => 'commission_rate_services', 'value' => '5', 'type' => 'float', 'group' => 'commission', 'description' => 'Commission rate (%) on services/appointments'],
            ['key' => 'commission_enabled', 'value' => 'true', 'type' => 'boolean', 'group' => 'commission', 'description' => 'Enable/disable commission collection'],

            // Subscription pricing
            ['key' => 'subscription_price_basic', 'value' => '0', 'type' => 'float', 'group' => 'subscription', 'description' => 'Monthly price for Basic plan (PHP)'],
            ['key' => 'subscription_price_premium', 'value' => '2999', 'type' => 'float', 'group' => 'subscription', 'description' => 'Monthly price for Premium plan (PHP)'],
            ['key' => 'subscription_price_enterprise', 'value' => '9999', 'type' => 'float', 'group' => 'subscription', 'description' => 'Monthly price for Enterprise plan (PHP)'],

            // Discovery settings
            ['key' => 'premium_discovery_boost', 'value' => 'true', 'type' => 'boolean', 'group' => 'discovery', 'description' => 'Boost premium tenant items in discovery'],
            ['key' => 'premium_featured_limit', 'value' => '10', 'type' => 'integer', 'group' => 'discovery', 'description' => 'Max featured items for premium tenants'],
        ];

        foreach ($settings as $setting) {
            PlatformSetting::updateOrCreate(
                ['key' => $setting['key']],
                $setting
            );
        }

        $this->command->info('Platform settings seeded: ' . count($settings) . ' settings');
    }
}
