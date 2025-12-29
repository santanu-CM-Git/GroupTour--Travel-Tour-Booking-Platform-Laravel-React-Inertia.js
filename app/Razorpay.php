<?php

namespace App;

use App\Models\PaymentAccount;
use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Log;

trait Razorpay
{
    //

    public function contactCreate($data){
        $key = env('RAZORPAY_KEY_ID');
        $secret = env('RAZORPAY_KEY_SECRET');

        $response = Http::withBasicAuth($key, $secret)
                ->post('https://api.razorpay.com/v1/contacts', [
                    'name' => $data->agent_name,
                    'email' => $data->email,
                    'contact' => $data->phone_no,
                    'type' => 'vendor',
                    'reference_id' => 'agent_' . $data->agent_id,
                ]);

            if ($response->successful()) {
                return ['success'=>true,'id'=>$response['id']];
            } else {
                return ['success'=>false,'message'=>$response['error']['description']];
            }

    }

    public function fund_Ac_Create($data){
        // return $data;
        $key = env('RAZORPAY_KEY_ID');
        $secret = env('RAZORPAY_KEY_SECRET');

        $response = Http::withBasicAuth($key, $secret)
                ->post('https://api.razorpay.com/v1/fund_accounts', [
                    'contact_id' => $data->contactId,
                    'account_type' => 'bank_account',
                    'bank_account' => [
                        'name' => $data->agent_name,
                        'ifsc' => $data->ifsc_code,
                        'account_number' => $data->bank_account_no,
                    ]
                ]);

            if ($response->successful()) {
                return ['success'=>true,'id'=>$response['id'] ];
            } else {
                return ['success'=>false,'message'=>$response['error']['description']];
            }

    }

    public function route_Ac_Create ($data) {
        // return $data;
        $key = env('RAZORPAY_KEY_ID');
        $secret = env('RAZORPAY_KEY_SECRET');

        $response = Http::withBasicAuth($key, $secret)
                ->post('https://api.razorpay.com/v2/accounts', [
                    'email' => $data->email,
                    'phone' => $data->phone_no,
                    'type' => 'route',
                    "reference_id" => uniqid(),
                    'legal_business_name' => $data->agent_name,
                    'business_type' => $data->business_type,
                    'contact_name' => $data->agent_name,
                    'profile' => [
                        'category' => 'tours_and_travel',
                        'subcategory' => 'travel_agency',
                        'description' => 'Travel agent onboarding',
                        'addresses' => [
                            'registered' => [
                                'street1' => $data->street,
                                'street2' => $data->street2,
                                'city' => $data->city,
                                'state' => $data->state,
                                'postal_code' => $data->pincode,
                                'country' => $data->country,
                            ]
                        ]
                    ]
                ]);

            if ($response->successful()) {
                return ['success'=>true,'id'=>$response['id'] ];

            } else {
                // dd($response->json());
                return ['success'=>false,'message'=>$response['error']['description']];
            }
    }

    public function stakeholders($data)
    {
        $key = env('RAZORPAY_KEY_ID');
        $secret = env('RAZORPAY_KEY_SECRET');
        Log::info('pann',['pan_id',$data]);

        $payload = [
            "name" => $data->agent_name,   // e.g. "Gaurav Kumar"
            "email" => $data->email, // e.g. "gaurav.kumar@example.com"

            "addresses" => [
                "residential" => [
                    "street" => $data->street,        // "506, Koramangala 1st block"
                    "city" => $data->city,            // "Bengaluru"
                    "state" => $data->state,          // "Karnataka"
                    "postal_code" => $data->pincode,   // "560034"
                    "country" => "IN"
                ]
            ],

            "kyc" => [
                "pan" => $data->pan,                  // "AACCO2432K"
            ],

            "notes" => [
                "random_key_by_partner" => rand(1000,9999)
            ]
        ];

        $response = Http::withBasicAuth($key, $secret)
            ->post("https://api.razorpay.com/v2/accounts/{$data->razorpayAccountId}/stakeholders", $payload);

        if ($response->successful()) {
            return [
                'success' => true,
                'id' => $response['id']
            ];
        }

        return [
            'success' => false,
            'message' => $response->json()['error']['description'] ?? 'Something went wrong'
        ];
    }


