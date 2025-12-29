<?php

namespace App\Http\Controllers;

use App\Models\Agent;
use App\Models\AgentsUserType;
use App\Models\Package;
use App\Models\QuotesLead;
use App\Models\Review;
use App\Models\UserType;
use App\Models\Wishlist;
use Illuminate\Http\Request;
use App\AgentHelper;
use App\Jobs\SendQuotesNotification;
use App\Models\AgentNotification;
use App\Models\Booking;
use App\Models\Message;
use App\Models\RequestQuote;
use App\Models\Transaction;
use App\Models\User;
use App\Models\PaymentAccount;
use App\UserHelper;
use Illuminate\Support\Carbon;
use App\Models\Customer;
use App\Firebase_notification_trait;
use Illuminate\Support\Facades\Log;
use App\Razorpay;
use Illuminate\Support\Facades\Http;
use Psy\Readline\Transient;
use Ramsey\Uuid\Uuid;
use Illuminate\Support\Str;
use App\AgoraToken;
use Razorpay\Api\Api;

class AgentController extends Controller
{
    //
    use AgentHelper;
    use UserHelper;
    use AgoraToken;
    use Firebase_notification_trait;
    use Razorpay;

    public function dashboard () {

        try {
            $agentInfo = $this->getAgentIds();

            if ($agentInfo['error']) {
                return response()->json(['response' => false,'message'  => $agentInfo['message']], 401);
            }

            $agent_id = $agentInfo['agent_id'];
            $sub_agent_id = $agentInfo['sub_agent_id'];
            $agent = $agentInfo['agent'];

            $credit = Transaction::where(['agent_id'=>$agent_id,'type'=>'credit'])->sum('amount') ?? 0;
            $debit = Transaction::where(['agent_id'=>$agent_id,'type'=>'debit'])->sum('amount') ?? 0;
            $totalEarning = ($credit ?? 0) - ($debit ?? 0);
            $data['total_earnning'] = round($totalEarning, 2);

            $today = Carbon::now()->toDateString();
            $data['total'] = Booking::where(['agent_id'=>$agent_id,'status'=>'accepted'])->count() ?? 0;
            $data['upcomming'] = Booking::whereDate('start_date','>=',$today)->where(['agent_id'=>$agent_id,'status'=>'accepted'])->count() ?? 0;
            $data['completed'] = Booking::whereDate('end_date','<=',$today)->where(['agent_id'=>$agent_id,'status'=>'accepted'])->count() ?? 0;

            return response()->json(['response'=>true,'message'=>'Dashboard','data'=>$data],200);

        } catch (\Exception $e) {
            return response()->json(['response'=>false,'message'=>$e->getMessage()],500);
        }
    }

    public function user_type_add_or_update(Request $request)
    {

        $agentInfo = $this->getAgentIds();

        if ($agentInfo['error']) {
            return response()->json(['response' => false,'message'  => $agentInfo['message']], 401);
        }

        $agent_id = $agentInfo['agent_id'];
        $sub_agent_id = $agentInfo['sub_agent_id'];
        $agent = $agentInfo['agent'];

        try {
            $request->validate([
                'name'       => 'required|string|max:255',
                'permission' => 'array|nullable',
                'id'         => 'nullable|exists:user_types,id'
            ]);

            // Check if it's an update or create
            if ($request->id) {
                // UPDATE
                $ut = UserType::where('id', $request->id)
                            ->where('agent_id', $agent_id) // ensure the agent owns this user type
                            ->first();

                if (!$ut) {
                    return response()->json([
                        'response' => false,
                        'message'  => 'User Type not found or unauthorized'
                    ], 404);
                }

                $ut->name       = $request->name;
                $ut->permission = $request->permission;
                $ut->save();

                return response()->json([
                    'response' => true,
                    'message'  => 'User Type Updated Successfully',
                    'data'     => $ut
                ], 200);
            } else {
                $request->validate([
                    'name' => 'unique:user_types,name'
                ]);
                // CREATE
                $ut = new UserType();
                $ut->agent_id   = $agent_id;
                $ut->name       = $request->name;
                $ut->permission = $request->permission;
                $ut->save();

                return response()->json([
                    'response' => true,
                    'message'  => 'User Type Created Successfully',
                    'data'     => $ut
                ], 201);
            }

        } catch (\Exception $e) {
            return response()->json([
                'response' => false,
                'message'  => $e->getMessage()
            ], 500);
        }
    }

