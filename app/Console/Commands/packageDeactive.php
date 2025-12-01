<?php

namespace App\Console\Commands;

use Illuminate\Console\Command;
use App\Models\Package;
use Illuminate\Support\Facades\Log;

class packageDeactive extends Command
{
    /**
     * The name and signature of the console command.
     *
     * @var string
     */
    protected $signature = 'app:package-deactive';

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
        $today = now();
        $packages = Package::where(['status' => 'Active'])
        ->where(function ($query) use ($today) {
            $query->where(function ($q) use ($today) {
                // date_type = 0 and start_date <= today
                $q->where('date_type', 0)
                  ->whereDate('start_date', '<=', $today);
            })
            ->orWhere(function ($q) use ($today) {
                // date_type = 1 and end_date <= today
                $q->where('date_type', 1)
                  ->whereDate('end_date', '<=', $today);
            })
            ->orWhere(function ($q) use ($today) {
                // date_type = 1 and DATEDIFF(today, end_date) >= JSON_LENGTH(itinerary)
                $q->where('date_type', 1)
                  ->whereRaw('DATEDIFF(end_date, ?) <= JSON_LENGTH(itinerary)', [$today]);
            });
            })->get();

            if ($packages->count() > 0) {
                foreach ($packages as $package) {
                    $package->status = 'Inactive';
                    $package->save();
                }

                $this->info($packages->count() . ' packages have been deactivated.');
            } else {
                $this->info('No packages need to be deactivated.');
            }
            
    }
}
