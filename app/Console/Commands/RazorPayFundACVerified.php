<?php

namespace App\Console\Commands;

use Illuminate\Console\Command;
use App\Models\PaymentAccount;
use App\Razorpay;
use Illuminate\Support\Facades\Log;

class RazorPayFundACVerified extends Command
{
    use Razorpay;
    /**
     * The name and signature of the console command.
     *
     * @var string
     */
    protected $signature = 'app:razor-pay-fund-a-c-verified';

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
        $payment_accounts = PaymentAccount::where('kyc_verified',false)->get();
        foreach ($payment_accounts as $payment_account) {
            $response = $this->razorpay_fund_ac_verified($payment_account);
            Log::info('RazorPay KYC Verification Response', ['response' => $response]);
            if ($response['success']) {
                $payment_account->kyc_verified = $response['kyc_verified'];
                $payment_account->save();
                $this->info("Payment Account ID: {$payment_account->id} KYC Verified: {$response['kyc_verified']}");
            } else {
                $this->error("Payment Account ID: {$payment_account->id} KYC Verification Failed");
            }
        }
    }
}
