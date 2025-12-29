<?php

namespace App\Http\Controllers;

use App\Models\Booking;
use App\Models\Package;
use App\Models\User;
use App\Models\Wishlist;
use Illuminate\Http\Request;
use App\AgentHelper;
use App\Jobs\BookingAction;
use App\Jobs\BookingNotification;
use App\Jobs\RefundNotification;
use App\Models\Customer;
use App\Models\Transaction;
use App\Models\UserNotification;
use App\UserHelper;
use Barryvdh\DomPDF\Pdf;
use Illuminate\Support\Facades\App;
use Carbon\Carbon;
use SebastianBergmann\Diff\Diff;
use Illuminate\Support\Str;
use App\Razorpay;
use Spatie\Browsershot\Browsershot;
use App\Models\CoTraveller;
use App\Models\Coupon;

class BookingController extends Controller
{
    //
    use AgentHelper;
    use UserHelper;
    use Razorpay;

    public function booking_check (Request $request) {
        $auth = $this->getAuthenticatedUser();

        if ($auth['error']) {
            return response()->json(['response' => false,'message'  => $auth['message']], 401);
        }

        $customer = $auth['customer'];

        try {
            $request->validate([
                'agent_id'          => 'required|integer|exists:agents,id',
                'sub_agent_id'      => 'nullable|integer|exists:agents,id',
                'booking_type'      => 'nullable|string:10',
                'package_id'        => 'required|integer|exists:packages,id',
                'start_date'        => 'required|date',
                'end_date'          => 'required|date',
                'adult'             => 'required|integer',
                'children'          => 'nullable|integer',
                'amount'            => 'required|numeric|min:1',
                'tax'               => 'required|numeric|min:0',
                'booking_fee'       => 'required|numeric|min:0',
                'coupon_code'       => 'nullable|string',
                'coupon_discount'   => 'nullable|numeric|min:0',
                'final_amount'      => 'required|numeric|min:1',
            ], [
                'amount.required' => 'The package amount is required.',
                'amount.numeric' => 'The package amount must be a valid number.',
                'amount.min' => 'The amount should be greater than 0.',
                'final_amount.required' => 'The final amount is required.',
                'final_amount.numeric' => 'The final amount must be a valid number.',
                'final_amount.min' => 'The final amount should be greater than 0.',
            ]);
            $total_slot = $request->adult + $request->children;
            $package = Package::where(['id'=>$request->package_id])->with('agent.agent_payment_account')->first();

            $package_date_type = $package->date_type;
            if ($package->start_date !='' || $package->start_date!=null) {
                $package_start_date = Carbon::parse($package->start_date);
                $booking_start_date = Carbon::parse($request->start_date);
            }
            $package_end_date = Carbon::parse($package->end_date);
            $booking_end_date = Carbon::parse($request->end_date);



            if ($package_date_type == 0) {
                // Booking dates must match exactly with package dates
                if (!$package_start_date->equalTo($booking_start_date) || !$package_end_date->equalTo($booking_end_date)) {
                    return response()->json([
                        'response' => false,
                        'message' => "Booking dates must match exactly with the package."
                    ], 400);
                }

                $available = $package->seat_slots - $package->booked_slots;
                if ($available < $total_slot) {
                    return response()->json(['response'=>false,'message'=>"Only {$available} seats are available"],200);
                }
            }

                return response()->json(['response'=>true,'message'=>"Go for booking"],200);


        } catch (\Exception $e) {
            return response()->json(['response'=>false,'message'=>$e->getMessage()],500);
        }
    }

