<?php

namespace App\Http\Middleware;

use App\Models\Tenant;
use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;

/**
 * Middleware to resolve and bind the current tenant context.
 *
 * Resolution Priority:
 * 1. Authenticated user's tenant_id (primary source)
 * 2. X-Tenant-ID header (for system/internal APIs)
 *
 * Super Admin Bypass:
 * - Users with access_level = 0 bypass tenant restrictions
 * - They can optionally specify X-Tenant-ID to view a specific tenant's data
 * - Without X-Tenant-ID, super admins see all data (no global scope applied)
 */
class ResolveTenant
{
    /**
     * Handle an incoming request.
     *
     * @param  \Closure(\Illuminate\Http\Request): (\Symfony\Component\HttpFoundation\Response)  $next
     */
    public function handle(Request $request, Closure $next): Response
    {
        $tenant = null;
        $user = $request->user();

        // Check if user is super admin (bypasses tenant restrictions)
        if ($user && $user->access_level === 0) {
            // Super admin can optionally specify a tenant via header
            if ($request->hasHeader('X-Tenant-ID')) {
                $tenantId = $request->header('X-Tenant-ID');
                $tenant = Tenant::find($tenantId);

                if (!$tenant) {
                    return response()->json([
                        'success' => false,
                        'message' => 'Invalid tenant ID specified.',
                    ], 400);
                }
            }
            // If no tenant specified, super admin sees all data (tenant = null)
            // The BelongsToTenant global scope won't filter when tenant is null
        } else {
            // Regular users: resolve tenant from authenticated user
            if ($user && $user->tenant_id) {
                $tenant = Tenant::find($user->tenant_id);

                if (!$tenant || !$tenant->is_active) {
                    return response()->json([
                        'success' => false,
                        'message' => 'Your tenant account is inactive or not found.',
                    ], 403);
                }
            }

            // Fallback: check X-Tenant-ID header for authenticated users
            // This allows selecting between multiple tenants if user has access
            if (!$tenant && $user && $request->hasHeader('X-Tenant-ID')) {
                $tenantId = $request->header('X-Tenant-ID');

                // Validate that user has access to this tenant
                // For now, only allow if it matches user's tenant_id
                if ($user->tenant_id == $tenantId) {
                    $tenant = Tenant::find($tenantId);
                }
            }
        }

        // Bind the resolved tenant to the container
        app()->instance('current_tenant', $tenant);

        return $next($request);
    }
}
