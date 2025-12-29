<?php

namespace App\Providers;

use Illuminate\Support\ServiceProvider;

class AppServiceProvider extends ServiceProvider
{
    /**
     * Register any application services.
     */
    public function register(): void
    {
        //
    }

    /**
     * Bootstrap any application services.
     */
    public function boot(): void
    {
        // Set default timezone to Indian Standard Time
        // This is already set in config/app.php, but we ensure it's applied
        date_default_timezone_set(config('app.timezone'));
    }
}
