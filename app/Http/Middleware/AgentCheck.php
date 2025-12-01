<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;

class AgentCheck
{
    /**
     * Handle an incoming request.
     *
     * @param  \Closure(\Illuminate\Http\Request): (\Symfony\Component\HttpFoundation\Response)  $next
     */
    public function handle($request, Closure $next)
    {
        $user = auth()->user();  // Returns the model authenticated by Sanctum token

        if (! $user || ! $user instanceof \App\Models\Agent) {
            return response()->json(['error' => 'Unauthorized Agent'], 401);
        }


        return $next($request);
    }

}
