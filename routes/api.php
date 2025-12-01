<?php

use App\Http\Controllers\AgentController;
use App\Http\Controllers\AuthController;
use App\Http\Controllers\BookingController;
use App\Http\Controllers\LocationController;
use App\Http\Controllers\PackageController;
use App\Http\Controllers\UserController;
use App\Http\Middleware\AgentCheck;
use App\Http\Middleware\CustomerCheck;
use App\Http\Middleware\UserCheck;
use App\Models\Location;
use App\Models\RequestQuote;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;

// Route::get('/user', function (Request $request) {
//     return $request->user();
// })->middleware('auth:sanctum');

Route::post('/otp-send',[AuthController::class,'otp_send']);
Route::get('location',[LocationController::class,'location']);
Route::get('setting',[AuthController::class,'setting']);

Route::prefix('agent')->group(function(){
    Route::post('login',[AuthController::class,'agent_login']);
    // Agent Protected APIs
    Route::middleware(['auth:sanctum', AgentCheck::class])->group(function () {
        Route::post('dashboard', [AgentController::class,'dashboard']);
        Route::post('profile-details',[AuthController::class,'profile_details']);
        Route::post('profile-update',[AuthController::class,'agent_profile_update']);

        Route::post('user-type-create-update',[AgentController::class,'user_type_add_or_update']);
        Route::post('user-type-display',[AgentController::class,'user_type_display']);
        Route::post('create-member',[AgentController::class,'create_member']);
        Route::post('team-member',[AgentController::class,'team_member']);

        Route::post('package-create',[PackageController::class,'create_package']);
        Route::post('package-update',[PackageController::class,'update_package']);
        Route::post('package-all',[PackageController::class,'all_packages']);
        Route::post('package-active',[PackageController::class,'active_packages']);
        Route::post('package-closed',[PackageController::class,'closed_packages']);
        Route::post('package-details',[PackageController::class,'package_deatils']);
        Route::post('message',[AgentController::class,'agent_message']);
        Route::post('message-list',[AgentController::class,'agent_message_list']);

        Route::post('booking-list',[BookingController::class,'agent_booking_list']);
        Route::post('co-traveller-list',[BookingController::class,'co_traveller_list']);
        Route::post('booking-action',[BookingController::class,'booking_action']);
        Route::post('new-booking-cash',[BookingController::class,'new_booking_cash']);
        Route::post('transactions',[BookingController::class,'agent_transactions']);

        Route::post('requested-quotes',[AgentController::class,'requested_quotes']);
        Route::post('location-wise-packages',[AgentController::class,'location_wise_packages']);
        Route::post('requested-quotes-send-to-user',[AgentController::class,'requested_quotes_send_to_user']);

        Route::post('reviews',[AgentController::class,'reviews']);

        Route::post('notification',[AgentController::class,'agent_notification']);

        Route::post('conversation-switch',[AgentController::class,'conversation_switch']);
        Route::post('conversation-cancel',[AgentController::class,'conversation_cancel']);
        Route::post('message-send',[AgentController::class,'message_send']);

        Route::post('razorpay-bank-account-create',[AgentController::class,'razorpay_bank_account_create']);
        Route::post('razorpay-bank-account-fetch',[AgentController::class,'razorpay_bank_account_fetch']);
        Route::delete('razorpay-bank-account-delete', [AgentController::class, 'razorpay_bank_account_delete']);

    });
});



Route::prefix('customer')->group(function(){
    Route::post('login', [AuthController::class,'customer_login']);
    // User Protected APIs
    Route::middleware(['auth:sanctum', CustomerCheck::class])->group(function () {
        Route::get('/dashboard', function () {
            return response()->json(['message' => 'Welcome User']);
        });
        Route::post('profile-details',[AuthController::class,'user_profile']);
        Route::post('profile-update',[AuthController::class,'user_profile_update']);
        Route::post('banner',[AuthController::class,'banner']);
        Route::post('top-location',[LocationController::class,'top_location']);

        Route::post('nearBy-traveller',[AgentController::class,'nearby_traveller']);
        Route::post('new-packages',[PackageController::class,'new_packages_user']);
        Route::post('all-active-packages',[PackageController::class,'all_active_packages_user']);
        Route::post('nearby-packages',[AgentController::class,'nearBy_packages']);
        Route::post('agent-packages',[PackageController::class,'agent_packages']);
        Route::post('packages-details',[PackageController::class,'details_packages']);

        Route::post('location-auto-complete',[LocationController::class,'location_auto_complete']);
        Route::post('search-store',[LocationController::class,'search_store']);
        Route::post('search-history',[LocationController::class,'search_history']);
        Route::post('most-popular-search',[LocationController::class,'most_popular_search']);

        Route::post('location-wise-packages',[LocationController::class,'location_wise_packages']); //search
        Route::post('filter',[LocationController::class,'filter']);

        Route::post('coupon',[UserController::class,'coupon']);
        // Route::post('location-coupon',[UserController::class,'location_coupon']);

        route::post('booking-check',[BookingController::class,'booking_check']);
        Route::post('booking',[BookingController::class,'booking']);
        Route::post('booking-list',[BookingController::class,'booking_list']);
        Route::post('customer-message',[UserController::class,'customer_message'])->name('api.customer.message');
        Route::post('message-list',[userController::class,'message_list']);

        Route::post('co-traveller-add',[UserController::class,'co_traveller_add']);
        Route::post('co-traveller-list',[UserController::class,'co_traveller_list']);
        Route::post('co-traveller-delete',[UserController::class,'co_traveller_delete']);

        Route::post('co-traveller-booking',[UserController::class,'co_traveller_booking']);
        Route::post('refund-amount-get',[BookingController::class,'refund_amount_get']);
        Route::post('refund',[BookingController::class,'refund']);
        Route::post('transaction',[UserController::class,'user_transaction']);

        Route::post('review-submit',[UserController::class,'review_submit']);
        Route::post('agent-review',[UserController::class,'agent_review']);
        Route::post('package-review',[UserController::class,'package_review']);

        Route::post('wishlist-create',[UserController::class,'wishlist_create']);
        Route::post('wishlist',[UserController::class,'wishlist']);

        Route::post('request-quotes',[UserController::class,'request_quotes_submit']);
        Route::post('request-quotes-mine',[UserController::class,'request_quotes_mine']);
        Route::post('suggested-quotes',[UserController::class,'suggested_quotes']);

        Route::post('recent-viewed',[UserController::class,'recent_viewed']);

        Route::post('notification',[UserController::class,'user_notification']);

        //invoice
        // Route::get('invoice/{booking_id}', [BookingController::class, 'view_invoice'])->name('invoice.view');

        Route::post('conversation-switch',[UserController::class,'conversation_switch']);
        Route::post('conversation-cancel',[UserController::class,'conversation_cancel']);
        Route::post('message-send',[UserController::class,'message_send']);

        Route::post('razorpay-order-create',[UserController::class,'razorpay_order_create']);


    });


});
