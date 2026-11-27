<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;

class PermissionOrSuperAdmin
{
    /**
     * Handle an incoming request.
     * Users with access_level = 0 bypass all permission checks.
     *
     * @param  \Closure(\Illuminate\Http\Request): (\Symfony\Component\HttpFoundation\Response)  $next
     * @param  string  $permission  The required permission
     */
    public function handle(Request $request, Closure $next, string $permission): Response
    {
        $user = $request->user();

        if (!$user) {
            abort(401, 'Unauthenticated.');
        }

        // Super admin with access_level = 0 bypasses all permission checks
        if ($user->access_level === 0) {
            return $next($request);
        }

        // Check if user has the required permission
        if ($user->can($permission)) {
            return $next($request);
        }

        abort(403, 'You do not have permission to access this resource.');
    }
}
