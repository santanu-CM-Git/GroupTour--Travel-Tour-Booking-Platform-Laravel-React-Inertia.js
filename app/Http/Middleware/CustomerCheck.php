<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;

class CustomerCheck
{
    /**
     * Handle an incoming request.
     *
     * @param  \Closure(\Illuminate\Http\Request): (\Symfony\Component\HttpFoundation\Response)  $next
     */
    public function handle(Request $request, Closure $next): Response
    {
        $user = auth()->user();  // Returns the model authenticated by Sanctum token

        if (! $user || ! $user instanceof \App\Models\Customer) {
            return response()->json(['error' => 'Unauthorized User'], 401);
        }
        return $next($request);
    }
}
