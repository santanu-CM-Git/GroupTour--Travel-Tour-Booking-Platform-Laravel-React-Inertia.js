<?php

namespace App\Console\Commands;

use App\Jobs\SendBookingReminderNotification;
use App\Models\Booking;
use Illuminate\Console\Command;
use Illuminate\Support\Carbon;
use Illuminate\Support\Facades\Log;

class BookingReminderCommand extends Command
{
    /**
     * The name and signature of the console command.
     *
     * @var string
     */
    protected $signature = 'app:booking-reminder-command';

    /**
     * The console command description.
     *
     * @var string
     */
    protected $description = 'Send booking reminders to users and agents for upcoming tours';

    /**
     * Execute the console command.
     */

    public function handle()
    {
        //
        $dates = [
            Carbon::now()->addDays(7)->toDateString(),
            Carbon::now()->addDays(3)->toDateString(),
            Carbon::now()->addDays(1)->toDateString(),
            Carbon::now()->toDateString(), // Today
        ];

        $bookings = Booking::where('status','accepted')->with('customer','agent')->whereIn('start_date', $dates)
            ->get();

        $count = 0;
        foreach ($bookings as $booking) {
            if ($booking->customer && $booking->agent) {
                SendBookingReminderNotification::dispatch($booking->id);
                Log::info("Reminder queued for Booking ID: {$booking->id}");
                $count++;
            } else {
                Log::warning("Booking ID: {$booking->id} has missing relationships.");
            }
        }

        $this->info("Booking reminders processed. Sent {$count} reminders.");
        return Command::SUCCESS;
    }
}