    public function booking (Request $request) {
        $auth = $this->getAuthenticatedUser();

        if ($auth['error']) {
            return response()->json(['response' => false,'message'  => $auth['message']], 401);
        }

        $customer = $auth['customer'];

        try {
            $request->validate([
                'agent_id'          => 'required|integer|exists:agents,id',
                'sub_agent_id'      => 'nullable|integer|exists:agents,id',
                'booking_type'      => 'nullable|string:10',
                'package_id'        => 'required|integer|exists:packages,id',
                'start_date'        => 'required|date',
                'end_date'          => 'required|date',
                'adult'             => 'required|integer',
                'children'          => 'nullable|integer',

                'amount'            => 'required|numeric|min:0',
                'coupon_code'       => 'nullable|string',
                'coupon_discount'   => 'nullable|numeric|min:0',
                'tax'               => 'required|numeric|min:0',
                'booking_fee'       => 'required|numeric|min:0',
                'booking_tax'       => 'required|numeric|min:0',
                'agency_received'   => 'nullable|numeric|min:0',
                'final_amount'      => 'required|numeric|min:0',

                'order_id'          =>'required|string',
                'transaction_no'    => 'required|string',
                'signature'         =>'nullable|string',
                'trf_id'            =>'nullable|string',
                'refund_condition'  => 'nullable',
                'refund_amount'     => 'nullable|numeric|min:0'
            ]);
            $total_slot = $request->adult + $request->children;
            $package = Package::where(['id'=>$request->package_id])->first();

            $package_date_type = $package->date_type;
            if ($package->start_date !='' || $package->start_date!=null) {
                $package_start_date = Carbon::parse($package->start_date);
                $booking_start_date = Carbon::parse($request->start_date);
            }
            $package_end_date = Carbon::parse($package->end_date);
            $booking_end_date = Carbon::parse($request->end_date);



            if ($package_date_type == 0) {
                // Booking dates must match exactly with package dates
                if (!$package_start_date->equalTo($booking_start_date) || !$package_end_date->equalTo($booking_end_date)) {
                    return response()->json([
                        'response' => false,
                        'message' => "Booking dates must match exactly with the package."
                    ], 400);
                }

                $available = $package->seat_slots - $package->booked_slots;
                if ($available < $total_slot) {
                    return response()->json(['response'=>false,'message'=>"Only {$total_slot} seats are available"],400);
                }
            }


            $booking = new Booking();
            $booking->customer_id       = $customer->id;
            $booking->agent_id          = $request->agent_id;
            $booking->booking_type      = $request->booking_type;
            $booking->package_id        = $request->package_id;
            $booking->start_date        = $request->start_date;
            $booking->end_date          = $request->end_date;
            $booking->adult             = $request->adult;
            $booking->children          = $request->children;

            $booking->amount            = $request->amount;
            $booking->coupon_code       = $request->coupon_code;
            $booking->coupon_discount   = $request->coupon_discount;
            $booking->tax               = $request->tax;
            $booking->booking_fee       = $request->booking_fee;
            $booking->booking_tax       = $request->booking_tax;
            $booking->agency_received   = $request->agency_received;
            $booking->final_amount      = $request->final_amount;

            $booking->order_id          = $request->order_id;
            $booking->transaction_no    = $request->transaction_no;
            $booking->signature         = $request->signature;
            $booking->trf_id            = $request->trf_id;
            $booking->refund_condition  = $request->refund_condition;
            $booking->refund_amount     = $request->refund_amount;
            $booking->status            = 'pending';
            $booking->save();




            if ($booking) {

                Transaction::Create([
                'customer_id'   => $customer->id,
                'agent_id'      => $request->agent_id,
                'booking_id'    => $booking->id,
                'purpose'       => 'Booking Successfully',
                'amount'        => $request->final_amount
            ]);

                if ($package_date_type == 0) {
                    Package::where(['id'=>$request->package_id])->increment('booked_slots', $total_slot);
                }

                if ($request->coupon_code) {
                    Coupon::where(['id'=>$request->coupon_code])->increment('applied');
                }

                //booking push notification
                dispatch(new BookingNotification($booking->id));


                $query = Booking::where('id', $booking->id)->with('customer', 'agent', 'package', 'co_traveller','package.location_data');
                $booking_data = $query->orderBy('id', 'desc')->get();

            // Transform the collection directly without getCollection()
            $booking_data = $booking_data->map(function ($booking) use ($customer) {
                $isWishlisted = Wishlist::where('customer_id', $customer->id)
                    ->where('package_id', $booking->package_id)
                    ->exists();

                $booking->wishlist = $isWishlisted ? true : false;

                // Calculate average review from the agent's reviews
                if ($booking->agent) {
                    $booking->rating = round($booking->agent->reviews->avg('star'), 1);
                    unset($booking->agent->reviews); //all review list
                }


                $url = 'https://www.fast2sms.com/dev/bulkV2?authorization='.env('sms_auth').'&sender_id='.env('sms_sender_id').'&message=198027&variables_values='.urlencode ($booking->customer->first_name.'|'.$booking->package->name.'|'.$booking->start_date) .'&route=dlt&numbers='. $booking->agent->mobile;
                $ch = curl_init();
                curl_setopt($ch, CURLOPT_RETURNTRANSFER, 1);
                curl_setopt($ch, CURLOPT_URL, $url);
                $res = curl_exec($ch);

                return $booking;
            });

                return response()->json(['response'=>true,'message'=>'New Booking Generated','data'=>$booking_data],200);
            }

        } catch (\Exception $e) {
            return response()->json(['response'=>false,'message'=>$e->getMessage()],500);
        }
    }

