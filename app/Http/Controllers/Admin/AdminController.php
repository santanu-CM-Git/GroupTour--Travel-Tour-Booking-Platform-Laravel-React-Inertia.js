<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Carbon\Carbon;
use App\Models\Agent;
use App\Models\Booking;
use App\Models\Coupon;
use App\Models\Customer;
use App\Models\Location;
use App\Models\Package;
use App\Models\PaymentAccount;
use App\Models\RequestQuote;
use App\Models\Setting;
use App\Models\Transaction;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;
use Inertia\Inertia;

class AdminController extends Controller
{
    //
    public function dashboard () {
        $agent_count = Agent::count();
        $user_count = Customer::count();
        $booking_count = Booking::whereNotIn('status',['cancelled','rejected'])->count();
        $earnning_count = round(Transaction::where(['type'=>'credit'])->sum('amount') ?? 0, 2);

        $bookings = Booking::latest()->limit(5)->with('package','customer','agent')->get();
        $users = Customer::latest()->limit(5)->get();
        return Inertia::render('admin/Dashboard',['bookings'=>$bookings,'users'=>$users,'agent_count'=>$agent_count,'user_count'=>$user_count,'booking_count'=>$booking_count,'earnning_count'=>$earnning_count]);
    }

    public function location_add () {
        return Inertia::render('admin/location/LocationAdd');
    }

    public function location_submit (Request $request) {
        try {
            $validator = Validator::make($request->all(), [
                'location_name' => 'required|string|max:255',
                'location_latitude' => 'required',
                'location_longitude' => 'required',
                'location_image' => 'nullable|image|mimes:jpeg,png,jpg,gif',
                'backgroud_image' => 'nullable|image|mimes:jpeg,png,jpg,gif'
            ]);

            if ($validator->fails()) {
                return back()->withErrors($validator)->withInput();
            }

            $imagePath = null;
            if ($request->hasFile('location_image')) {
                // Delete old profile photo if exists
                if ($request->location_image && \Storage::disk('public')->exists($request->location_image)) {
                    \Storage::disk('public')->delete($request->location_image);
                }

                $imagePath = $request->file('location_image')->store('locations', 'public');

            }
            $backgroud_imagePath = null;
            if ($request->hasFile('backgroud_image')) {
                // Delete old profile photo if exists
                if ($request->backgroud_image && \Storage::disk('public')->exists($request->backgroud_image)) {
                    \Storage::disk('public')->delete($request->backgroud_image);
                }

                $backgroud_imagePath = $request->file('backgroud_image')->store('locations', 'public');

            }

        $location = new Location();
        $location->name = $request->location_name;
        $location->latitude = $request->location_latitude;
        $location->longitude = $request->location_longitude;
        $location->image = $imagePath;
        $location->backgroud_image = $backgroud_imagePath;
        $location->country = $request->country;
        $location->save();


        return redirect()->route('location.list')->with(['success' => 'Location added successfully!']);

        } catch (\Exception $e) {
            return back()->with('error', 'Something went wrong. Please try again.');
        }
    }

    public function location_list () {
        $location = Location::all();
        return Inertia::render('admin/location/LocationList',['location'=>$location]);
    }

    public function location_edit ($id) {
        $location = Location::where(['id'=>$id])->first();
        return Inertia::render('admin/location/LocationEdit',['location'=>$location]);
    }

