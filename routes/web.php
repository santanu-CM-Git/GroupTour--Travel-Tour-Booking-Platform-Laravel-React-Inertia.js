<?php

use App\Http\Controllers\Admin\AdminController;
use App\Http\Controllers\Admin\AuthController;
use App\Http\Controllers\BookingController;
use App\Http\Middleware\AdminCheck;
use Illuminate\Support\Facades\Route;
use Inertia\Inertia;
use Illuminate\Support\Facades\Artisan;

Route::get('/', function () {
    return Inertia::render('welcome');
})->name('home');

Route::any('delete-account', function () {
    return view('delete_acc'); // resources/views/delete_acc.blade.php
})->name('acc.del');

Route::prefix('admin')->group(function(){

    Route::get('/', function () {
        return Inertia::render('admin/Login'); // Correct path to Login.tsx
    })->name('login');

    Route::post('login',[AuthController::class,'login_submit'])->name('login.submit');
    Route::post('logout',[AuthController::class,'logout'])->middleware(AdminCheck::class)->name('logout');
    Route::get('logout',[AuthController::class,'logout'])->middleware(AdminCheck::class)->name('get.logout');
//invoice
Route::get('invoice/{booking_id}', [BookingController::class, 'view_invoice'])->name('invoice.view');
Route::get('invoice/{booking_id}/download', [BookingController::class, 'download_invoice'])->name('invoice.download');
Route::get('invoice/admin/{booking_id}', [BookingController::class, 'view_invoice_admin'])->name('invoice.admin.view');
Route::get('invoice/admin/{booking_id}/download', [BookingController::class, 'download_invoice_admin'])->name('invoice.admin.download');

    Route::middleware(AdminCheck::class)->group(function () {
        // Route::get('/dashboard', function () {
        //     return Inertia::render('admin/Dashboard'); // Correct path to Dashboard.tsx
        // })->name('dashboard');

        Route::get('dashboard',[AdminController::class,'dashboard'])->name('dashboard');
        Route::get('location/add',[AdminController::class,'location_add'])->name('location.add');
        Route::get('location/list',[AdminController::class,'location_list'])->name('location.list');
        Route::post('location-submit',[AdminController::class,'location_submit'])->name('location.submit');
        Route::get('location/edit/{id}',[AdminController::class,'location_edit'])->name('location.edit');
        Route::post('location-update/{id}', [AdminController::class, 'location_update'])->name('location.update');
        Route::post('get-country-from-coordinates',[AuthController::class,'getCountryFromCoordinates'])->name('get.country.from.coordinates');

        Route::get('coupons',[AdminController::class,'coupons_list'])->name('coupon.list');
        Route::get('coupon/add',[AdminController::class,'coupon_add'])->name('coupon.add');
        Route::post('coupon/submit',[AdminController::class,'coupon_submit'])->name('coupon.submit');
        Route::get('coupon/edit/{id}',[AdminController::class,'coupon_edit'])->name('coupon.edit');
        Route::put('coupon/update/{id}',[AdminController::class,'coupon_update'])->name('coupon.update');

        Route::get('agents',[AdminController::class,'agents'])->name('agents');
        Route::get('agent/deatils/{id}',[AdminController::class,'agent_details'])->name('agent.details');
        Route::post('agent/deactivate/{id}',[AdminController::class,'agent_deactivate'])->name('agent.deactivate');
        Route::post('agent/activate/{id}',[AdminController::class,'agent_activate'])->name('agent.activate');

        Route::get('users',[AdminController::class,'users'])->name('users');
        Route::get('user-details/{id}',[AdminController::class,'user_details'])->name('user.details');
        Route::post('customer/deactivate/{id}',[AdminController::class,'customer_deactivate'])->name('customer.deactivate');
        Route::post('customer/activate/{id}',[AdminController::class,'customer_activate'])->name('customer.activate');

        Route::get('packages',[AdminController::class,'packages'])->name('packages');
        Route::get('active-packages',[AdminController::class,'active_packages'])->name('active.packages');
        Route::get('package-details/{id}',[AdminController::class,'package_details'])->name('package.details');

        Route::get('booking',[AdminController::class,'booking'])->name('bookings');
        Route::get('booking-details',[AdminController::class,'booking_details'])->name('booking.details');
        Route::get('transactions',[AdminController::class,'transactions'])->name('transactions');

        Route::get('request-quotes',[AdminController::class,'request_quotes'])->name('request.quotes');

        Route::get('settings',[AdminController::class,'setting'])->name('setting');
        Route::put('/admin/settings/{id}', [AdminController::class, 'settings_update'])->name('setting.update');

        Route::get('reports/agents',[AdminController::class,'agent_report'])->name('reports.agents');
        Route::get('reports/agents/export',[AdminController::class,'agent_report_export'])->name('reports.agents.export');
        Route::get('reports/users',[AdminController::class,'user_report'])->name('reports.users');
        Route::get('reports/users/export',[AdminController::class,'user_report_export'])->name('reports.users.export');
        Route::get('reports/packages',[AdminController::class,'package_report'])->name('reports.packages');
        Route::get('reports/packages/export',[AdminController::class,'package_report_export'])->name('reports.packages.export');
        Route::get('reports/bookings',[AdminController::class,'bookings_report'])->name('reports.bookings');
        Route::get('reports/bookings/export',[AdminController::class,'bookings_report_export'])->name('reports.bookings.export');
        Route::get('reports/transactions',[AdminController::class,'transactions_report'])->name('reports.transactions');
        Route::get('reports/transactions/export',[AdminController::class,'transactions_report_export'])->name('reports.transactions.export');

    });

});
// Route::middleware(['auth', 'verified'])->group(function () {
//     Route::get('dashboard', function () {
//         return Inertia::render('dashboard');
//     })->name('dashboard');
// });

require __DIR__.'/settings.php';
// require __DIR__.'/auth.php';