    public function booking_list(Request $request)
    {
        try {
            $auth = $this->getAuthenticatedUser();

            if ($auth['error']) {
                return response()->json(['response' => false,'message'  => $auth['message']], 401);
            }

            $customer = $auth['customer'];

            $request->validate([
                'status' => 'nullable|in:upcomming,completed,cancelled'
            ]);

            $status = $request->status;
            $today = now()->toDateString();

            $query = Booking::where('customer_id', $customer->id)->with('customer', 'agent', 'package', 'co_traveller','package.location_data');

            if ($status === 'upcomming') {
                $query->where('start_date', '>=', $today)
                    ->where('status', '!=', 'cancelled')
                    ->where('status', '!=', 'rejected');
            } elseif ($status === 'completed') {
                $query->where('end_date', '<', $today)
                    ->where('status', '!=', 'cancelled')
                    ->where('status', '!=', 'rejected');
            } elseif ($status === 'cancelled') {
                $query->where('status', 'cancelled');
                $query->orwhere('status', 'rejected');
            }

            $bookings = $query->orderBy('id', 'desc')->get();

            // Transform the collection directly without getCollection()
            $bookings = $bookings->map(function ($booking) use ($customer) {
                $isWishlisted = Wishlist::where('customer_id', $customer->id)
                    ->where('package_id', $booking->package_id)
                    ->exists();

                $booking->wishlist = $isWishlisted ? true : false;

                // Calculate average review from the agent's reviews
                if ($booking->agent) {
                    $booking->rating = round($booking->agent->reviews->avg('star'), 1);
                    unset($booking->agent->reviews); //all review list
                }

                return $booking;
            });

            return response()->json([
                'response' => true,
                'message'  => 'Booking List',
                'data'     => $bookings
            ], 200);

        } catch (\Exception $e) {
            return response()->json([
                'response' => false,
                'message'  => $e->getMessage()
            ], 500);
        }
    }

    public function agent_booking_list (Request $request) {
        $agentInfo = $this->getAgentIds();

        if ($agentInfo['error']) {
            return response()->json(['response' => false,'message'  => $agentInfo['message']], 401);
        }

        $agent_id = $agentInfo['agent_id'];
        $sub_agent_id = $agentInfo['sub_agent_id'];
        $agent = $agentInfo['agent'];

        try {
            $request->validate([
                'start_date' => 'nullable|date',
                'end_date' => 'nullable|date'
            ]);

            $query = Booking::where(['agent_id'=>$agent_id])->with('customer','package','co_traveller')->orderBy('id','desc');

            if ($request->filled('start_date') && $request->filled('end_date')) {
                // Filter bookings where travel dates overlap with the requested date range
                // A booking overlaps if: start_date <= request.end_date AND end_date >= request.start_date
                $query->where('start_date', '<=', $request->end_date)
                      ->where('end_date', '>=', $request->start_date);
            }

            $booking = $query->get();

            return response()->json(['response'=>true,'message'=>'Agent Bookings','data'=>$booking],200);

        } catch (\Exception $e) {
            return response()->json(['response'=>false,'message'=>$e->getMessage()],200);
        }
    }