    public function team_member () {
        try {
            $agentInfo = $this->getAgentIds();
            if ($agentInfo['error']) {
                return response()->json(['response' => false,'message'  => $agentInfo['message']], 401);
            }
            $agent_id = $agentInfo['agent_id'];
            $sub_agent_id = $agentInfo['sub_agent_id'];
            $agent = $agentInfo['agent'];

            $sub_agent = Agent::where('id', $agent_id)->orWhere('parent_id', $agent_id)->with('user_type.user_type')->get();
            return response()->json(['response'=>true,'message'=>'All Sub Agent/ Team Member','data'=>$sub_agent],200);

        } catch (\Exception $e) {
            return response()->json(['response'=>false,'message'=>$e->getMessage()],500);
        }
    }

    public function user_type_display () {
        $agentInfo = $this->getAgentIds();

        if ($agentInfo['error']) {
            return response()->json(['response' => false,'message'  => $agentInfo['message']], 401);
        }

        $agent_id = $agentInfo['agent_id'];
        $sub_agent_id = $agentInfo['sub_agent_id'];
        $agent = $agentInfo['agent'];

        $data = UserType::where(['agent_id'=>$agent_id])->get();
        return response()->json(['response'=>true,'message'=>'User Type','data'=>$data],200);
    }

    public function create_member(Request $request)
    {
        try {
            $agentInfo = $this->getAgentIds();

        if ($agentInfo['error']) {
            return response()->json(['response' => false,'message'  => $agentInfo['message']], 401);
        }

        $agent_id = $agentInfo['agent_id'];
        $sub_agent_id = $agentInfo['sub_agent_id'];
        $agent = $agentInfo['agent'];

            // Validation
            $request->validate([
                'country_code'  => 'required',
                'mobile'        => 'required',
                'first_name'    => 'required|string|max:255',
                'user_type'     => 'required|integer|exists:user_types,id',
            ]);

        // Check if the agent already exists (shouldn't reach this because of validation, but just in case)
        $existingAgent = Agent::where('mobile', $request->mobile)->first();

        if ($existingAgent) {
            return response()->json([
                'response' => false,
                'message'  => 'Can not add as a team/agent'
            ], 400);
        }

        // Create the new agent/member
        $user = User::updateOrCreate(
            ['mobile' => $request->mobile],  // Search criteria
            [
                'country_code'  => $request->country_code,
                'user_type'     => 'agent',
                'last_login_as' => 'agent'
            ]
        );

        $modifyAgent = Agent::updateOrCreate(
            ['user_id' => $user->id], // Search criteria
            [
                'country_code'  => $request->country_code,
                'mobile'        => $request->mobile,
                'name'          => $request->first_name, // Assuming "name" field exists
                'parent_id'     => $agent->id
            ]
        );

        // AgentsUserType management
        // Make sure `AgentsUserType` has a relationship with `agent_id` and `user_type_id`
        $agentUserType = AgentsUserType::where('agent_id', $modifyAgent->id)->first();

        if (!$agentUserType) {
            // Create if not exists
            AgentsUserType::create([
                'agent_id'     => $modifyAgent->id,
                'user_type_id' => $request->user_type
            ]);
        } else {
            // Update existing one
            $agentUserType->update([
                'user_type_id' => $request->user_type
            ]);
        }

        return response()->json([
            'response' => true,
            'message'  => 'Member created successfully',
            'data'     => $modifyAgent
        ], 201);

        } catch (\Exception $e) {
            return response()->json(['response'=>false,'message'=>$e->getMessage()],500);
        }
    }

