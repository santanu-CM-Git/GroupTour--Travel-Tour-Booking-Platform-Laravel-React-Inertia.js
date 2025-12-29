<?php

use Illuminate\Foundation\Inspiring;
use Illuminate\Support\Facades\Artisan;
use Illuminate\Support\Facades\Schedule;

Artisan::command('inspire', function () {
    $this->comment(Inspiring::quote());
})->purpose('Display an inspiring quote');

// Schedule::command('app:wishlist-notification')->daily()->withoutOverlapping()->onOneServer();
Schedule::command('app:coupon-deactive-command')->everyMinute()->withoutOverlapping()->onOneServer();
Schedule::command('app:package-deactive-command')->everyMinute()->withoutOverlapping()->onOneServer();
Schedule::command('app:booking-reminder-command')->everyMinute()->withoutOverlapping()->onOneServer();
Schedule::command('app:booking-auto-refund')->everyMinute()->withoutOverlapping()->onOneServer();
Schedule::command('app:razor-pay-fund-a-c-verified')->everyMinute()->withoutOverlapping()->onOneServer();
Schedule::command('app:razorpay-product-activation-check')->everyFiveMinutes()->withoutOverlapping()->onOneServer();