    public function location_update(Request $request)
    {
        try {
            $validator = Validator::make($request->all(), [
                'id' => 'required|exists:locations,id',
                'location_name' => 'required|string|max:255',
                'location_latitude' => 'required',
                'location_longitude' => 'required',
                'location_image' => 'nullable|image|mimes:jpeg,png,jpg,gif',
                'background_image' => 'nullable|image|mimes:jpeg,png,jpg,gif',
            ]);

            if ($validator->fails()) {
                return back()->withErrors($validator)->withInput();
            }

            $location = Location::findOrFail($request->id);

            if ($request->hasFile('location_image')) {
                // Delete old image if exists
                if ($location->image && \Storage::disk('public')->exists($location->image)) {
                    \Storage::disk('public')->delete($location->image);
                }

                $imagePath = $request->file('location_image')->store('locations', 'public');
                $location->image = $imagePath;
            }

            if ($request->hasFile('background_image')) {
                \Log::info('Background image file detected in request.');

                if ($location->background_image && \Storage::disk('public')->exists($location->background_image)) {
                    \Storage::disk('public')->delete($location->background_image);
                }

                $backgroundPath = $request->file('background_image')->store('locations', 'public');
                $location->backgroud_image = $backgroundPath;
            } else {
                \Log::warning('No background_image file found in the request.');
            }


            $location->name = $request->location_name;
            $location->latitude = $request->location_latitude;
            $location->longitude = $request->location_longitude;
            $location->country = $request->country;
            $location->save();

            return redirect()->route('location.list')->with('success', 'Location updated successfully!');
        } catch (\Exception $e) {
            return redirect()->route('location.list')->with('failed', $e->getMessage());
        }
    }


    public function location_delete ($id) {
        $location = Location::findOrFail($id);

        // Optional: delete image from storage
        if ($location->image && \Storage::disk('public')->exists($location->image)) {
            \Storage::disk('public')->delete($location->image);
        }

        $location->delete();

        return redirect()->route('location.list')->with('success', 'Location deleted successfully');

    }

    public function coupons_list (Request $request) {
        $coupon = Coupon::all();
        return Inertia::render('admin/coupon/CouponList',['coupons'=>$coupon]);
    }

    public function coupon_add () {
        return Inertia::render('admin/coupon/CouponAdd');
    }

    public function coupon_submit (Request $request) {
        try {
            $request->validate([
                'coupon_code' => 'required|unique:coupons,coupon_code',
                'coupon_type' => 'required|in:flat,percentage',
                'discount_unit' => 'required',
                'user_type' => 'required|in:new_user,all_user',
                'sdate' => 'required|date',
                'edate' => 'required|date',
                'available_for' => 'required|integer',
                'applied' => 'required|integer',
                'status' => 'required'
            ]);

            $coupon = Coupon::create([
                'coupon_code'   => $request->coupon_code,
                'coupon_type'   => $request->coupon_type,
                'discount_unit' => $request->discount_unit,
                'user_type'     => $request->user_type,
                'sdate'         => $request->sdate,
                'edate'         => $request->edate,
                'available_for' => $request->available_for,
                'applied'       => $request->applied,
                'status'        => $request->status,
            ]);

            return redirect()->back()->with('success','Coupon Added Successfully');

        } catch (\Exception $e) {
            return redirect()->back()->with('error', $e->getMessage());
        }
    }

    public function coupon_edit (Request $request, $id) {
        $coupon = Coupon::where(['id'=>$id])->first();
        return Inertia::render('admin/coupon/CouponEdit',['coupon'=>$coupon]);
    }

    public function coupon_update (Request $request, $id) {
       try {
        $request->validate([
            'coupon_code' => 'required|unique:coupons,coupon_code,'.$id,
            'coupon_type' => 'required|in:flat,percentage',
            'discount_unit' => 'required',
            'user_type' => 'required|in:new_user,all_user',
            'sdate' => 'required|date',
            'edate' => 'required|date',
            'available_for' => 'required|integer',
            'applied' => 'required|integer',
            'status' => 'required'
        ]);

        $coupon = Coupon::where(['id'=>$id])->update([
            'coupon_code'   => $request->coupon_code,
            'coupon_type'   => $request->coupon_type,
            'discount_unit' => $request->discount_unit,
            'user_type'     => $request->user_type,
            'sdate'         => $request->sdate,
            'edate'         => $request->edate,
            'available_for' => $request->available_for,
            'applied'       => $request->applied,
            'status'        => $request->status,
        ]);

        return redirect()->back()->with('success','Coupon Updated Successfully');

       } catch (\Exception $e) {
        return redirect()->back()->with('error',$e->getMessage());
       }
    }


    /************ Agent */
    public function agents () {
        $agents = Agent::whereNull('parent_id')->get();
        return Inertia::render('admin/agent/Agent',['agents'=>$agents]);

    }

