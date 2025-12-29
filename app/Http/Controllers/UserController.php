<?php

namespace App\Http\Controllers;

use App\Jobs\QuotesLeadAssigned;
use App\Models\Agent;
use App\Models\Booking;
use App\Models\CoTraveller;
use App\Models\Coupon;
use App\Models\QuotesLead;
use App\Models\RecentView;
use App\Models\RequestQuote;
use App\Models\Review;
use App\Models\Wishlist;
use Illuminate\Http\Request;
use App\AgentHelper;
use App\Models\Message;
use App\Models\Transaction;
use App\Models\UserNotification;
use App\UserHelper;
use Carbon\Carbon;
use Exception;
use Psy\Readline\Transient;
use Ramsey\Uuid\Uuid;
use Illuminate\Support\Str;
use App\AgoraToken;
use App\Firebase_notification_trait;
use Illuminate\Support\Facades\Log;
use Razorpay\Api\Api;
use Illuminate\Support\Facades\Http;
use App\Razorpay;

class UserController extends Controller
{
    //
    use AgentHelper;
    use UserHelper;
    use AgoraToken;
    use Firebase_notification_trait;
    use Razorpay;

    public function coupon () {
        $auth = $this->getAuthenticatedUser();

        if ($auth['error']) {
            return response()->json(['response' => false,'message'  => $auth['message']], 401);
        }

        $customer = $auth['customer'];
        $today = Carbon::today()->toDateString();

        $booking = Booking::where(['customer_id'=>$customer->id])->count();
        if ($booking==0) {
            $coupon = Coupon::where(['status'=>'Active','user_type'=>'new_user'])
                ->where('available_for','>','applied')
                ->where('sdate', '<=', $today)
                ->where('edate', '>=', $today)
                ->where('status','Active')
                ->first();
        } else {
            $coupon = Coupon::where(['status'=>'Active','user_type'=>'all_user'])
                ->where('available_for','>','applied')
                ->where('sdate', '<=', $today)
                ->where('edate', '>=', $today)
                ->where('status','Active')
                ->first();
        }

        // $coupon = Coupon::all();
        return response()->json(['response'=>true,'message'=>'Coupon All','data'=>$coupon],200);
    }

    public function location_coupon (Request $request) {
        try {
            $auth = $this->getAuthenticatedUser();

            if ($auth['error']) {
                return response()->json(['response' => false,'message'  => $auth['message']], 401);
            }

            $user = $auth['customer'];

            $request->validate([
                'location' => 'required'
            ]);

            $coupon = Coupon::where(['location'=>$request->location])->get();
            return response()->json(['response'=>true,'message'=>'Coupon Location Wise','data'=>$coupon],200);

        } catch (\Exception $e) {
            return response()->json(['response'=>false,'message'=>$e->getMessage()],500);
        }
    }

    public function review_submit (Request $request) {
        try {
            $auth = $this->getAuthenticatedUser();

            if ($auth['error']) {
                return response()->json(['response' => false,'message'  => $auth['message']], 401);
            }

            $customer = $auth['customer'];

            $request->validate([
                'agent_id' => 'required|exists:agents,id',
                'package_id' => 'required|exists:packages,id',
                'star' => 'required',
                'message' => 'nullable'
            ]);

            $review = new Review();
            $review->customer_id    = $customer->id;
            $review->agent_id       = $request->agent_id;
            $review->package_id     = $request->package_id;
            $review->star           = $request->star;
            $review->message        = $request->message;
            $review->save();

            return response()->json(['response'=>true,'message'=>'Review Submit','review'=>$review],200);

        } catch (\Exception $e) {
            return response()->json(['response'=>false,'message'=>$e->getMessage()],500);
        }
    }

