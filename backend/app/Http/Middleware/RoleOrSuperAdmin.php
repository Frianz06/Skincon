<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;

class RoleOrSuperAdmin
{
    /**
     * Handle an incoming request.
     * Users with access_level = 0 bypass all role checks.
     *
     * @param  \Closure(\Illuminate\Http\Request): (\Symfony\Component\HttpFoundation\Response)  $next
     * @param  string  $roles  Pipe-separated list of roles
     */
    public function handle(Request $request, Closure $next, string $roles): Response
    {
        $user = $request->user();

        if (!$user) {
            abort(401, 'Unauthenticated.');
        }

        // Super admin with access_level = 0 bypasses all role checks
        if ($user->access_level === 0) {
            return $next($request);
        }

        // Parse the roles (can be pipe-separated like "role1|role2")
        $rolesArray = explode('|', $roles);

        // Check if user has any of the required roles
        foreach ($rolesArray as $role) {
            if ($user->hasRole(trim($role))) {
                return $next($request);
            }
        }

        abort(403, 'You do not have permission to access this resource.');
    }
}
