<?php

namespace App\Http\Controllers;

use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Log;
use App\Models\Agent;
use App\Models\User;
use App\Models\Otp;
use Illuminate\Container\Attributes\Auth;
use Illuminate\Http\Request;
use App\AgentHelper;
use App\Models\Booking;
use App\Models\Customer;
use App\Models\Setting;
use App\UserHelper;

class AuthController extends Controller
{
    //
    use AgentHelper;
    use UserHelper;

    private function getCountryFromLatLong($lat, $long)
{
    $apiKey = env('GOOGLE_MAPS_API_KEY');
    $url = "https://maps.googleapis.com/maps/api/geocode/json?latlng={$lat},{$long}&key={$apiKey}";

    $response = Http::get($url);

    if ($response->successful()) {
        $results = $response->json('results');

        foreach ($results as $result) {
            foreach ($result['address_components'] as $component) {
                if (in_array('country', $component['types'])) {
                    return $component['long_name'];
                }
            }
        }
    }

    // return null; // country not found
}


    public function otp_send (Request $request) {
        try {
            $request->validate([
                'country_code' => 'required',
                'mobile' => 'required'
            ]);

            $mobile = $request->mobile;
            $otpExpirationMinutes = 1; // OTP valid for login for 1 minute
            $otpCooldownMinutes = 1; // Can request new OTP after 1 minute

            // Check if there's a valid OTP that was sent recently (cooldown period)
            try {
                $recentOtp = Otp::where('mobile', $mobile)
                    ->where('created_at', '>=', now()->subMinutes($otpCooldownMinutes))
                    ->orderBy('created_at', 'desc')
                    ->first();

                if ($recentOtp && !$recentOtp->isExpired()) {
                    $elapsedSeconds = now()->diffInSeconds($recentOtp->created_at);
                    $remainingCooldownSeconds = ($otpCooldownMinutes * 60) - $elapsedSeconds;

                    if ($remainingCooldownSeconds > 0) {
                        $remainingMinutes = max(1, ceil($remainingCooldownSeconds / 60));
                        $remainingSeconds = $remainingCooldownSeconds;

                        return response()->json([
                            'response' => false,
                            'message' => "Please wait {$remainingMinutes} minute(s) before requesting a new OTP.",
                            'remaining_time' => $remainingSeconds
                        ], 429); // 429 Too Many Requests
                    }
                }

                // Mark all previous OTPs for this mobile as used/expired
                Otp::where('mobile', $mobile)
                    ->where('is_used', false)
                    ->update(['is_used' => true]);
            } catch (\Exception $dbError) {
                // If table doesn't exist or database error, continue without cooldown check
                // This allows OTP to be sent even if migration hasn't run
                Log::warning('OTP database check failed, proceeding without cooldown: ' . $dbError->getMessage());
            }

            // Generate new OTP
            // Static OTP for testing mobile number
            if ($mobile == '7003473919') {
                $otp = '1234';
            } else {
                $otp = rand(1000, 9999);
            }
            $expirationTime = now()->addMinutes($otpExpirationMinutes);

            // Store new OTP in database
            try {
                Otp::create([
                    'mobile' => $mobile,
                    'country_code' => $request->country_code,
                    'otp' => $otp,
                    'expires_at' => $expirationTime,
                    'is_used' => false,
                ]);
            } catch (\Exception $dbError) {
                // If table doesn't exist, log error but continue to send OTP
                Log::error('Failed to store OTP in database: ' . $dbError->getMessage());
                // Continue to send OTP even if database storage fails
            }

            // Send OTP via SMS
            // Skip SMS for test mobile number with static OTP
            if ($mobile != '7003473919') {
                $url = 'https://www.fast2sms.com/dev/bulkV2?authorization='.env('sms_auth').'&sender_id='.env('sms_sender_id').'&message=198030&variables_values='.$otp.'&route=dlt&numbers='. $mobile;
                $ch = curl_init();
                curl_setopt($ch, CURLOPT_RETURNTRANSFER, 1);
                curl_setopt($ch, CURLOPT_URL, $url);
                $res = curl_exec($ch);
                $curlError = curl_error($ch);
                $httpCode = curl_getinfo($ch, CURLINFO_HTTP_CODE);
                curl_close($ch);

                // Log SMS response for debugging
                Log::info('OTP SMS Response', [
                    'mobile' => $mobile,
                    'http_code' => $httpCode,
                    'response' => $res,
                    'curl_error' => $curlError
                ]);

                if ($curlError) {
                    Log::error('OTP SMS CURL Error: ' . $curlError);
                    // Still return success as OTP is generated, SMS might be delayed
                }
            } else {
                Log::info('Static OTP used for test mobile: ' . $mobile);
            }

            return response()->json([
                'response' => true,
                'message' => 'OTP sent successfully. It will expire in ' . $otpExpirationMinutes . ' minutes.',
                'otp' => $otp, // Remove this in production
                'expires_in_minutes' => $otpExpirationMinutes
            ], 200);
        } catch (\Exception $e) {
            Log::error('OTP send error: ' . $e->getMessage(), [
                'trace' => $e->getTraceAsString()
            ]);
            return response()->json([
                'response' => false,
                'message' => $e->getMessage()
            ], 500);
        }
    }