    public function agent_review(Request $request) {
        $auth = $this->getAuthenticatedUser();

        if ($auth['error']) {
            return response()->json(['response' => false,'message'  => $auth['message']], 401);
        }

        $customer = $auth['customer'];

        try {
            $request->validate([
                'agent_id' => 'required|exists:agents,id' // Ensure agent exists
            ]);

            $agent_id = $request->agent_id;

            // Paginate reviews for the agent
            $reviews = Review::where('agent_id', $agent_id)
                             ->with('customer') // Limit user info fields
                             ->paginate(10);

            // Calculate rating data
            $average_rating = Review::where('agent_id', $agent_id)->avg('star');
            $total_reviews  = Review::where('agent_id', $agent_id)->count();

            // Rating breakdown
            $excellent_count = Review::where('agent_id', $agent_id)->where('star', 5)->count();
            $good_count      = Review::where('agent_id', $agent_id)->where('star', 4)->count();
            $average_count   = Review::where('agent_id', $agent_id)->where('star', 3)->count();
            $poor_count      = Review::where('agent_id', $agent_id)->whereIn('star', [1, 2])->count();

            // Fetch agent details (optional)
            $agent = Agent::find($agent_id);

            if (!$agent) {
                return response()->json([
                    'response' => false,
                    'message'  => 'Agent not found'
                ], 404);
            }

            return response()->json([
                'response'         => true,
                'message'          => 'Agent Review',
                'agent_details'    => $agent,
                'average_rating'   => round($average_rating, 2),
                'total_reviews'    => $total_reviews,
                'rating_breakdown' => [
                    'excellent' => $excellent_count,
                    'good'      => $good_count,
                    'average'   => $average_count,
                    'poor'      => $poor_count,
                ],
                'reviews' => $reviews
            ], 200);

        } catch (\Exception $e) {
            return response()->json([
                'response' => false,
                'message'  => $e->getMessage()
            ], 500);
        }
    }

    public function package_review (Request $request) {
        try {
            $request->validate([
                'package_id' => 'required|exists:packages,id'
            ]);

            $reviews = Review::where(['package_id'=>$request->package_id])->with('customer')->paginate();
            return response()->json(['response'=>true,'message'=>'Data','data'=>$reviews],200);

        } catch (Exception $e) {
            return response()->json(['response'=>false,'message'=>$e->getMessage()],500);
        }
    }


    public function wishlist_create (Request $request) {
        try {
            $auth = $this->getAuthenticatedUser();

            if ($auth['error']) {
                return response()->json(['response' => false,'message'  => $auth['message']], 401);
            }

            $customer = $auth['customer'];

            $request->validate([
                'package_id' => 'required|integer|exists:packages,id'
            ]);
            $wishlist = Wishlist::where(['customer_id'=>$customer->id,'package_id'=>$request->package_id])->first();
            if ($wishlist) {
                $wishlist->delete();
                $m = 'Wishlist Deleted';
            } else {
                Wishlist::create(['customer_id'=>$customer->id,'package_id'=>$request->package_id]);
                $m = 'Wishlist Added';
            }
            return response()->json(['response'=>true,'message'=>$m],201);

        } catch (\Exception $e) {
            return response()->json(['response'=>false,'message'=>$e->getMessage()],500);
        }
    }

    public function wishlist () {
        $auth = $this->getAuthenticatedUser();

        if ($auth['error']) {
            return response()->json(['response' => false,'message'  => $auth['message']], 401);
        }

        $customer = $auth['customer'];

        $wishlist = Wishlist::where(['customer_id'=>$customer->id])
            ->with([
                'package',
                'package.agent',
                'package.reviews' => function($query) {
                    $query->select('id', 'package_id', 'star', 'message');
                }
            ])
            ->get();

        $wishlist->transform(function ($item) {
            if ($item->package) {
                // Calculate package rating
                if ($item->package->reviews && $item->package->reviews->count() > 0) {
                    $item->package->rating = round($item->package->reviews->avg('star'), 1);
                    $item->package->total_reviews = $item->package->reviews->count();
                } else {
                    $item->package->rating = 0;
                    $item->package->total_reviews = 0;
                }

                // Calculate agent rating if agent exists
                if ($item->package->agent) {
                    $agentRating = Review::where('agent_id', $item->package->agent->id)->avg('star');
                    $item->package->agent->rating = $agentRating ? round($agentRating, 1) : 0;
                    // Remove unnecessary review data
                    unset($item->package->agent->reviews);
                }
            }

            // Remove detailed review data after calculating averages
            unset($item->package->reviews);

            return $item;
        });

        return response()->json([
            'response' => true,
            'message' => 'Wishlist',
            'data' => $wishlist
        ]);
    }