    public function requestProductConfiguration($data)
    {
        $key = env('RAZORPAY_KEY_ID');
        $secret = env('RAZORPAY_KEY_SECRET');

        $accountId = $data->razorpayAccountId; // e.g. acc_HQVlm3bnPmccC0

        $payload = [
            "product_name" => "route",
            "tnc_accepted" => true
        ];

        $response = Http::withBasicAuth($key, $secret)
            ->post("https://api.razorpay.com/v2/accounts/{$accountId}/products", $payload);

        if ($response->successful()) {
            $responseData = $response->json();
            return [
                "success" => true,
                "id" => $responseData['id'] ?? null,
                "data" => $responseData
            ];
        }

        return [
            "success" => false,
            "message" => $response->json()['error']['description'] ?? 'Unknown error'
        ];
    }


    public function updateProductConfiguration($data)
    {
        $key = env('RAZORPAY_KEY_ID');
        $secret = env('RAZORPAY_KEY_SECRET');

        $accountId = $data->razorpayAccountId;    // e.g. acc_HQVlm3bnPmccC0
        $productId = $data->razorpayProductRouteId;    // e.g. acc_prd_HEgNpywUFctQ9e

        $payload = [
            "settlements" => [
                "account_number"   => $data->bank_account_no,
                "ifsc_code"        => $data->ifsc_code,
                "beneficiary_name" => $data->agent_name,
            ],
            "tnc_accepted" => true
        ];

        $response = Http::withBasicAuth($key, $secret)
            ->patch("https://api.razorpay.com/v2/accounts/{$accountId}/products/{$productId}", $payload);

        if ($response->successful()) {
            return [
                "success" => true,
                "data" => $response->json()
            ];
        }

        return [
            "success" => false,
            "message" => $response->json()['error']['description'] ?? 'Unknown error'
        ];
    }




    public function razorpay_order_create ($request,$amount,$razorpayAccountId,$transfer_amount,$agent) {
        $key = env('RAZORPAY_KEY_ID');
        $secret = env('RAZORPAY_KEY_SECRET');

        $response = Http::withBasicAuth($key, $secret)
                ->post('https://api.razorpay.com/v1/orders', [
                    'amount' => $amount,
                    'currency' => $request->currency ?? 'INR',
                    'receipt' => 'Receipt no. ' . uniqid(),
                    'payment_capture' => 1,
                    'transfers' => [
                        [
                            'account' => $razorpayAccountId,
                            'amount' => $transfer_amount, // ₹100 to vendor
                            'currency' => $request->currency ?? 'INR',
                            'notes' => [
                                'branch' => $agent->name,
                                'name' => $agent->name
                            ],
                            'linked_account_notes' => ['branch'],
                            'on_hold' => true
                        ]
                    ]
                ]);
            return $response->json();
    }


    public function amount_transfer_realease ($data) {

        $key = env('RAZORPAY_KEY_ID');
        $secret = env('RAZORPAY_KEY_SECRET');
        $acc = PaymentAccount::where('agent_id',$data->agent_id)->first();
        $razorpayAccountId = $acc->razorpayAccountId;
            $response = Http::withBasicAuth($key, $secret)
                ->post('https://api.razorpay.com/v1/payments/'.$data->transaction_no.'/transfers', [
                'transfers'=> [
                            'amount'=> $data->agency_received,
                            'account'=> $razorpayAccountId,//Please replace with appropriate ID.
                            'currency'=> "INR",
                            'on_hold'=> 0
                    ]
                ]);

        // if ($response->successful()) {
        //     return ['success'=>true,'id'=>$response['id']];
        // } else {
        //     return ['success'=>false,'message'=>$response['error']['description']];
        // }
            Log::info($response);

    }