    public function co_traveller_list (Request $request) {
        $agentInfo = $this->getAgentIds();
        if ($agentInfo['error']) {
            return response()->json(['response' => false,'message'  => $agentInfo['message']], 401);
        }
        $agent_id = $agentInfo['agent_id'];
        $sub_agent_id = $agentInfo['sub_agent_id'];
        $agent = $agentInfo['agent'];

        $request->validate([
            'booking_id' =>'required|exists:bookings,id|integer'
        ]);
        $data = CoTraveller::where(['booking_id'=>$request->booking_id])->get();
        return response()->json(['response'=>true,'message'=>'Co Traveller List','data'=>$data],200);
    }

    public function booking_action (Request $request) {
        try {
            $agentInfo = $this->getAgentIds();
            if ($agentInfo['error']) {
                return response()->json(['response' => false,'message'  => $agentInfo['message']], 401);
            }
            $agent_id = $agentInfo['agent_id'];
            $sub_agent_id = $agentInfo['sub_agent_id'];
            $agent = $agentInfo['agent'];

        $request->validate([
            'booking_id' => 'required|exists:bookings,id|integer',
            'action' => 'required|in:accepted,rejected'
        ]);


        // Update booking status
        $booking = Booking::findOrFail($request->booking_id);
        // $booking->update(['status' => $request->action]);
        $booking->status = $request->action;
        if ($request->action == 'accepted') {

            $released = $this->amount_transfer_realease($booking);

            $url = 'https://www.fast2sms.com/dev/bulkV2?authorization='.env('sms_auth').'&sender_id='.env('sms_sender_id').'&message=198027&variables_values='.urlencode ($booking->package->name.'|'.$booking->start_date.'|'.$booking->agent->name) .'&route=dlt&numbers='. $booking->agent->mobile;
                $ch = curl_init();
                curl_setopt($ch, CURLOPT_RETURNTRANSFER, 1);
                curl_setopt($ch, CURLOPT_URL, $url);
                $res = curl_exec($ch);
        }
        if ($request->action == 'rejected') {

            $refund = $this->razorpay_reject_refund($booking);
            $booking->admin_refund_amount = $refund['refund_admin_id'];
            $booking->agent_refund_amount = $refund['refund_trf_id'];

            $booking->refund_condition = "{$agent->name}-Agent-ID Reject The Booking.";
            $booking->refund_amount = $booking->final_amount;

            Transaction::create([
                'customer_id'   => $booking->customer_id,
                'agent_id'      => $agent_id,
                'booking_id'    => $booking->id,
                'purpose'       => $booking->refund_condition,
                'type'          => 'debit',
                'amount'        => $booking->refund_amount
            ]);

        }
        $booking->save();

        // Dispatch the job
        dispatch(new BookingAction($booking->id,$request->action));
        //'accepted', 'rejected'
        return response()->json(['response'=>true,'message'  => "Booking has been {$request->action}.",'data'=>$booking],200);

        } catch (\Exception $e) {
            return response()->json(['response'=>false,'message'=>$e->getMessage()],500);
        }
    }

