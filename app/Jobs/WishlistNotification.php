<?php

namespace App\Jobs;

use App\Models\Agent;
use App\Models\AgentNotification;
use App\Models\Wishlist;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Queue\Queueable;
use Illuminate\Support\Facades\Log;

class WishlistNotification implements ShouldQueue
{
    use Queueable;
    public $package_id;
    public $package;
    public $location;
    public $agent_id;
    public $agent_name;
    public $user_id;
    public $user_name;
    /**
     * Create a new job instance.
     */
    public function __construct($package_id,$package,$location,$agent_id,$agent_name,$user_id,$user_name)
    {
        //
        $this->package_id   = $package_id;
        $this->package      = $package;
        $this->location     = $location;
        $this->agent_id     = $agent_id;
        $this->agent_name   = $agent_name;
        $this->user_id      = $user_id;
        $this->user_name    = $user_name;
    }

    /**
     * Execute the job.
     */
    public function handle(): void
    {
        //
        $data = new AgentNotification();
        $data->agent_id = $this->agent_id;
        $data->title    = "Add To Favorites";
        $data->description = "{$this->user_name} wishlist your {$this->package} package";
        $data->save();
    }
}