    public function nearby_traveller(Request $request)
    {
        //test git
        // $request->validate([
        //     'type' => 'nullable|in:international,domestic,all_packages'
        // ]);

        $auth = $this->getAuthenticatedUser();
        if ($auth['error']) {
            return response()->json(['response' => false,'message'  => $auth['message']], 401);
        }
        $customer = $auth['customer'];
        // dd($customer);
        $userLat = $customer->lat;
        $userLng = $customer->long;

        $radius = env('NEARBY_RADIUS'); // Radius in KM, you can customize this

        // Nearby agents query with eager load reviews - only agents with active packages
        $nearbyAgents = Agent::select("*")
            // ->selectRaw("(
            //     6371 * acos(
            //         cos(radians(?)) *
            //         cos(radians(lat)) *
            //         cos(radians(`long`) - radians(?)) +
            //         sin(radians(?)) *
            //         sin(radians(lat))
            //     )
            // ) AS distance", [$userLat, $userLng, $userLat])
            ->whereNull('parent_id')
            ->whereHas('packages', function($query) {
                $query->where('status', 'Active')->whereNull('customer_id')
                ->where(function($q) {
                    $q->whereNull('seat_slots')  // Include packages with NULL seat_slots
                      ->orWhere('seat_slots', '>', 0); // OR packages with seat_slots > 0
                })
                ->where(function($q) {
                    $q->whereNull('start_date')  // Include packages with NULL start_date
                      ->orWhereDate('start_date', '>=', now()->toDateString()); // OR packages starting from today onwards
                });
            })
            ->with('reviews','packages') // Eager load to prevent N+1 issue
            ->having("distance", "<", $radius)
            ->orderBy("distance", "asc")
            ->paginate(15); // You can customize the limit or add ->paginate($request->get('limit', 15))
        // dd($nearbyAgents);
        // Add average review rating and remove reviews list
        $nearbyAgents->getCollection()->transform(function ($nearbyAgent) {

            $averageRating = 0;

            if ($nearbyAgent->reviews->count() > 0) {
                $averageRating = round($nearbyAgent->reviews->avg('star'), 1);
            }

            $activePackages = $nearbyAgent->packages->filter(function ($package) {
                // return $package->status === 'Active' && $package->customer_id === null;
                return $package->status === 'Active' && $package->customer_id === null && ($package->seat_slots === null || $package->seat_slots > 0) && ($package->start_date === null || $package->start_date >= now()->toDateString());
            });

            $nearbyAgent->rating = $averageRating ?? 0;
            $nearbyAgent->no_of_active_packages = $activePackages->count() ?? 0;

            unset($nearbyAgent->reviews); // Remove the entire review collection if not needed
            unset($nearbyAgent->packages); // Remove the entire review collection if not needed

            return $nearbyAgent;
        });



        return response()->json([
            'response' => true,
            'message'  => 'Nearby agents fetched successfully.',
            'data'     => $nearbyAgents
        ], 200);
    }