    public function new_booking_cash (Request $request) {
        $agentInfo = $this->getAgentIds();
        if ($agentInfo['error']) {
            return response()->json(['response' => false,'message'  => $agentInfo['message']], 401);
        }
        $agent_id = $agentInfo['agent_id'];
        $sub_agent_id = $agentInfo['sub_agent_id'];
        $agent = $agentInfo['agent'];

        try {
            $request->validate([
                'name'          => 'required|string:255',
                'booking_type'  => 'nullable|string:10',
                'country_code'  => 'required',
                'mobile'        => 'required',
                'email'         => 'required',
                'package_id'    => 'required|exists:packages,id',
                'start_date'    => 'date',
                'end_date'      => 'date',
                'amount'        => 'required|numeric',
                'adult'         => 'required|numeric|min:0',
                'children'      => 'nullable|numeric|min:0',
                'payment_status'=> 'required|in:full,partisal'
            ]);




            $total_slot = $request->adult + $request->children;
            $package = Package::where(['id'=>$request->package_id])->first();

            $package_date_type = $package->date_type;
            if ($package->start_date !='' || $package->start_date!=null) {
                $package_start_date = Carbon::parse($package->start_date);
                $booking_start_date = Carbon::parse($request->start_date);
            }
            $package_end_date = Carbon::parse($package->end_date);
            $booking_end_date = Carbon::parse($request->end_date);
            if ($package->date_type == 0) {

                // Booking dates must match exactly with package dates
                if (!$package_start_date->equalTo($booking_start_date) || !$package_end_date->equalTo($booking_end_date)) {
                    return response()->json([
                        'response' => false,
                        'message' => "Booking dates must match exactly with the package."
                    ], 400);
                }


                $available = $package->seat_slots - $package->booked_slots;
                if ($available < $total_slot) {
                    return response()->json(['response'=>false,'message'=>"Only {$total_slot} seats are available"],400);
                }
            }

            $user = User::where(['mobile'=>$request->mobile])->first();
            if (!$user) {
                $user = User::create([
                    'country_code'  => $request->country_code,
                    'mobile'        => $request->mobile,
                    'user_type'     => 'customer',
                    'last_login_as' => 'customer'
                ]);
            }
            $customer = Customer::where(['mobile'=>$request->mobile])->first();
            if (!$customer) {
                $customer = Customer::create([
                    'user_id'       => $user->id,
                    'country_code'  => $request->country_code,
                    'mobile'        => $request->mobile,
                    'first_name'    => $request->name
                ]);
            }
            $booking = Booking::create([
                'customer_id'       => $customer->id,
                'agent_id'          => $agent_id,
                'sub_agent_id'      => $sub_agent_id,
                'booking_type'      => $request->booking_type,
                'package_id'        => $request->package_id,
                'start_date'        => $request->start_date,
                'end_date'          => $request->end_date,
                'adult'             => $request->adult,
                'children'          => $request->children,
                'amount'            => $request->amount,
                'coupon_code'       => $request->coupon_code ?? null,
                'coupon_discount'   => $request->coupon_discount ?? 0,
                'final_amount'      => $request->amount ?? 0,
                'transaction_no'    => $request->transaction_no ?? null,
                'refund_condition'  => $request->refund_condition ?? null,
                'refund_amount'     => $request->refund_amount ?? 0,
                'payment_status'    => $request->payment_status,
                'paid_amount'       => $request->final_amount,
                'status'            => 'accepted',
            ]);

            Transaction::Create([
                'customer_id'   => $customer->id,
                'agent_id'      => $agent_id,
                'booking_id'    => $booking->id,
                'purpose'       => 'Booking Successfully',
                'type'          => 'credit',
                'amount'        => $request->amount
            ]);

            if ($booking) {

                Package::where(['id'=>$request->package_id])->increment('booked_slots', $total_slot);

                dispatch(new BookingNotification($booking->id));
                return response()->json(['response'=>true,'message'=>'New Booking Generated','data'=>$booking],200);
            }

            return response()->json(['response'=>true,'message'=>'Booking Successfully','data'=>$booking],201);

        } catch (\Exception $e) {
            return response()->json(['response'=>false,'message'=>$e->getMessage()],500);
        }
    }

