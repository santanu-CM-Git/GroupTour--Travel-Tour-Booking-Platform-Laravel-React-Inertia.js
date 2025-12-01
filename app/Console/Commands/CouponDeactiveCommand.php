<?php

namespace App\Console\Commands;

use App\Models\Coupon;
use Carbon\Carbon;
use Illuminate\Console\Command;
use Illuminate\Support\Facades\Log;

class CouponDeactiveCommand extends Command
{
    /**
     * The name and signature of the console command.
     *
     * @var string
     */
    protected $signature = 'app:coupon-deactive-command';

    /**
     * The console command description.
     *
     * @var string
     */
    protected $description = 'Command description';

    /**
     * Execute the console command.
     */
    public function handle()
    {
        $today = Carbon::today();

        // Get coupons that need to be deactivated
        $coupons = Coupon::where(function ($query) use ($today) {
            $query->whereDate('edate', '<', $today)  // Expired coupons
                  ->orWhereColumn('applied', '>=', 'available_for'); // Fully used coupons
        })->get();

        if ($coupons->isEmpty()) {
            Log::info("No coupons were deactivated today.");
            return;
        }

        foreach ($coupons as $coupon) {
            $coupon->update(['status' => 'Inactive']);
            Log::info("Coupon Inactivated: {$coupon->coupon_code}");
        }
    }
}