    public function agent_details (Request $request, $id) {
        try {
            $agent = Agent::withTrashed()->where(['id'=>$id])->with('children.user_type.user_type','reviews.customer')->first();

            if (!$agent) {
                return redirect()->route('agents')->with('error', 'Agent not found.');
            }

            $agent->formattedDate = Carbon::parse($agent->created_at)->format('Y M d');

            // dd($agent);
            return Inertia::render('admin/agent/AgentDetails',['agent'=>$agent]);
        } catch (\Exception $e) {
            return redirect()->back()->with('error',$e->getMessage());
        }
    }

    public function agent_deactivate (Request $request, $id) {
        try {
            $agent = Agent::findOrFail($id);

            if ($agent->trashed()) {
                return redirect()->back()->with('error', 'Agent is already deactivated.');
            }

            // Optionally deactivate Razorpay account if exists
            // $paymentAccount = $agent->agent_payment_account;
            // if ($paymentAccount && $paymentAccount->razorpayAccountId) {
            //     try {
            //         $key = env('RAZORPAY_KEY_ID');
            //         $secret = env('RAZORPAY_KEY_SECRET');
            //         $accountId = $paymentAccount->razorpayAccountId;

            //         $response = \Illuminate\Support\Facades\Http::withBasicAuth($key, $secret)
            //             ->delete("https://api.razorpay.com/v2/accounts/{$accountId}");

            //         // Log the response but don't fail if Razorpay deactivation fails
            //         if (!$response->successful()) {
            //             \Illuminate\Support\Facades\Log::warning('Failed to deactivate Razorpay account for agent: ' . $id, [
            //                 'response' => $response->json()
            //             ]);
            //         }
            //     } catch (\Exception $e) {
            //         \Illuminate\Support\Facades\Log::error('Error deactivating Razorpay account: ' . $e->getMessage());
            //     }
            // }

            // Soft delete the agent (deactivate)
            $agent->delete();

            return redirect()->back()->with('success', 'Agent deactivated successfully.');
        } catch (\Exception $e) {
            return redirect()->back()->with('error', $e->getMessage());
        }
    }

    public function agent_activate (Request $request, $id) {
        try {
            $agent = Agent::withTrashed()->findOrFail($id);

            if (!$agent->trashed()) {
                return redirect()->back()->with('error', 'Agent is already active.');
            }

            // Restore the agent (activate)
            $agent->restore();

            return redirect()->back()->with('success', 'Agent activated successfully.');
        } catch (\Exception $e) {
            return redirect()->back()->with('error', $e->getMessage());
        }
    }


    /*********** User */
    public function users (Request $request) {
        $users = Customer::latest()->get();
        return Inertia::render('admin/user/UserList',['users'=>$users]);
    }

    public function user_details (Request $request, $id) {
        $customer = Customer::withTrashed()->where('id', $id)
            ->with(['bookings.package', 'bookings.agent'])
            ->first();

        if (!$customer) {
            return redirect()->back()->with('error', 'Customer not found');
        }

        $customer->formattedDate = Carbon::parse($customer->created_at)->format('Y M d');
        // dd($customer);
        return Inertia::render('admin/user/UserDetails', ['customer' => $customer]);
    }

    public function customer_deactivate (Request $request, $id) {
        try {
            $customer = Customer::findOrFail($id);

            if ($customer->trashed()) {
                return redirect()->back()->with('error', 'Customer is already deactivated.');
            }

            // Soft delete the customer (deactivate)
            $customer->delete();

            return redirect()->back()->with('success', 'Customer deactivated successfully.');
        } catch (\Exception $e) {
            return redirect()->back()->with('error', $e->getMessage());
        }
    }

    public function customer_activate (Request $request, $id) {
        try {
            $customer = Customer::withTrashed()->findOrFail($id);

            if (!$customer->trashed()) {
                return redirect()->back()->with('error', 'Customer is already active.');
            }

            // Restore the customer (activate)
            $customer->restore();

            return redirect()->back()->with('success', 'Customer activated successfully.');
        } catch (\Exception $e) {
            return redirect()->back()->with('error', $e->getMessage());
        }
    }