    public function request_quotes_submit (Request $request) {
        try {
            $auth = $this->getAuthenticatedUser();

            if ($auth['error']) {
                return response()->json(['response' => false,'message'  => $auth['message']], 401);
            }

            $customer = $auth['customer'];

            $request->validate([
                'location_id' => 'required|integer|exists:locations,id',
                'location' => 'required|string:255|exists:locations,name',
                'sdate'    => 'required|date',
                'edate'    => 'required|date',
                'adults'   => 'required|integer',
                'kids'     => 'nullable|integer'
            ]);

            $valition_break = RequestQuote::where(['customer_id'=>$customer->id,'sdate'=>$request->sdate,'location_id'=>$request->location_id])->count();
            if ($valition_break>0) {
                return response()->json(['response'=>false,'message'=>'You have already requested for the quotes for this date'],400);
            }

            $request_quoute = RequestQuote::create([
                'customer_id'   => $customer->id,
                'location_id'   => $request->location_id,
                'location'      => $request->location,
                'sdate'         => $request->sdate,
                'edate'         => $request->edate,
                'edults'        => $request->adults,
                'kids'          => $request->kids
            ]);

            dispatch(new QuotesLeadAssigned($request_quoute->id));
            return response()->json(['response'=>true,'message'=>'Request for the Quotes Send Seuccessfully'],200);

        } catch (\Exception $e) {
            return response()->json(['response'=>false,'message'=>$e->getMessage()],500);
        }
    }

    public function request_quotes_mine (Request $request) {
        $auth = $this->getAuthenticatedUser();

        if ($auth['error']) {
            return response()->json(['response' => false,'message'  => $auth['message']], 401);
        }

        $customer = $auth['customer'];

        $data = RequestQuote::orderBy('id','desc')->where(['customer_id'=>$customer->id])->with('location_data')->paginate();
        return response()->json(['response'=>true,'message'=>'Request Quotes','data'=>$data],200);
    }

    public function suggested_quotes (Request $request) {
        $auth = $this->getAuthenticatedUser();

        if ($auth['error']) {
            return response()->json(['response' => false,'message'  => $auth['message']], 401);
        }

        $customer = $auth['customer'];
        $request->validate([
            'request_quotes_id' =>'required|integer|exists:request_quotes,id'
        ]);

        $data = RequestQuote::where(['id'=>$request->request_quotes_id])
            ->with(['request_quotes_lead' => function($query) {
                $query->with(['agent' => function($q) {
                    $q->with('reviews');
                }, 'package']);
            }])
            ->first();

        if (!$data) {
            return response()->json(['response'=>false,'message'=>'No quotes found','data'=>null],404);
        }

        // Transform the data to include ratings
        if ($data->request_quotes_lead) {
            foreach ($data->request_quotes_lead as $lead) {
                if ($lead->agent && $lead->agent->reviews) {
                    $lead->agent->rating = round($lead->agent->reviews->avg('star'), 1);
                    unset($lead->agent->reviews);
                }
            }
        }

        return response()->json([
            'response' => true,
            'message' => 'Suggested Quotes',
            'data' => $data
        ], 200);
    }


    public function recent_viewed () {
        $auth = $this->getAuthenticatedUser();

        if ($auth['error']) {
            return response()->json(['response' => false,'message'  => $auth['message']], 401);
        }

        $customer = $auth['customer'];

        $data = $data = RecentView::where('customer_id', $customer->id)
                ->with('package')
                ->orderBy('created_at', 'desc')
                ->get()
                ->unique('package_id')
                ->take(10)
                ->values(); // Reset array keys
        return response()->json(['response'=>true,'message'=>'Recently viewed Packages','data'=>$data],200);
    }