    public function nearBy_packages (Request $request) {
        $auth = $this->getAuthenticatedUser();

        if ($auth['error']) {
            return response()->json(['response' => false,'message'  => $auth['message']], 401);
        }

        $customer = $auth['customer'];

        $request->validate([
            'lat'      => 'required',
            'long'     => 'required',
            'country'  => 'required'
        ]);
        $userLat = $request->lat;//$customer->lat;
        $userLng = $request->long;//$customer->long;

        $radius = 250; // You can change this radius (in kilometers)

        // Nearby agents query
        $nearbyAgents = Agent::select("*")
            ->selectRaw("(
                6371 * acos(
                    cos(radians(?)) *
                    cos(radians(lat)) *
                    cos(radians(`long`) - radians(?)) +
                    sin(radians(?)) *
                    sin(radians(lat))
                )
            ) AS distance", [$userLat, $userLng, $userLat])
            ->having("distance", "<", $radius)
            ->orderBy("distance", "asc")
            ->get();

            // Step 2: Get agent IDs
        $agentIds = $nearbyAgents->pluck('id');

        // Step 3: Get their packages (customize query as needed)
        $query = Package::whereIn('agent_id', $agentIds)
        ->where('status', 'Active')
        ->whereNull('customer_id')
        ->where(function($q) {
            $q->whereNull('seat_slots')  // Include packages with NULL seat_slots
              ->orWhere('seat_slots', '>', 0); // OR packages with seat_slots > 0
        })
        ->where(function($q) {
            $q->whereNull('start_date')  // Include packages with NULL start_date
              ->orWhereDate('start_date', '>=', now()->toDateString()); // OR packages starting from today onwards
        });

            if ($request->flag == 'domestic') {
                $query->whereHas('agent',function ($q) use ($request) {
                    $q->where('country', $request->country);
                });
                if ($request->has('country') && !empty($request->country)) {
                    $query->whereHas('location', function ($q) use ($request) {
                        $q->where('country', $request->country);
                    });
                }
            } else if ($request->flag == 'international') {
                $query->whereHas('agent',function ($q) use ($request) {
                    $q->where('country', $request->country);
                });
                if ($request->has('country') && !empty($request->country)) {
                    $query->whereHas('location', function ($q) use ($request) {
                        $q->where('country', '!=' ,$request->country);
                    });
                }
            } else {
                $query->whereHas('agent',function ($q) use ($request) {
                    $q->where('country', $request->country);
                });

            }

        $packages= $query->get();

            // Add wishlist status to each package
        $packages->transform(function ($package) use ($customer) {
            $isWishlisted = Wishlist::where('customer_id', $customer->id)
                ->where('package_id', $package->id)
                ->exists();

            $package->wishlist = $isWishlisted ? true : false;


            // Calculate average review from the agent's reviews
            $averageReview = 0;
            if ($package->agent) {
                $package->rating = round($package->agent->reviews->avg('star'), 1);
            }
            unset($package->agent->reviews); //all review list

            return $package;
        });

        return response()->json([
            'response' => true,
            'message'  => 'Nearby packages fetched successfully.',
            // 'agents'   => $nearbyAgents,
            'packages' => $packages
        ], 200);

    }

    public function requested_quotes (Request $request) {
        $agentInfo = $this->getAgentIds();

        if ($agentInfo['error']) {
            return response()->json(['response' => false,'message'  => $agentInfo['message']], 401);
        }

        $agent_id = $agentInfo['agent_id'];
        $sub_agent_id = $agentInfo['sub_agent_id'];
        $agent = $agentInfo['agent'];

        $data = RequestQuote::whereRaw('JSON_CONTAINS(agent_ids, ?)', [json_encode((string)$agent_id)]) // for local dont use json_encode((string)$agent_id) only $agent_id;
            ->orderBy('id', 'desc')
            ->with('location_data')
            ->paginate();
        return response()->json(['response'=>true,'message'=>'Request for Quotes','data'=>$data],200);

    }

