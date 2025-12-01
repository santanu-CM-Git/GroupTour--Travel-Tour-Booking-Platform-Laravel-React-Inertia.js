<?php

namespace App\Console\Commands;

use App\Jobs\WishlistNotification as JobsWishlistNotification;
use App\Models\Wishlist;
use Illuminate\Console\Command;
use Illuminate\Support\Facades\Log;

class WishlistNotification extends Command
{
    /**
     * The name and signature of the console command.
     *
     * @var string
     */
    protected $signature = 'app:wishlist-notification';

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
        //
        $today = now()->toDateString(); // Current date
        $data = Wishlist::whereDate('created_at', $today)
            ->with('customer','package', 'package.agent')
            ->get();

        foreach ($data as $val) {
            if ($val->package && $val->package->agent) {
                $package_id = $val->package->id;
                $package = $val->package->name;
                $location = $val->package->location;
                $agent_id = $val->package->agent->id;
                $agent_name = $val->package->agent->name;
                $user_id = $val->customer->id;
                $user_name = $val->customer->name;

                Log::info("Package: $package");
                Log::info("Location: $location");
                Log::info("Agent ID: $agent_id");
                Log::info("Agent Name: $agent_name");
                dispatch(new JobsWishlistNotification($package_id,$package,$location,$agent_id,$agent_name,$user_id,$user_name));
            } else {
                Log::warning("Missing related data for wishlist ID: {$val->id}");
            }
        }

    }
}