    public function co_traveller_add (Request $request) {
        $auth = $this->getAuthenticatedUser();

        if ($auth['error']) {
            return response()->json(['response' => false,'message'  => $auth['message']], 401);
        }

        $customer = $auth['customer'];

        try {
            $request->validate([
                'booking_id' => 'required|exists:bookings,id|integer',
                'name' => 'required|string:255',
                'country_code' => 'nullable|string:255',
                'phone_no' => 'required|string:15'
            ]);

            $booking = Booking::where(['id'=>$request->booking_id])->first();
            $adult = $booking->adult;
            $children = $booking->children;
            $total = $adult + $children;
            $count = CoTraveller::where(['booking_id'=>$request->booking_id])->count();

            if ($total>$count) {
                $data = CoTraveller::create(['customer_id'=>$customer->id,'booking_id'=>$request->booking_id,'name'=>$request->name,'country_code'=>$request->country_code,'phone_no'=>$request->phone_no]);
                return response()->json(['response'=>true,'message'=>'Co-Traveller Added Successfully','data'=>$data],200);
            } else {
                return response()->json(['response'=>false,'message'=>'Your Co-Traveller Slot Full'],200);
            }

        }  catch (\Exception $e) {
            return response()->json(['response'=>false,'message'=>$e->getMessage()],500);
        }
    }

    public function co_traveller_list (Request $request) {
        $auth = $this->getAuthenticatedUser();
        if ($auth['error']) {
            return response()->json(['response' => false,'message'  => $auth['message']], 401);
        }
        $customer = $auth['customer'];
        $request->validate([
            'booking_id' =>'required|exists:bookings,id|integer'
        ]);
        $data = CoTraveller::where(['booking_id'=>$request->booking_id,'customer_id'=>$customer->id])->get();
        return response()->json(['response'=>true,'message'=>'Co Traveller List','data'=>$data],200);
    }

    public function co_traveller_delete (Request $request) {
        $auth = $this->getAuthenticatedUser();
        if ($auth['error']) {
            return response()->json(['response' => false,'message'  => $auth['message']], 401);
        }
        $customer = $auth['customer'];
        $request->validate([
            'id' =>'required|exists:co_travellers,id|integer'
        ]);
        $data = CoTraveller::where(['id'=>$request->id,'customer_id'=>$customer->id])->delete();
        return response()->json(['response'=>true,'message'=>'Co Traveller Deleted','data'=>$data],200);
    }

    public function co_traveller_booking () {
        $auth = $this->getAuthenticatedUser();

        if ($auth['error']) {
            return response()->json(['response' => false,'message'  => $auth['message']], 401);
        }

        $customer = $auth['customer'];

        $mobile = $customer->mobile;
        $data = CoTraveller::where('phone_no',$mobile)->with('booking','booking.package','booking.agent')->paginate();
        return response()->json(['response'=>false,'message'=>'Co Traveller Bookings','data'=>$data],200);
    }

    public function user_notification (Request $request) {
        try {
            $auth = $this->getAuthenticatedUser();
            if ($auth['error']) {
                return response()->json(['response' => false,'message'  => $auth['message']], 401);
            }
            $user = $auth['customer'];

            $data = UserNotification::where(['customer_id'=>$user->id])->orderBy('id','desc')->limit(30)->get();
            return response()->json(['response'=>true,'message'=>'User Notification','data'=>$data],200);
        } catch (\Exception $e) {
            return response()->json(['response'=>false,'message'=>$e->getMessage()],500);
        }
    }

    public function user_transaction (Request $request) {
        try {
            $auth = $this->getAuthenticatedUser();
            if ($auth['error']) {
                return response()->json(['response' => false,'message'  => $auth['message']], 401);
            }
            $customer = $auth['customer'];

            $data = Transaction::where(['customer_id'=>$customer->id])->with('agent')->orderBy('id','desc')->paginate();
            return response()->json(['response'=>true,'message'=>'User Notification','data'=>$data],200);

        } catch (\Exception $e) {
            return response()->json(['response'=>false,'message'=>$e->getMessage()],500);
        }
    }