    public function location_wise_packages (Request $request) {
        $agentInfo = $this->getAgentIds();

        if ($agentInfo['error']) {
            return response()->json(['response' => false,'message'  => $agentInfo['message']], 401);
        }

        $agent_id = $agentInfo['agent_id'];
        $sub_agent_id = $agentInfo['sub_agent_id'];
        $agent = $agentInfo['agent'];

        $request->validate([
            'request_quotes_id' =>'required|integer|exists:request_quotes,id',
        ]);

        $rq = RequestQuote::find($request->request_quotes_id);

        // Get packages that haven't been used in quotes yet
        $data = Package::where('agent_id', $agent_id)
            ->where('location_id', $rq->location_id)
            ->where('status', 'Active')
            //->whereNull('customer_id')
            ->where(function($q) {
                $q->whereNull('seat_slots')  // Include packages with NULL seat_slots
                  ->orWhere('seat_slots', '>', 0); // OR packages with seat_slots > 0
            })
            ->where(function($q) {
                $q->whereNull('start_date')  // Include packages with NULL start_date
                ->orWhereDate('start_date', '>=', now()->toDateString()); // OR packages starting from today onwards
            })

            ->whereNotExists(function ($query) use ($request, $agent_id) {
                $query->select('id')
                    ->from('quotes_leads')
                    ->whereColumn('quotes_leads.package_id', 'packages.id')
                    ->where('quotes_leads.agent_id', $agent_id)
                    ->where('quotes_leads.request_quotes_id', $request->request_quotes_id);
            })
            ->paginate();

        return response()->json(['response'=>true,'message'=>'Quotes packages data','data'=>$data],200);
    }

    public function requested_quotes_send_to_user (Request $request) {
        try {
            $agentInfo = $this->getAgentIds();
            if ($agentInfo['error']) {
                return response()->json(['response' => false,'message'  => $agentInfo['message']], 401);
            }
            $agent_id = $agentInfo['agent_id'];
            $sub_agent_id = $agentInfo['sub_agent_id'];
            $agent = $agentInfo['agent'];

            $request->validate([
                'request_quotes_id' => 'required|integer|exists:request_quotes,id',
                'package_id' => 'required|integer|exists:packages,id'
            ]);

            $data = new QuotesLead();
            $data->request_quotes_id = $request->request_quotes_id;
            $data->agent_id = $agent_id;
            $data->sub_agent_id = $sub_agent_id;
            $data->package_id = $request->package_id;
            $data->save();

            dispatch(new SendQuotesNotification($data->customer_id));
            return response()->json(['response'=>true,'message'=>'Request Quotes Sent to User','data'=>$data],200);

        } catch (\Exception $e) {
            return response()->json(['response'=>false,'message'=>$e->getMessage()],500);
        }
    }