    public function customer_login (Request $request) {
        try {
            $request->validate([
                'country_code' => 'required',
                'mobile' => 'required',
                'fcm'    => 'nullable'
            ]);

            $user = User::where(['mobile'=>$request->mobile])->first();
            if ($user) {
                $user_type      = $user->user_type;
                if ($user_type === null) {
                    $user->user_type = 'customer';
                } else if ($user_type === 'agent') {
                    $user->user_type = 'both';
                }
                $user->last_login_as = 'customer';
                $user->save();
            }
            else {
                $user = User::create(['country_code'=>$request->country_code,'mobile'=>$request->mobile,'user_type'=>'customer','last_login_as'=>'customer']);
            }
            // Check if customer exists (including soft-deleted ones)
            $customer = Customer::withTrashed()->where(['mobile'=>$request->mobile])->first();

            if ($customer) {
                // Customer exists, check if deactivated
                if ($customer->trashed()) {
                    return response()->json([
                        'response' => false,
                        'message' => 'Your account has been deactivated. Please contact support for assistance.'
                    ], 403);
                }

                // Customer is active, proceed with login
                $token = $customer->createToken('Gt-Customer'.$request->mobile)->plainTextToken;
                $customer->fcm = $request->fcm;
                $customer->save();

                $data = $customer;
                $data->user = $user;
                $data->login = 'Customer';

                return response()->json(['response'=>true,'message'=>'Login Successfully','token'=>$token,'data'=>$data],200);
            }
            else {
                // Customer doesn't exist, create new one
                $customer = Customer::create(['user_id'=>$user->id,'country_code'=>$request->country_code,'mobile' => $request->mobile,'fcm'=>$request->fcm]);
                $token = $customer->createToken('Gt-Customer'.$request->mobile)->plainTextToken;

                $data = $customer;
                $data->user = $user;
                $data->login = 'Customer';
                return response()->json(['response'=>true,'message'=>'New User Registered','token'=>$token,'data'=>$data],201);
            }
        } catch (\Exception $e) {
            return response()->json(['response'=>false,'message'=>$e->getMessage()],500);
        }
    }