    public function customer_message(Request $request)
    {
        $response = [];
        $auth = $this->getAuthenticatedUser();
        if ($auth['error']) {
            return response()->json(['response' => false, 'message' => $auth['message']], 401);
        }
        $customer = $auth['customer'];

        try {
            $request->validate([
                'agent_id'      => 'required|exists:agents,id|integer',
                'last_message'  => 'nullable|string:255'
            ]);

            $message = Message::where(['customer_id' => $customer->id, 'agent_id' => $request->agent_id])
                            ->orderBy('id', 'desc')
                            ->with('agent', 'customer')
                            ->first();

            if (!$message) {
                $uuid = Str::uuid()->toString();
                // No record exists, create a new one
                $data = $this->generateAgoraToken($uuid);

                $message = new Message();
                $message->customer_id      = $customer->id;
                $message->agent_id         = $request->agent_id;
                $message->last_message     = $request->last_message ?? null;
                $message->uuid             = $data['uuid'];
                $message->agora_channel_id = $data['channel_id'];
                $message->agora_token      = $data['token'];
                $message->expires_at       = $data['expires_at'];
            } else {
                // Token exists, check if it's expired
                if ($message->expires_at==null || ($message->expires_at && now()->timestamp > $message->expires_at)) {
                    $uuid = $message->uuid;
                    // Token expired — regenerate
                    $data = $this->generateAgoraToken($uuid);
                    $message->agora_channel_id = $data['channel_id'];
                    $message->agora_token      = $data['token'];
                    $message->expires_at       = $data['expires_at'];
                }

                // Update last_message if sent
                if (!empty($request->last_message)) {
                    $message->last_message = $request->last_message;
                }
            }

            $message->updated_at = now(); // Force update
            $message->save();

            return response()->json([
                'response' => true,
                'message'  => 'Message Data',
                'data'     => $message->fresh(['customer', 'agent'])
            ], 200);

        } catch (\Exception $e) {
            return response()->json([
                'response' => false,
                'message'  => $e->getMessage()
            ], 500);
        }
    }


    public function message_list (Request $request) {
        $auth = $this->getAuthenticatedUser();
        if ($auth['error']) {
            return response()->json(['response' => false,'message'  => $auth['message']], 401);
        }
        $customer = $auth['customer'];
        // dd($customer->id);
        $data = Message::where(['customer_id'=>$customer->id])->with('customer','agent')->orderBy('updated_at','desc')->paginate();
        return response()->json(['response'=>true,'message'=>'User Notification','data'=>$data],200);

    }

    public function conversation_switch (Request $request) {
        //
        $auth = $this->getAuthenticatedUser();
        if ($auth['error']) {
            return response()->json(['response' => false,'message'  => $auth['message']], 401);
        }
        $customer = $auth['customer'];
        try {
            $request->validate([
               'agent_id' =>'required|integer|exists:agents,id',
               'flag' =>'required|string:255'
            ]);
            $agent = Agent::find($request->agent_id);
            $title = __('notification.conversation_switch.title');
            $body = __('notification.conversation_switch.body',[
                'name' => $customer->first_name,
                'conversation' => $request->flag
            ]);


            $this->switch_conversation_notification($title,$body,$agent->fcm,$request->flag,$customer->id);
            return response()->json(['response'=>true,'message'=>'Conversation switched successfully.'],200);

        } catch (\Exception $e) {
            return response()->json(['response'=>false,'message'=>$e->getMessage()],500);
        }
    }


