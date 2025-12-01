<?php

namespace App\Console\Commands;

use App\Models\Package;
use Carbon\Carbon;
use Illuminate\Console\Command;
use Illuminate\Support\Facades\Log;

class PackageDeactiveCommand extends Command
{
    /**
     * The name and signature of the console command.
     *
     * @var string
     */
    protected $signature = 'app:package-deactive-command';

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
        $today = Carbon::today();
        $packages = Package::where(function ($query) use ($today) {
            $query->whereDate('end_date', '<', $today);  // Expired package
        })->get();

        if ($packages->isEmpty()) {
            Log::info("No package were deactivated today.");
            return;
        }

        foreach ($packages as $package) {
            $package->update(['status' => 'Inactive']);
            Log::info("Coupon Inactivated: {$package->name}");
        }
    }
}
