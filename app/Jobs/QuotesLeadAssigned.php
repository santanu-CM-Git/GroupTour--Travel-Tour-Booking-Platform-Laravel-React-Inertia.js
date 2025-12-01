<?php

namespace App\Jobs;

use App\Models\AgentNotification;
use App\Models\Package;
use App\Models\QuotesLead;
use App\Models\RequestQuote;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Queue\Queueable;
use Illuminate\Support\Facades\Log;

class QuotesLeadAssigned implements ShouldQueue
{
    use Queueable;

    public $quotes_request_id;
    /**
     * Create a new job instance.
     */
    public function __construct($quotes_request_id)
    {
        $this->quotes_request_id = $quotes_request_id;
    }

    /**
     * Execute the job.
     */
    public function handle(): void
    {
        $data = RequestQuote::where(['id'=>$this->quotes_request_id])->with('location_data','customer')->first();
        $location = $data->location;
        $country = $data->customer->country;

        // Get unique agent_ids for packages matching the location and country
        $agent_ids = Package::where(['location'=>$location])
            ->whereHas('agent', function($q) use ($country) {
                $q->where(['country'=>$country]);
            })
            ->distinct()
            ->pluck('agent_id')
            ->toArray();

        RequestQuote::where(['id'=>$this->quotes_request_id])->update(['agent_ids'=>$agent_ids]);

        

        // foreach ($agent_packages as $loop) {
        //     QuotesLead::create([
        //         'agent_id'      => $loop->agent_id,
        //         'customer_id'   => $data->customer_id,
        //         'package_id'    => $loop->id,
        //         'request_quotes_id' => $data->id,
        //         'suggested'     => 'no'
        //     ]);
        //     $noti = new AgentNotification();
        //     $noti->agent_id     = $loop->agent_id;
        //     $noti->title        = 'Request Quotes';
        //     $noti->description  = "A new Quotes Request for {$location}";
        //     $noti->save();

        // }

        Log::info("QuotesLeadAssigned job processed for RequestQuote ID: {$this->quotes_request_id}");

    }
}