    public function agent_login (Request $request) {
        try {
            $request->validate([
                'country_code' => 'required',
                'mobile' => 'required',
                'fcm'    => 'required',
                // 'switch_where' => 'required|in:agent,customer'
            ]);

            $user = User::where(['mobile'=>$request->mobile])->first();
            if ($user) {
                $user_type      = $user->user_type;
                $last_login_as  = $user->last_login_as;

                if ($user_type === null) {
                    $user->user_type = 'agent';
                } else if ($user_type === 'customer') {
                    $user->user_type = 'both';
                }
                $user->last_login_as = 'agent';
                $user->save();
            }
            else {
                $user = User::create(['country_code'=>$request->country_code,'mobile'=>$request->mobile,'user_type'=>'agent','last_login_as'=>'agent']);
            }

            // Check if agent exists (including soft-deleted ones)
            $agent = Agent::withTrashed()->where(['mobile'=>$request->mobile])->first();

            if (!$agent) {
                // Agent doesn't exist, create new one
                $agent = Agent::create(['country_code'=>$request->country_code,'user_id'=>$user->id,'mobile'=>$request->mobile,'fcm'=>$request->fcm]);
                $token = $agent->createToken('Gt-Agent'.$request->mobile)->plainTextToken;
                $data = $agent;
                $data->user = $user;
                $data->login = 'Agent';
            }
            else {
                // Agent exists, check if deactivated
                if ($agent->trashed()) {
                    return response()->json([
                        'response' => false,
                        'message' => 'Your account has been deactivated. Please contact support for assistance.'
                    ], 403);
                }

                // Agent is active, proceed with login
                $token = $agent->createToken('Gt-Agent'.$request->mobile)->plainTextToken;
                $agent->fcm = $request->fcm;
                $agent->save();

                $data = $agent;
                $data->user = $user;
                $data->login = 'Agent';
            }
            return response()->json(['response'=>true,'message'=>'User Login as Agent','token'=>$token,'data'=>$data],201);

        } catch (\Exception $e) {
            return response()->json(['response'=>false,'message'=>$e->getMessage()],500);
        }
    }

    public function agent_profile_update(Request $request)
    {
        try {
            $agentInfo = $this->getAgentIds();

            if ($agentInfo['error']) {
                return response()->json(['response' => false, 'message' => $agentInfo['message']], 401);
            }

            $agent = $agentInfo['agent'];

            $validated = $request->validate([
                'name'           => 'required|string|max:255',
                'tag_line'       => 'nullable|string|max:255',
                'address'        => 'nullable|string|max:500',
                'lat'            => 'nullable|string',
                'long'           => 'nullable|string',
                'website_url'    => 'nullable',
                'google_profile' => 'nullable',
                'fb_profile'     => 'nullable',
                'profile_photo'  => 'nullable|image|mimes:jpeg,png,jpg,webp',
                'cover_photo'    => 'nullable|image|mimes:jpeg,png,jpg,webp',
                'country'        => 'nullable|string'
            ]);

            // Update only provided fields
            foreach ($validated as $key => $value) {
                if (!in_array($key, ['profile_photo', 'cover_photo'])) {
                    $agent->$key = $value ?? $agent->$key; // retain old value if not provided
                }
            }

            // Profile photo upload
            if ($request->hasFile('profile_photo')) {
                if ($agent->profile_photo && \Storage::disk('public')->exists($agent->profile_photo)) {
                    \Storage::disk('public')->delete($agent->profile_photo);
                }
                $agent->profile_photo = $request->file('profile_photo')->store('uploads/agents/profile_photos', 'public');
            }

            // Cover photo upload
            if ($request->hasFile('cover_photo')) {
                if ($agent->cover_photo && \Storage::disk('public')->exists($agent->cover_photo)) {
                    \Storage::disk('public')->delete($agent->cover_photo);
                }
                $agent->cover_photo = $request->file('cover_photo')->store('uploads/agents/cover_photos', 'public');
            }

            $agent->save();

            return response()->json([
                'response' => true,
                'message'  => 'Agency Profile Updated Successfully',
                'data'     => $agent->fresh()
            ], 200);

        } catch (\Exception $e) {
            return response()->json(['response' => false, 'message' => $e->getMessage()], 500);
        }
    }