    public function packages (Request $request) {
        $packages = Package::latest()->with('agent')->get()
        ->map(function($package){
            $startDate = Carbon::parse($package->start_date);
            $endDate = Carbon::parse($package->end_date);

            return [
                ...$package->toArray(),
                'start_date' => $startDate->format('d M Y'),
                'end_date' => $endDate->format('d M Y')
            ];
        });
        return Inertia::render('admin/package/packages',['packages'=>$packages]);
    }


    public function active_packages () {
        $packages = Package::latest()->where('status','Active')->with('agent')->get()
        // ->wheredate('end_date','>',now())
        ->map(function($package){
            $startDate = Carbon::parse($package->start_date);
            $endDate = Carbon::parse($package->end_date);
            $now = Carbon::now();

            return [
                ...$package->toArray(),
                'start_date' => $startDate->format('d M Y'),
                'end_date' => $endDate->format('d M Y')
            ];
        });
        return Inertia::render('admin/package/packages',['packages'=>$packages]);
    }


    public function package_details ($id) {
        $package = Package::where(['id'=>$id])->with('agent','bookings.customer')->orderBy('id','desc')->first();

        $startDate = Carbon::parse($package->start_date);
        $endDate = Carbon::parse($package->end_date);
        $now = Carbon::now();

            // Determine status based on current time
            if ($startDate->gt($now)) {
                $package->status = 'Active';
            } elseif ($startDate->lte($now) && $endDate->gte($now)) {
                $package->status = 'Running';
            } else {
                $package->status = 'Expired';
            }
            $package->formatedsdate = $startDate->format('d M Y');
            $package->formatededate = $endDate->format('d M Y');

        return Inertia::render('admin/package/package_details',['data'=>$package]);

    }


    public function booking () {
        $bookings = Booking::latest()->with('package','customer','agent')->get();
        // dd($bookings);
        return Inertia::render('admin/booking/bookingList',['bookings'=>$bookings]);
    }


    public function request_quotes () {
        $data = RequestQuote::latest()->with('customer')->get();
        // dd($data);
        return Inertia::render('admin/user/RequestQuotes',['data'=>$data]);
    }

    public function setting () {
        $setting = Setting::first(); // assume only one row of settings
        return Inertia::render('admin/Settings', ['setting' => $setting]);
    }



    public function settings_update(Request $request, $id)
    {
        $setting = Setting::findOrFail($id);

        $validatedData = $request->validate([
            'app_name' => 'required|string|max:255',
            'title' => 'nullable|string|max:255',
            'sub_title' => 'nullable|string|max:255',
            'meta_title' => 'nullable|string|max:255',
            'meta_data' => 'nullable|string|max:255',
            'meta_keyword' => 'nullable|string|max:255',
            'tax' => 'nullable|numeric',
            'booking_fees' => 'nullable|numeric',
            'app_logo' => 'nullable|image|mimes:jpeg,png,jpg,gif,svg|max:2048',
        ]);

        // Handle image upload if provided
        if ($request->hasFile('app_logo')) {
            // Optionally delete old logo
            if ($setting->app_logo && Storage::disk('public')->exists($setting->app_logo)) {
                Storage::disk('public')->delete($setting->app_logo);
            }

            $file = $request->file('app_logo');
            $path = $file->store('app_logos', 'public'); // Stored in storage/app/public/app_logos
            $validatedData['app_logo'] = $path;
        }

        $setting->update($validatedData);

        return redirect()->back()->with('success', 'Settings updated successfully.');
    }


    public function transactions () {
        $transactions = Transaction::latest()->with('customer','booking.package')->get();
        // dd($transactions);
        return Inertia::render('admin/booking/transactions',['transactions'=>$transactions]);
    }


