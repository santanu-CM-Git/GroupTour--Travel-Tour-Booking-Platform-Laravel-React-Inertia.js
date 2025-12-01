<?php

namespace App\Console\Commands;

use Illuminate\Console\Command;
use App\Models\Booking;
use Illuminate\Support\Carbon;
use Illuminate\Support\Facades\Log;
use App\Razorpay;
use App\Models\Transaction;
use App\Jobs\BookingAction;

class BookingAutoRefund extends Command
{
    use Razorpay;
    /**
     * The name and signature of the console command.
     *
     * @var string
     */
    protected $signature = 'app:booking-auto-refund';

    /**
     * The console command description.
     *
     * @var string
     */
    protected $description = 'Booking Auto Reject with in 24 hours';

    /**
     * Execute the console command.
     */
    public function handle()
    {
        //
        $bookings = Booking::where('status','pending')->where('created_at','<',now()->addHours(48))->with('customer','agent')->first();

        foreach ($bookings as $booking) {
            $booking->status = 'rejected';
            $booking->save();

            if ($booking->customer && $booking->agent) {
            $refund = $this->razorpay_reject_refund($booking);
            $booking->admin_refund_amount = $refund['refund_admin_id'];
            $booking->agent_refund_amount = $refund['refund_trf_id'];

            $booking->refund_condition = "{$booking->agent->name}-Agent-ID Reject The Booking.";
            $booking->refund_amount = $booking->final_amount;

                Transaction::create([
                    'customer_id'   => $booking->customer->id,
                    'agent_id'      => $booking->agent->id,
                    'booking_id'    => $booking->id,
                    'purpose'       => $booking->refund_condition,
                    'type'          => 'debit',
                    'amount'        => $booking->refund_amount
                ]);

                // Dispatch the job
                dispatch(new BookingAction($booking->id,'rejected'));

                Log::info("Booking Auto Reject with in 24 hours for Booking ID: {$booking}");
            } else {
                Log::warning("Booking ID: {$booking->id} has missing relationships.");
            }
        }
        $this->info("Booking Auto Reject with in 24 hours processed. Sent {$count} reminders.");
        return Command::SUCCESS;
    }
}
