<?php

namespace App\Jobs;

use App\Models\AgentNotification;
use App\Models\Booking;
use App\Models\UserNotification;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Queue\Queueable;

use App\Firebase_notification_trait;
use Illuminate\Support\Facades\Log;

class BookingAction implements ShouldQueue
{
    use Queueable;
    use Firebase_notification_trait;

    public $booking_id;
    public $action;
    /**
     * Create a new job instance.
     */
    public function __construct($booking_id,$action)
    {
        //
        $this->booking_id = $booking_id;
        $this->action = $action;
    }

    /**
     * Execute the job.
     */
    public function handle(): void
    {
        //
        $booking = Booking::where('id',$this->booking_id)->first();
        $user_id = $booking->user_id;
        $status = $booking->status;

        $booking = Booking::where('id',$this->booking_id)->with('customer','agent','package')->first();
        $booking_id  = $booking->id;
        $customer_id  = $booking->customer_id;
        $agent_id  = $booking->agent_id;
        $sub_agent_id  = $booking->sub_agent_id;
        $start_date = $booking->start_date;
        $customer_name  = $booking->customer->first_name;
        $customer_fcm  = $booking->customer->fcm;
        $agent_name  = $booking->agent->name;
        $agent_fcm  = $booking->agent->fcm;
        $package_name  = $booking->package->name;
        $package_location  = $booking->package->location;

        Log::info('Booking Reject Refund: '.$booking_id.' customer_fcm: '.$customer_fcm. ' agent_fcm: '. $agent_fcm);

        if ($this->action=='rejected') {
            $agent_n_title = __('notification.reject.agent.title');
            $agent_n_body = __('notification.reject.agent.body',[
                'customer_name' => $customer_name,
                'package_name' => $package_name,
                'package_location' => $package_location
            ]);

            $customer_n_title = __('notification.reject.customer.title');
            $customer_n_body = __('notification.reject.customer.body',[
                'agent_name' => $agent_name,
                'package_name' => $package_name,
                'package_location' => $package_location
            ]);
        } else {
            $agent_n_title = __('notification.accept.agent.title');
            $agent_n_body = __('notification.accept.agent.body',[
                'customer_name' => $customer_name,
                'package_name' => $package_name,
                'package_location' => $package_location
            ]);

            $customer_n_title = __('notification.accept.customer.title');
            $customer_n_body = __('notification.accept.customer.body',[
                'agent_name' => $agent_name,
                'package_name' => $package_name,
                'package_location' => $package_location
            ]);
        }

        $usernotification = new UserNotification();
        $usernotification->customer_id = $customer_id;
        $usernotification->title = $customer_n_title;
        $usernotification->description = $customer_n_body;
        // "Successfully Booking on {$start_date} with {$agent_name} for {$package_name} at {$package_location}";
        $usernotification->save();

        $agentnotification = new AgentNotification();
        $agentnotification->agent_id = $agent_id;
        $agentnotification->title = $agent_n_title;
        $agentnotification->description = $agent_n_body;
        // "Congratulation A New Booking Comming to Your Account on {$start_date} with {$customer_name} for {$package_name} at {$package_location}";
        $agentnotification->save();




        // send firebase push notification by trait method.
        $this->notification($agent_n_title,$agent_n_body,$agent_fcm);
        $this->notification($customer_n_title,$customer_n_body,$customer_fcm);

    }
}
