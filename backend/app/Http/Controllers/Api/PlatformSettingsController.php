<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\PlatformSetting;
use App\Services\PlatformSettingsService;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class PlatformSettingsController extends Controller
{
    public function __construct(
        private readonly PlatformSettingsService $settingsService
    ) {}

    /**
     * GET /api/platform/settings
     * Get all platform settings grouped by category.
     */
    public function index(Request $request): JsonResponse
    {
        $user = $request->user();

        if (!$user->bypassesRbac() && !$user->can('view_platform_settings')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $group = $request->query('group');
        $settings = $group
            ? $this->settingsService->getAll($group)
            : $this->settingsService->getAllGrouped();

        return response()->json([
            'success' => true,
            'data' => $settings,
        ]);
    }

    /**
     * PUT /api/platform/settings
     * Update one or more settings.
     */
    public function update(Request $request): JsonResponse
    {
        $user = $request->user();

        if (!$user->bypassesRbac() && !$user->can('manage_platform_settings')) {
            return response()->json(['success' => false, 'message' => 'Unauthorized.'], 403);
        }

        $request->validate([
            'settings' => 'required|array',
            'settings.*' => 'required',
        ]);

        $this->settingsService->setBulk($request->settings);

        return response()->json([
            'success' => true,
            'message' => 'Settings updated successfully.',
            'data' => $this->settingsService->getAllGrouped(),
        ]);
    }
}