    public function user_profile_update (Request $request) {
        try {
            $auth = $this->getAuthenticatedUser();

            if ($auth['error']) {
                return response()->json(['response' => false,'message'  => $auth['message']], 401);
            }

            $customer = $auth['customer'];

            $validated = $request->validate([
                'first_name'     => 'nullable|string|max:255',
                'last_name'      => 'nullable|string|max:255',
                'address'        => 'nullable|string|max:500',
                'lat'            => 'nullable|string',
                'long'           => 'nullable|string',
                'country'        => 'nullable|string',
                'profile_photo'  => 'nullable|image|mimes:jpeg,png,jpg',
            ]);

            // Update only provided fields
            foreach ($validated as $key => $value) {
                if (!in_array($key, ['profile_photo', 'cover_photo'])) {
                    $customer->$key = $value ?? $customer->$key; // retain old value if not provided
                }
            }

            // Update agent fields
            // $customer->first_name     = $request->first_name;
            // $customer->last_name      = $request->last_name;
            // $customer->address        = $request->address;
            // $customer->lat            = $request->lat;
            // $customer->long           = $request->long;
            // $customer->country        = $request->country;

            // Handle profile photo upload
            if ($request->hasFile('profile_photo')) {
                // Delete old profile photo if exists
                if ($customer->profile_photo && \Storage::disk('public')->exists($customer->profile_photo)) {
                    \Storage::disk('public')->delete($customer->profile_photo);
                }

                $profilePhotoPath = $request->file('profile_photo')->store('uploads/users/profile_photos', 'public');
                $customer->profile_photo = $profilePhotoPath;
            }

            $customer->save();

            return response()->json([
                'response' => true,
                'message'  => 'User Profile Updated Successfully',
                'data'     => $customer
            ], 200);
        } catch (\Exception $e) {
            return response()->json(['response'=>false,'message'=>$e->getMessage()],500);
        }
    }

    public function profile_details_old () {
        // $agentInfo = $this->getAgentIds();

        // if ($agentInfo['error']) {
        //     return response()->json(['response' => false,'message'  => $agentInfo['message']], 401);
        // }

        // $agent_id = $agentInfo['agent_id'];
        // $sub_agent_id = $agentInfo['sub_agent_id'];
        // $agent = $agentInfo['agent'];
        $agent = auth()->user();

        if (!$agent) {
            return ['error' => true,'message' => 'Unauthorized','agent_id' => null,'sub_agent_id' => null];
        }

        $agent_data = Agent::where(['id'=>$agent->id])->with('user','user_type.user_type')->first();
        return response()->json(['response'=>true,'message'=>'Agent Data','data'=>$agent_data],200);
    }

    public function profile_details () {
        $agent = auth()->user();

        if (!$agent) {
            return ['error' => true,'message' => 'Unauthorized','agent_id' => null,'sub_agent_id' => null];
        }

        $login_data = Agent::where(['id'=>$agent->id])->with('user','user_type.user_type')->first();
        if ($login_data->parent_id !== null) {
            $login_data->parent_data = Agent::where(['id'=>$agent->parent_id])->first() ?? '';
        }
        return response()->json(['response'=>true,'message'=>'Agent Data','data'=>$login_data],200);
    }

    public function user_profile () {
        $auth = $this->getAuthenticatedUser();
        if ($auth['error']) {
            return response()->json(['response' => false,'message'  => $auth['message']], 401);
        }
        $customer = $auth['customer'];

        $user_data = Customer::where(['id'=>$customer->id])->with('User')->first();
        return response()->json(['response'=>false,'message'=>'User Data','data'=>$user_data],200);
    }

    public function banner (Request $request) {
        try {
            $auth = $this->getAuthenticatedUser();

            if ($auth['error']) {
                return response()->json(['response' => false,'message'  => $auth['message']], 401);
            }

            $customer = $auth['customer'];

            // Get bookings where the user hasn't reviewed the package and the trip is over
            $bookings = Booking::where('customer_id', $customer->id)->where('end_date','<',now())
                ->whereHas('package', function ($query) {
                    $query->doesntHave('reviews'); // Ensure no review exists
                })
                ->with(['package' => function ($query) {
                    $query->select('id', 'name', 'end_date'); // Ensure we fetch necessary columns
                }])
                ->get();

            // Extract package details
            $pendingReviews = $bookings->map(function ($booking) {
                return [
                    'booking_id'   => $booking->id,
                    'package_id'   => $booking->package->id,
                    'package_name' => $booking->package->name,
                    'end_date'     => $booking->package->end_date
                ];
            });

            return response()->json([
                'response' => true,
                'message'  => 'Booking count where review is not given',
                'data'     => $bookings
            ], 200);

        } catch (\Exception $e) {
            return response()->json(['response'=>false,'message'=>$e->getMessage()],500);
        }
    }

    public function setting () {
        $data = Setting::all();
        return response()->json(['response'=>true,'message'=>'Data','data'=>$data],200);
    }

}