    public function agent_transactions (Request $request) {
        try {
            $agentInfo = $this->getAgentIds();
            if ($agentInfo['error']) {
                return response()->json(['response' => false,'message'  => $agentInfo['message']], 401);
            }
            $agent_id = $agentInfo['agent_id'];
            $sub_agent_id = $agentInfo['sub_agent_id'];
            $agent = $agentInfo['agent'];

            $request->validate([
                'start_date' => 'nullable|date',
                'end_date' => 'nullable|date'
            ]);


            $query = Transaction::where(['agent_id'=>$agent_id])->orderBy('id','desc')
            ->with('customer',
            'booking:id,id,package_id', // only load ID and package_id from bookings
            'booking.package:id,id,location_id', // only load ID and location_id from packages
            'booking.package.location:id,name' // only load required fields from location
            );

            if ($request->filled('start_date') && $request->filled('end_date')) {
                $query->whereBetween('created_at',[$request->start_date, $request->end_date]);
            }


        $transaction = $query->paginate();
            return response()->json(['response'=>true,'message'=>'Agent Transactions','data'=>$transaction],200);

        } catch (\Exception $e) {
            return response()->json(['response'=>false,'message'=>$e->getMessage()],500);
        }
    }

    public function refund_amount_get (Request $request) {
        try {

            $request->validate([
                'booking_id' => 'required|exists:bookings,id|integer',
            ]);

            $today = Carbon::today(); // Current date

            $booking = Booking::where(['id'=>$request->booking_id])->with(['customer','agent','package'])->first();
            $user_id        = $booking->user_id;
            $agent_id       = $booking->agent_id;
            $start_date     = Carbon::parse($booking->start_date); // Convert to Carbon instance
            $end_date       = Carbon::parse($booking->end_date);
            $final_amount   = $booking->final_amount;
            $booking_fee   = $booking->booking_fee;
            $booking_tax   = $booking->booking_tax;
            $agency_received = $booking->agency_received;
            $refund_rules   = $booking->package->refund;

            $platformfee = $booking_fee + $booking_tax;
            $refundAmount_init = $final_amount - $platformfee;

            // Calculate difference in days
            $dayDifference = $today->diffInDays($start_date);
            // dd($dayDifference);

            // Find the matching refund percentage
            $refundPercentage = 0; // Default case

            foreach ($refund_rules as $rule) {
                // dd((int)$dayDifference);
                if ((int)$dayDifference >= (int) $rule['condition']) {
                    $refundPercentage = $rule['refund'];
                    $refundPercentage = (int) str_replace('%', '', $rule['refund']); // Convert "50%" -> 50
                    break; // Stop at the first matching rule
                }
            }

            // Calculate refund amount
            $refundAmountPlatform = ($refundPercentage / 100) * $platformfee;
            $refundAmountAgent = ($refundPercentage / 100) * $agency_received;

            $refundAmount = round($refundAmountPlatform + $refundAmountAgent);
            $deduct_razorpayfee_1 = $final_amount * 2/100;
            $deduct_razorpayfee_2 = $deduct_razorpayfee_1 * 18/100;
            $deduct_razorpayfee = $deduct_razorpayfee_1 + $deduct_razorpayfee_2;
            $refundAmount = $refundAmount - $deduct_razorpayfee;
            $refundAmount = round($refundAmount);

            return response()->json([
                'response' => true,
                'message'  => 'Refund amount calculated successfully.',
                'days_until_start' => $dayDifference,
                'refund_percentage' => $refundPercentage,
                'refund_amount' => $refundAmount,
            ], 200);

        } catch (\Exception $e) {
            return response()->json(['response'=>false,'message'=>$e->getMessage()],500);
        }
    }

