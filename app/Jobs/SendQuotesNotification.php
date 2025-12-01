<?php

namespace App\Jobs;

use App\Models\AgentNotification;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Queue\Queueable;

class SendQuotesNotification implements ShouldQueue
{
    use Queueable;
    public $user_id;
    /**
     * Create a new job instance.
     */
    public function __construct($user_id)
    {
        //
        $this->user_id = $user_id;
    }

    /**
     * Execute the job.
     */
    public function handle(): void
    {
        //
        $noti = new AgentNotification();
        $noti->user_id = $this->user_id;
        $noti->title = 'Agent Send a Tour Suggeation For You';
        $noti->description = "Visit Your Quotes Suggation Page.";
        $noti->save();
    }
}