    public function reviews() {
        $agentInfo = $this->getAgentIds();

        if ($agentInfo['error']) {
            return response()->json(['response' => false,'message'  => $agentInfo['message']], 401);
        }

        $agent_id = $agentInfo['agent_id'];
        $sub_agent_id = $agentInfo['sub_agent_id'];
        $agent = $agentInfo['agent'];

        try {
            // Get paginated reviews with user info
            $reviews = Review::where('agent_id', $agent_id)
                             ->with('user')
                             ->paginate(10);

            // Calculate average rating
            $average_rating = Review::where('agent_id', $agent_id)
                                    ->avg('star');

            // Get total reviews
            $total_reviews = Review::where('agent_id', $agent_id)->count();

            // Category counters
            $excellent_count = Review::where('agent_id', $agent_id)->where('star', 5)->count();
            $good_count      = Review::where('agent_id', $agent_id)->where('star', 4)->count();
            $average_count   = Review::where('agent_id', $agent_id)->where('star', 3)->count();
            $poor_count      = Review::where('agent_id', $agent_id)->whereIn('star', [1, 2])->count();

            return response()->json([
                'response'        => true,
                'message'         => 'Agent Reviews',
                'average_rating'  => round($average_rating, 2),
                'total_reviews'   => $total_reviews,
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

    public function agent_notification (Request $request) {
        try {
            $agentInfo = $this->getAgentIds();
            if ($agentInfo['error']) {
                return response()->json(['response' => false,'message'  => $agentInfo['message']], 401);
            }
            $agent_id = $agentInfo['agent_id'];
            $sub_agent_id = $agentInfo['sub_agent_id'];
            $agent = $agentInfo['agent'];

            $data = AgentNotification::where(['agent_id'=>$agent_id])->orderBy('id','desc')->limit(30)->get();
            return response()->json(['response'=>true,'message'=>'All Notification','data'=>$data],200);

        } catch (\Exception $e) {
            return response()->json(['response'=>false,'message'=>$e->getMessage()],500);
        }
    }

    public function agent_message_list () {
        $agentInfo = $this->getAgentIds();
        if ($agentInfo['error']) {
            return response()->json(['response' => false,'message'  => $agentInfo['message']], 401);
        }
        $agent_id = $agentInfo['agent_id'];
        $sub_agent_id = $agentInfo['sub_agent_id'];
        $agent = $agentInfo['agent'];
        // dd($agent_id);
        try {
            $data = Message::where(['agent_id'=>$agent_id])->with('customer','agent')->orderBy('updated_at','desc')->paginate();
            return response()->json(['response'=>true,'message'=>'User Notification','data'=>$data],200);

        } catch (\Exception $e) {
            return response()->json(['response'=>false,'message'=>$e->getMessage()],500);
        }

    }

    public function agent_message (Request $request) {
        $agent_name = auth()->user()->name;
        // dd($agent_name);
        $agentInfo = $this->getAgentIds();
        if ($agentInfo['error']) {
            return response()->json(['response' => false,'message'  => $agentInfo['message']], 401);
        }
        $agent_id = $agentInfo['agent_id'];
        $sub_agent_id = $agentInfo['sub_agent_id'];
        $agent = $agentInfo['agent'];
        try {
            $request->validate([
               'customer_id' =>'required|integer|exists:customers,id',
               'last_message'  =>'nullable|string:255'
            ]);
            $message = Message::where(['agent_id'=>$agent_id,'customer_id'=>$request->customer_id])->with('customer','agent')->orderBy('updated_at','desc')->first();

            if (!$message) {
                $uuid = Str::uuid()->toString();
                // No record exists, create a new one
                $data = $this->generateAgoraToken($uuid);

                $message = new Message();
                $message->customer_id      = $request->customer_id;
                $message->agent_id         = $agent_id;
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



            $message->updated_at = now(); // Explicitly set updated_at
            $message->save();

            $message->username = $agent_name;
            return response()->json(['response'=>true,'message'=>'Message Data','data'=>$message->fresh(['customer', 'agent'])],200);
        } catch (\Exception $e) {
            return response()->json(['response'=>false,'message'=>$e->getMessage()],500);
        }
    }

    public function conversation_switch (Request $request) {
        //
        $agentInfo = $this->getAgentIds();
        if ($agentInfo['error']) {
            return response()->json(['response' => false,'message'  => $agentInfo['message']], 401);
        }
        $agent_id = $agentInfo['agent_id'];
        $sub_agent_id = $agentInfo['sub_agent_id'];
        $agent = $agentInfo['agent'];
        try {
            $request->validate([
               'customer_id' =>'required|integer|exists:customers,id',
               'flag' =>'required|string:255'
            ]);
            $customer = Customer::where('id',$request->customer_id)->first();
            $title = __('notification.conversation_switch.title');
            $body = __('notification.conversation_switch.body',[
                'name' => $agent->name,
                'conversation' => $request->flag
            ]);

            $this->switch_conversation_notification($title,$body,$customer->fcm,$request->flag,$agent_id);
            return response()->json(['response'=>true,'message'=>'Conversation switched successfully.'],200);

        } catch (\Exception $e) {
            return response()->json(['response'=>false,'message'=>$e->getMessage()],500);
        }
    }

    public function message_send (Request $request) {
        $agentInfo = $this->getAgentIds();
        if ($agentInfo['error']) {
            return response()->json(['response' => false,'message'  => $agentInfo['message']], 401);
        }
        $agent_id = $agentInfo['agent_id'];
        $sub_agent_id = $agentInfo['sub_agent_id'];
        $agent = $agentInfo['agent'];
        try {
            $request->validate([
               'customer_id' =>'required|integer|exists:customers,id'
            ]);

            $customer = Customer::where('id',$request->customer_id)->first();
            $title = __('notification.message_send.title');
            $body = __('notification.message_send.body',[
                'name' => $agent->name,
            ]);

            $this->send_message_notification($title,$body,$customer->fcm,$request->flag,$agent_id);


            return response()->json(['response'=>true,'message'=>'Message sent successfully.'],200);
        } catch (\Exception $e) {
            return response()->json(['response'=>false,'message'=>$e->getMessage()],500);
        }


    }

    public function conversation_cancel (Request $request) {
        $agentInfo = $this->getAgentIds();
        if ($agentInfo['error']) {
            return response()->json(['response' => false,'message'  => $agentInfo['message']], 401);
        }
        $agent_id = $agentInfo['agent_id'];
        $sub_agent_id = $agentInfo['sub_agent_id'];
        $agent = $agentInfo['agent'];
        try {
            $request->validate([
               'customer_id' =>'required|integer|exists:customers,id',
               'flag' =>'required|string:255'
            ]);
            $customer = Customer::where('id',$request->customer_id)->first();
            $title = __('notification.conversation_switch.title');
            $body = __('notification.conversation_switch.body',[
                'name' => $agent->name,
                'conversation' => $request->flag
            ]);

            $this->cancel_conversation_notification($title,$body,$customer->fcm,$request->flag,$request->screen);
            return response()->json(['response'=>true,'message'=>'Conversation cancel successfully.'],200);

        } catch (\Exception $e) {
            return response()->json(['response'=>false,'message'=>$e->getMessage()],500);
        }
    }

    public function razorpay_bank_account_create (Request $request) {
        // dd(1);
        $agentInfo = $this->getAgentIds();
        if ($agentInfo['error']) {
            return response()->json(['response' => false,'message'  => $agentInfo['message']], 401);
        }
        $agent_id = $agentInfo['agent_id'];
        $sub_agent_id = $agentInfo['sub_agent_id'];
        $agent = $agentInfo['agent'];

        try {
            $request->validate([
                'agent_name' =>'required|string:255',
                'bank_account_no' => 'required|string:255',
                'ifsc_code' => 'required|string:255',
                'bank_name' => 'nullable|string:255',
                'branch_name'  =>'nullable|string:255',
                'account_holder_name' => 'nullable|string:255',
                'account_type' => 'nullable|string:255',
                'email' => 'required|email',
                'phone_no' => 'required|string:255',
                'street' => 'required|string:255',
                'street2' => 'required|string:255',
                'state' => 'required|string:255',
                'city' => 'required|string:255',
                'pincode' => 'required|string:255',
                'country' => 'required|string:255',
                'gst' =>    'nullable|string:255',
                'pan' =>    'nullable|string:255',
                'aadhar' => 'nullable|string:255',
                'business_type' => 'nullable|string:255',
             ]);

             $data = new PaymentAccount();
             $data->agent_id = $agent_id;
             $data->agent_name = $request->agent_name;
             $data->bank_account_no = $request->bank_account_no;
             $data->ifsc_code = $request->ifsc_code;
             $data->bank_name = $request->bank_name;
             $data->branch_name = $request->branch_name;
             $data->account_holder_name = $request->account_holder_name;
             $data->account_type = $request->account_type;
             $data->email = $request->email;
             $data->phone_no = $request->phone_no;
             $data->street = $request->street;
             $data->street2 = $request->street2;
             $data->state = $request->state;
             $data->city = $request->city;
             $data->pincode = $request->pincode;
             $data->country = $request->country;
             $data->pan = $request->pan;
             $data->gst = $request->gst;
             $data->aadhar = $request->aadhar;
             $data->business_type = $request->business_type;
            //  $data->save();


            //  dd($contactId);
            //  if ($contactId) {
            //     return response()->json(['response'=>false,'message'=>'A/C Creation Problem'],500);
            //  }
              $countact = $this->contactCreate($data);
            //   $countact = $countact->json_decode($countact);
            //   dd($countact['id']);
                if ($countact['success']===false) {
                    return response()->json(['response'=>false,'message'=>$countact['message']],200);
                } else {
                    $data->contactId = $countact['id'];
                }

                $fund = $this->fund_Ac_Create($data);
                if ($fund['success']===false) {
                    return response()->json(['response'=>false,'message'=>$fund['message']],200);
                } else {
                    $data->fundAccountId = $fund['id'];
                }



             $acount = $this->route_Ac_Create($data);
             if ($acount['success']===false) {
                return response()->json(['response'=>false,'message'=>$acount['message']],200);
            } else {
                $data->razorpayAccountId = $acount['id'];
            }


            $stakeholders = $this->stakeholders($data);
             if ($stakeholders['success']===false) {
                return response()->json(['response'=>false,'message'=>$stakeholders['message']],200);
            } else {
                $data->razorpayStkHldAccountId = $stakeholders['id'];
            }

            $route = $this->requestProductConfiguration($data);
             if ($route['success']===false) {
                return response()->json(['response'=>false,'message'=>$route['message']],200);
            } else {
                $data->razorpayProductRouteId = $route['id'];
            }

            $route = $this->updateProductConfiguration($data);
             if ($route['success']===false) {
                return response()->json(['response'=>false,'message'=>$route['message']],200);
            }

            //  dd($data->razorpayAccountId);
            //  $data->razorpayAccountId = $response['razorpayAccountId'];
             $data->save();
             return response()->json(['response'=>true,'message'=>'Razorpay Account Created Successfully','data'=>$data],200);

        } catch (\Exception $e) {
            return response()->json(['response'=>false,'message'=>$e->getMessage()],500);
        }
    }

    public function razorpay_bank_account_fetch (Request $request) {
        // dd(1);
        $agentInfo = $this->getAgentIds();
        if ($agentInfo['error']) {
            return response()->json(['response' => false,'message'  => $agentInfo['message']], 401);
        }
        $agent_id = $agentInfo['agent_id'];
        $sub_agent_id = $agentInfo['sub_agent_id'];
        $agent = $agentInfo['agent'];
        try {
            $data = PaymentAccount::where('agent_id',$agent_id)->first();
            return response()->json(['response'=>true,'message'=>'Razorpay Account Details','data'=>$data],200);
        } catch (\Exception $e) {
            return response()->json(['response'=>false,'message'=>$e->getMessage()],500);
        }
    }



public function razorpay_bank_account_delete()
{
    $agentInfo = $this->getAgentIds();
    if ($agentInfo['error']) {
        return response()->json([
            'response' => false,
            'message'  => $agentInfo['message']
        ], 401);
    }

    $agent_id = $agentInfo['agent_id'];
    $agent = $agentInfo['agent'];

    try {
        // Get Razorpay account ID from DB
        $paymentAccount = PaymentAccount::where('agent_id', $agent_id)->first();

        if (!$paymentAccount || !$paymentAccount->razorpayAccountId) {
            return response()->json([
                'response' => false,
                'message' => 'Razorpay account not found.'
            ], 404);
        }

        // Deactivate Razorpay linked account via API
        $key = env('RAZORPAY_KEY_ID');
        $secret = env('RAZORPAY_KEY_SECRET');
        $accountId = $paymentAccount->razorpayAccountId;

        $response = Http::withBasicAuth($key, $secret)
            ->delete("https://api.razorpay.com/v2/accounts/{$accountId}");

        if ($response->successful()) {
            // Remove from local database
            $paymentAccount->delete();

            return response()->json([
                'response' => true,
                'message' => 'Razorpay account deactivated successfully.'
            ]);
        } else {
            return response()->json([
                'response' => false,
                'message' => $response->json()['error']['description'] ?? 'Razorpay API error.',
                'error' => $response->json()
            ], $response->status());
        }
    } catch (\Exception $e) {
        return response()->json([
            'response' => false,
            'message' => $e->getMessage()
        ], 500);
    }
}



}
