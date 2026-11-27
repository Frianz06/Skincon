<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;

class EnsureDermatologistApproved
{
    public function handle(Request $request, Closure $next): Response
    {
        $user = $request->user();

        if (!$user) {
            return response()->json([
                'success' => false,
                'message' => 'Unauthenticated.',
            ], 401);
        }

        // Super admins bypass all checks
        if ($user->bypassesRbac()) {
            return $next($request);
        }

        // If user is a dermatologist (or owner acting as dermatologist), check approval
        if ($user->isDermatologist() && !$user->canActAsDermatologist()) {
            return response()->json([
                'success' => false,
                'message' => 'Your dermatologist credentials have not been approved yet. Please submit your credentials for verification.',
            ], 403);
        }

        return $next($request);
    }
}