    public function refund (Request $request) {
        try {
            $auth = $this->getAuthenticatedUser();

            if ($auth['error']) {
                return response()->json(['response' => false,'message'  => $auth['message']], 401);
            }

            $customer = $auth['customer'];

            $request->validate([
                'booking_id' => 'required|exists:bookings,id|integer',
                'refund_condition' => 'required',
                'refund_amount' => 'required'
            ]);




            $booking = Booking::where(['id'=>$request->booking_id])->with('package','customer','agent')->first();
            $booking->refund_condition = "{$customer->name} create the refund cause : ".$request->refund_cause;
            $booking->refund_amount = $request->refund_amount;
            $booking->status = 'cancelled';
            if ($request->refund_amount >0) {
                $refund = $this->razorpay_refund($booking,$request);
                $refund_admin_id = $refund['refund_admin_id'];
                $refund_trf_id = $refund['refund_trf_id'];
                // dd($refund);
                $booking['admin_refund_amount'] = $refund_admin_id;
                $booking['agent_refund_amount'] = $refund_trf_id;

            }
            $booking->save();

            Transaction::create([
                'customer_id'   => $customer->id,
                'agent_id'      => $booking->agent->id,
                'booking_id'    => $booking->id,
                'purpose'       => $booking->refund_condition,
                'type'          => 'debit',
                'amount'        => $booking->refund_amount
            ]);

            /************ Customer ***************/
            $url = 'https://www.fast2sms.com/dev/bulkV2?authorization='.env('sms_auth').'&sender_id='.env('sms_sender_id').'&message=198028&variables_values='.urlencode ($booking->agent->name.'|'.$booking->package->name.'|'.$booking->package->location) .'&route=dlt&numbers='. $booking->customer->mobile;
            $ch = curl_init();
                curl_setopt($ch, CURLOPT_RETURNTRANSFER, 1);
                curl_setopt($ch, CURLOPT_URL, $url);
                $res = curl_exec($ch);

            /************ Agent ***************/
            $url = 'https://www.fast2sms.com/dev/bulkV2?authorization='.env('sms_auth').'&sender_id='.env('sms_sender_id').'&message=198026&variables_values='.urlencode ($booking->package->name.'|'.$booking->package->location.'|'.$booking->customer->first_name) .'&route=dlt&numbers='. $booking->agent->mobile;
            $ch = curl_init();
                curl_setopt($ch, CURLOPT_RETURNTRANSFER, 1);
                curl_setopt($ch, CURLOPT_URL, $url);
                $res = curl_exec($ch);


            //refund push notification
            dispatch (new RefundNotification($booking->id));

            return response()->json(['response'=>true,'message'=>'Booking Cancelled with Refund successfull','data'=>$booking],200);

        } catch (\Exception $e) {
            return response()->json(['response'=>false,'message'=>$e->getMessage()]);
        }
    }


    //invoice
    public function view_invoice($booking_id)
    {
        try {
            $booking = Booking::with(['customer', 'package', 'agent'])
                ->findOrFail($booking_id);

            $data = [
                'booking' => $booking,
                'invoice_no' => 'INV-' . str_pad($booking->id, 6, '0', STR_PAD_LEFT),
                'invoice_date' => date('d M Y', strtotime($booking->created_at)),
                'company_details' => [
                    'name' => $booking->agent->name ?? 'N/A',
                    'address' => $booking->agent->address ?? 'N/A',
                    'phone' => $booking->agent->mobile ?? 'N/A',
                    'email' => $booking->agent->email ?? 'N/A',
                    'gst' => 'N/A'
                ]
            ];

            return view('invoice', $data);

        } catch (\Exception $e) {
            abort(404);
        }
    }

    public function download_invoice($booking_id)
    {
        try {
            $booking = Booking::with(['customer', 'package', 'agent'])
                ->findOrFail($booking_id);
            // dd($booking);
            $data = [
                'booking' => $booking,
                'invoice_no' => 'INV-' . str_pad($booking->id, 6, '0', STR_PAD_LEFT),
                'invoice_date' => date('d M Y', strtotime($booking->created_at)),
                'company_details' => [
                    'name' => $booking->agent->name ?? 'N/A',
                    'address' => $booking->agent->address ?? 'N/A',
                    'phone' => $booking->agent->mobile ?? 'N/A',
                    'email' => $booking->agent->email ?? 'N/A',
                    'gst' => 'N/A'
                ]
            ];

            // Fix: Create PDF instance using dependency injection
        // $pdf = app('dompdf.wrapper');
        // $pdf->loadView('invoice-pdf', $data);
        // return $pdf->download('invoice-'.$booking->transaction_no.'.pdf');

        return \Barryvdh\DomPDF\Facade\Pdf::loadView('invoice', $data)
            ->download('invoice-' . $booking->id . '.pdf');

        } catch (\Exception $e) {
            abort(404);
        }
    }

}
