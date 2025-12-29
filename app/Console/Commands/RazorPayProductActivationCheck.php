<?php

namespace App\Console\Commands;

use Illuminate\Console\Command;
use App\Models\PaymentAccount;
use App\Razorpay;
use Illuminate\Support\Facades\Log;

class RazorPayProductActivationCheck extends Command
{
    use Razorpay;

    /**
     * The name and signature of the console command.
     *
     * @var string
     */
    protected $signature = 'app:razorpay-product-activation-check';

    /**
     * The console command description.
     *
     * @var string
     */
    protected $description = 'Check Razorpay product activation status and update kyc_verified if activated';

    /**
     * Execute the console command.
     */
    public function handle()
    {
        $this->info('Starting Razorpay Product Activation Check...');

        // Get all payment accounts that have product route ID (both verified and unverified)
        $payment_accounts = PaymentAccount::whereNotNull('razorpayProductRouteId')
            ->whereNotNull('razorpayAccountId')
            ->get();

        if ($payment_accounts->isEmpty()) {
            $this->info('No payment accounts found to check.');
            return;
        }

        $this->info("Found {$payment_accounts->count()} payment account(s) to check.");

        $verifiedCount = 0;
        $unverifiedCount = 0;
        $failedCount = 0;
        $noChangeCount = 0;

        foreach ($payment_accounts as $payment_account) {
            try {
                $this->info("Checking Payment Account ID: {$payment_account->id} (Agent ID: {$payment_account->agent_id})");

                $response = $this->razorpay_product_activation_status($payment_account);

                Log::info('RazorPay Product Activation Check Response', [
                    'payment_account_id' => $payment_account->id,
                    'agent_id' => $payment_account->agent_id,
                    'current_kyc_verified' => $payment_account->kyc_verified,
                    'response' => $response
                ]);

                if ($response['success']) {
                    $isActivated = $response['is_activated'];
                    $activationStatus = $response['activation_status'];
                    $currentKycVerified = $payment_account->kyc_verified;

                    // Update based on activation status
                    if ($isActivated && $currentKycVerified != 1) {
                        // Product is activated but kyc_verified is not 1 - update to verified
                        $payment_account->kyc_verified = 1;
                        $payment_account->save();
                        $verifiedCount++;
                        $this->info("✓ Payment Account ID: {$payment_account->id} - Product activated, kyc_verified updated to 1");
                    } elseif (!$isActivated && $currentKycVerified == 1) {
                        // Product is not activated but kyc_verified is 1 - update to unverified
                        $payment_account->kyc_verified = 0;
                        $payment_account->save();
                        $unverifiedCount++;
                        $this->warn("⚠ Payment Account ID: {$payment_account->id} - Product status changed to '{$activationStatus}', kyc_verified updated to 0");
                    } else {
                        // Status matches current kyc_verified value - no change needed
                        $noChangeCount++;
                        if ($isActivated) {
                            $this->info("  Payment Account ID: {$payment_account->id} - Already verified (Status: {$activationStatus})");
                        } else {
                            $this->warn("  Payment Account ID: {$payment_account->id} - Not activated (Status: {$activationStatus})");
                        }
                    }
                } else {
                    $failedCount++;
                    $this->error("  Payment Account ID: {$payment_account->id} - API Error: {$response['message']}");
                }
            } catch (\Exception $e) {
                $failedCount++;
                Log::error('Error checking Razorpay product activation', [
                    'payment_account_id' => $payment_account->id,
                    'error' => $e->getMessage()
                ]);
                $this->error("  Payment Account ID: {$payment_account->id} - Exception: {$e->getMessage()}");
            }
        }

        $this->info("\n=== Summary ===");
        $this->info("Total checked: {$payment_accounts->count()}");
        $this->info("Updated to verified: {$verifiedCount}");
        $this->info("Updated to unverified: {$unverifiedCount}");
        $this->info("No change needed: {$noChangeCount}");
        $this->info("Failed: {$failedCount}");
        $this->info('Razorpay Product Activation Check completed.');
    }
}

