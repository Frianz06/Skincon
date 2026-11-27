<?php

namespace App\Services;

use App\Models\PlatformSetting;

class PlatformSettingsService
{
    /**
     * Get all settings, optionally filtered by group.
     */
    public function getAll(?string $group = null): array
    {
        $query = PlatformSetting::query();

        if ($group) {
            $query->where('group', $group);
        }

        return $query->get()->mapWithKeys(function ($setting) {
            return [$setting->key => $setting->castValue()];
        })->toArray();
    }

    /**
     * Get a single setting value.
     */
    public function get(string $key, mixed $default = null): mixed
    {
        return PlatformSetting::get($key, $default);
    }

    /**
     * Set a single setting value.
     */
    public function set(string $key, mixed $value): void
    {
        PlatformSetting::set($key, $value);
    }

    /**
     * Set multiple settings at once.
     */
    public function setBulk(array $settings): void
    {
        foreach ($settings as $key => $value) {
            PlatformSetting::set($key, $value);
        }
    }

    /**
     * Get all settings grouped by their group field.
     */
    public function getAllGrouped(): array
    {
        return PlatformSetting::all()
            ->groupBy('group')
            ->map(function ($group) {
                return $group->mapWithKeys(function ($setting) {
                    return [$setting->key => [
                        'value' => $setting->castValue(),
                        'type' => $setting->type,
                        'description' => $setting->description,
                    ]];
                });
            })
            ->toArray();
    }
}