    public function agent_report (Request $request) {
        $query = Agent::query();
        if ($request->start_date) {
            $query->whereDate('created_at', '>=', $request->start_date);
        }
        if ($request->end_date) {
            $query->whereDate('created_at', '<=', $request->end_date);
        }
        $agents = $query->orderBy('created_at', 'desc')->paginate(10)->withQueryString();

        return Inertia::render('admin/report/agent', [
            'agents' => $agents,
            'filters' => $request->only('start_date', 'end_date'),
        ]);
    }

    public function agent_report_export (Request $request) {
        $query = Agent::query();
        if ($request->start_date) {
            $query->whereDate('created_at', '>=', $request->start_date);
        }
        if ($request->end_date) {
            $query->whereDate('created_at', '<=', $request->end_date);
        }
        $agents = $query->orderBy('created_at', 'desc')->get();

        return response()->json([
            'agents' => $agents,
        ]);
    }

    public function user_report(Request $request)
    {
        $query = Customer::query();

        if ($request->start_date) {
            $query->whereDate('created_at', '>=', $request->start_date);
        }

        if ($request->end_date) {
            $query->whereDate('created_at', '<=', $request->end_date);
        }

        $users = $query->orderBy('created_at', 'desc')->paginate(10)->withQueryString();

        return Inertia::render('admin/report/user', [
            'users' => $users,
            'filters' => $request->only('start_date', 'end_date'),
        ]);
    }

    public function user_report_export(Request $request)
    {
        $query = Customer::query();

        if ($request->start_date) {
            $query->whereDate('created_at', '>=', $request->start_date);
        }

        if ($request->end_date) {
            $query->whereDate('created_at', '<=', $request->end_date);
        }

        $users = $query->orderBy('created_at', 'desc')->get();

        return response()->json([
            'users' => $users,
        ]);
    }


    public function package_report (Request $request) {
        $query = Package::query();
        if ($request->start_date) {
            $query->whereDate('start_date', '>=', $request->start_date);
        }
        if ($request->end_date) {
            $query->whereDate('end_date', '<=', $request->end_date);
        }
        $packages = $query->orderBy('created_at', 'desc')->with('agent','location_data')->paginate(10)->withQueryString();
        return Inertia::render('admin/report/package', [
            'packages' => $packages,
            'filters' => $request->only('start_date', 'end_date'),
        ]);
    }

    public function package_report_export (Request $request) {
        $query = Package::query();
        if ($request->start_date) {
            $query->whereDate('start_date', '>=', $request->start_date);
        }
        if ($request->end_date) {
            $query->whereDate('end_date', '<=', $request->end_date);
        }
        $packages = $query->orderBy('created_at', 'desc')->with('agent','location_data')->get();
        return response()->json([
            'packages' => $packages,
        ]);
    }

    public function bookings_report (Request $request) {
        $query = Booking::query();
        if ($request->start_date) {
            $query->whereDate('created_at', '>=', $request->start_date);
        }
        if ($request->end_date) {
            $query->whereDate('created_at', '<=', $request->end_date);
        }
        $bookings = $query->orderBy('created_at', 'desc')->with('customer','package')->paginate(10)->withQueryString();
        return Inertia::render('admin/report/booking', [
            'bookings' => $bookings,
            'filters' => $request->only('start_date', 'end_date'),
        ]);
    }

    public function bookings_report_export (Request $request) {
        $query = Booking::query();
        if ($request->start_date) {
            $query->whereDate('created_at', '>=', $request->start_date);
        }
        if ($request->end_date) {
            $query->whereDate('created_at', '<=', $request->end_date);
        }
        $bookings = $query->orderBy('created_at', 'desc')->with('customer','package')->get();
        return response()->json([
            'bookings' => $bookings,
        ]);
    }

    public function transactions_report (Request $request) {
        $query = Transaction::query();
        if ($request->start_date) {
            $query->whereDate('created_at', '>=', $request->start_date);
        }
        if ($request->end_date) {
            $query->whereDate('created_at', '<=', $request->end_date);
        }
        $transactions = $query->orderBy('created_at', 'desc')->with('customer','booking')->paginate(10)->withQueryString();
        return Inertia::render('admin/report/transaction', [
            'transactions' => $transactions,
            'filters' => $request->only('start_date', 'end_date'),
        ]);
    }


}