    public function razorpay_refund($data,$request) {
            $final_amount = $request->final_amount;
            $deduct_razorpayfee_1 = $final_amount * 2/100;
            $deduct_razorpayfee_2 = $deduct_razorpayfee_1 * 18/100;
            $deduct_razorpayfee = $deduct_razorpayfee_1 + $deduct_razorpayfee_2;


        $refund_condition = $request->refund_condition;
        $key = env('RAZORPAY_KEY_ID');
        $secret = env('RAZORPAY_KEY_SECRET');

        $adminrefund_amount = $data->booking_fee * $refund_condition /100 ;
        $plattax = $data->booking_fee + $data->booking_tax;
        $agency_received = $data->agency_received;

        // dd($trf_amount);
        $platform_refund_amount = $plattax * $refund_condition / 100;
        $agent_refund_amount = $agency_received * $refund_condition / 100;

        if ($platform_refund_amount > 0) {
            $response = Http::withBasicAuth($key, $secret)->post("https://api.razorpay.com/v1/payments/$data->transaction_no/refund", [
                    'amount' => $platform_refund_amount-$deduct_razorpayfee * 100, // in paisa
            ]);
        }

        if ($agent_refund_amount > 0) {
            $response_trf = Http::withBasicAuth($key, $secret)->post("https://api.razorpay.com/v1/transfers/$data->trf_id/reversals", [
                'amount' => $agent_refund_amount * 100, // in paisa
            ]);
        }

        // dd($response_trf['id']);

            if ($response->successful()) {
                return ['success'=>true,'refund_admin_id'=>$response['id'] ?? null,'refund_trf_id'=>$response_trf['id'] ?? null ];

            } else {
                // dd($response->json());
                return ['success'=>false,'message'=>$response['error']['description']];
            }
    }

    public function razorpay_reject_refund($data) {
            $final_amount = $data->final_amount;
            $deduct_razorpayfee_1 = $final_amount * 2/100;
            $deduct_razorpayfee_2 = $deduct_razorpayfee_1 * 18/100;
            $deduct_razorpayfee = $deduct_razorpayfee_1 + $deduct_razorpayfee_2;


        $key = env('RAZORPAY_KEY_ID');
        $secret = env('RAZORPAY_KEY_SECRET');

        $plattax = $data->booking_fee + $data->booking_tax;
        $agency_received = $data->agency_received;



        $response_trf = Http::withBasicAuth($key, $secret)->post("https://api.razorpay.com/v1/transfers/$data->trf_id/reversals", [
            'amount' => $agency_received * 100, // in paisa
        ]);
            if ($response_trf->successful()) {

                $response = Http::withBasicAuth($key, $secret)->post("https://api.razorpay.com/v1/payments/$data->transaction_no/refund", [
                    'amount' => $plattax-$deduct_razorpayfee * 100, // in paisa
                ]);

                return ['success'=>true,'refund_admin_id'=>$response['id'],'refund_trf_id'=>$response_trf['id'] ];

            } else {
                // dd($response->json());
                return ['success'=>false,'message'=>$response_trf['error']['description']];
            }
    }

    public function razorpay_fund_ac_verified($data) {
        $key = env('RAZORPAY_KEY_ID');
        $secret = env('RAZORPAY_KEY_SECRET');

        $response = Http::withBasicAuth($key, $secret)->get("https://api.razorpay.com/v1/fund_accounts/$data->fundAccountId");

        if ($response->successful()) {
            return ['success'=>true,'kyc_verified'=>$response['active']];
        } else {
            return ['success'=>false,'kyc_verified'=>false];
        }
    }

    public function razorpay_product_activation_status($data) {
        $key = env('RAZORPAY_KEY_ID');
        $secret = env('RAZORPAY_KEY_SECRET');

        $accountId = $data->razorpayAccountId;
        $productId = $data->razorpayProductRouteId;

        if (!$accountId || !$productId) {
            return [
                'success' => false,
                'message' => 'Missing Razorpay account ID or product ID'
            ];
        }

        $response = Http::withBasicAuth($key, $secret)
            ->get("https://api.razorpay.com/v2/accounts/{$accountId}/products/{$productId}");

        if ($response->successful()) {
            $responseData = $response->json();
            $activationStatus = $responseData['activation_status'] ?? null;

            return [
                'success' => true,
                'activation_status' => $activationStatus,
                'is_activated' => $activationStatus === 'activated',
                'data' => $responseData
            ];
        } else {
            return [
                'success' => false,
                'message' => $response->json()['error']['description'] ?? 'Unknown error',
                'is_activated' => false
            ];
        }
    }



}