    public function message_send (Request $request) {
        $auth = $this->getAuthenticatedUser();
        if ($auth['error']) {
            return response()->json(['response' => false,'message'  => $auth['message']], 401);
        }
        $customer = $auth['customer'];

        try {
            $request->validate([
               'agent_id' =>'required|integer|exists:agents,id'
            ]);
            $agent = Agent::where('id',$request->agent_id)->first();
            $title = __('notification.message_send.title');
            $body = __('notification.message_send.body',[
                'name' => $customer->first_name,
            ]);

            $this->send_message_notification($title,$body,$agent->fcm,$request->flag,$customer->id);
            return response()->json(['response'=>true,'message'=>'Message sent successfully.'],200);
        } catch (\Exception $e) {
            return response()->json(['response'=>false,'message'=>$e->getMessage()],500);
        }
    }


    public function conversation_cancel (Request $request) {
        $auth = $this->getAuthenticatedUser();
        if ($auth['error']) {
            return response()->json(['response' => false,'message'  => $auth['message']], 401);
        }
        $customer = $auth['customer'];
        try {
            $request->validate([
               'agent_id' =>'required|integer|exists:agents,id',
               'flag' =>'required|string:255'
            ]);
            $agent = Agent::where('id',$request->agent_id)->first();
            $title = __('notification.conversation_switch.title');
            $body = __('notification.conversation_switch.body',[
                'name' => $agent->name,
                'conversation' => $request->flag
            ]);

            $this->cancel_conversation_notification($title,$body,$agent->fcm,$request->flag,$request->screen);
            return response()->json(['response'=>true,'message'=>'Conversation canceled successfully.'],200);

        } catch (\Exception $e) {
            return response()->json(['response'=>false,'message'=>$e->getMessage()],500);
        }
    }

    public function razorpay_order_create (Request $request) {
        $auth = $this->getAuthenticatedUser();
        if ($auth['error']) {
            return response()->json(['response' => false,'message'  => $auth['message']], 401);
        }
        $customer = $auth['customer'];

        $key = env('RAZORPAY_KEY_ID');
        $secret = env('RAZORPAY_KEY_SECRET');

        try {
            // Optional: validate input
            $request->validate([
                'agent_id' =>'required|integer|exists:agents,id',
                'amount' => 'required',
                'tax' =>'required',
                'booking_tax' => 'required',
                'booking_charge' =>'required',
                'currency' =>'nullable',
            ]);

            // Convert amounts from rupees to paise (Razorpay expects amounts in paise)
            $amount = (float)$request->amount;
            $booking_charge = (float)$request->booking_charge;
            $booking_tax = (float)$request->booking_tax;

            // Calculate transfer amount
            $platform = $booking_charge + $booking_tax;
            $transfer_amount = $amount - $platform;

            // Convert to paise (multiply by 100)
            $amount_paise = (int)round($amount * 100);
            $transfer_amount_paise = (int)round($transfer_amount * 100);

            // Razorpay minimum amount is ₹1 (100 paise)
            if ($amount_paise < 100) {
                return response()->json([
                    'success' => false,
                    'message' => 'Order amount must be at least ₹1.'
                ], 400);
            }

            // Ensure transfer amount is not negative
            if ($transfer_amount_paise < 0) {
                $transfer_amount_paise = 0;
            }

            $agent = Agent::where('id',$request->agent_id)->with('agent_payment_account')->first();
            $razorpayAccountId = $agent->agent_payment_account->razorpayAccountId;

            $response = $this->razorpay_order_create($request, $amount_paise, $razorpayAccountId, $transfer_amount_paise, $agent);

            if ($response->successful()) {
                return response()->json([
                    'success' => true,
                    'order' => $response->json()
                ],$response->status());
            } else {
                $errorResponse = $response->json();
                $errorMessage = $errorResponse['error']['description'] ?? 'Payment gateway error occurred.';

                // Handle specific Razorpay error messages
                if (isset($errorResponse['error']['description']) &&
                    stripos($errorResponse['error']['description'], 'minimum amount') !== false) {
                    $errorMessage = 'Order amount must be at least ₹1. Please check your booking amount.';
                }

                return response()->json([
                    'success' => false,
                    'message' => $errorMessage,
                    'error' => $errorResponse
                ], $response->status());
            }
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => $e->getMessage()
            ], 500);
        }


    }

}
