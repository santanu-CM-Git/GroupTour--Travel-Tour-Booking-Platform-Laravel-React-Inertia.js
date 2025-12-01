<?php

namespace App;
use Kreait\Firebase\Factory;
use Kreait\Firebase\Messaging\CloudMessage;
use Illuminate\Support\Facades\Log;

trait Firebase_notification_trait
{
    //
    public function notification($title, $body, $fcm_token) {
    $credentialsPath = env('FIREBASE_CREDENTIALS');
    Log::info('Firebase Credentials Path: '. $credentialsPath);

        $firebase = (new Factory)->withServiceAccount($credentialsPath);
        $messaging = $firebase->createMessaging();

        $message = CloudMessage::fromArray([
            'notification' => [
                'title' => $title,
                'body' => $body,
            ],
            'data' => [
                'screen' => 'NotificationScreen',
            ],
            'android' => [
                'priority' => 'high',
                'notification' => [
                    'image' => '', //'https://th-i.thgim.com/public/news/national/1flnfh/article68460471.ece/alternates/LANDSCAPE_1200/2024-07-12T061207Z_1704646941_RC2Y28A5H637_RTRMADP_3_INDIA-ELECTION-KEJRIWAL.JPG',
                    // 'sound' => env('NOTIFICATION_SOUND', 'custom_sound.wav'),
                    'defaultSound' => false,
                    'channel_id' => 'notification',
                ],
            ],
            'apns' => [
                'payload' => [
                    'aps' => [
                        'sound' => 'default',
                        'badge' => 2,
                    ],
                ],
            ],
            'token' => $fcm_token,
        ]);
        try {
            $response = $messaging->send($message);
            Log::info('Notification Response: ' . json_encode($response));
        } catch (\Kreait\Firebase\Exception\MessagingException $e) {
            Log::error("Failed to send message: " . $e->getMessage());
        } catch (\Kreait\Firebase\Exception\FirebaseException $e) {
            Log::error("Firebase error: " . $e->getMessage());
        }
    }


    public function switch_conversation_notification($title, $body, $fcm_token, $flag, $id) {
        $credentialsPath = env('FIREBASE_CREDENTIALS');
        Log::info('Firebase Credentials Path: '. $credentialsPath);

            $firebase = (new Factory)->withServiceAccount($credentialsPath);
            $messaging = $firebase->createMessaging();

            $message = CloudMessage::fromArray([
                'notification' => [
                    'title' => $title,
                    'body' => $body,
                ],
                'data' => [
                    'flag' => $flag,
                    'id' => $id,
                    'screen' => $flag =='Cancel' ? 'Cancel' : 'ChatScreen',
                ],
                'android' => [
                    'priority' => 'high',
                    'notification' => [
                        'image' => '', //'https://th-i.thgim.com/public/news/national/1flnfh/article68460471.ece/alternates/LANDSCAPE_1200/2024-07-12T061207Z_1704646941_RC2Y28A5H637_RTRMADP_3_INDIA-ELECTION-KEJRIWAL.JPG',
                        // 'sound' => env('NOTIFICATION_SOUND', 'custom_sound.wav'),
                        'defaultSound' => false,
                        'channel_id' => 'switch_notification',
                    ],
                ],
                'apns' => [
                    'payload' => [
                        'aps' => [
                            'sound' => 'default',
                            'badge' => 2,
                        ],
                    ],
                ],
                'token' => $fcm_token,
            ]);
            try {
                $response = $messaging->send($message);
                Log::info('Notification Response: ' . json_encode($response));
            } catch (\Kreait\Firebase\Exception\MessagingException $e) {
                Log::error("Failed to send message: " . $e->getMessage());
            } catch (\Kreait\Firebase\Exception\FirebaseException $e) {
                Log::error("Firebase error: " . $e->getMessage());
            }
    }


    public function cancel_conversation_notification($title, $body, $fcm_token, $flag, $screen) {
        $credentialsPath = env('FIREBASE_CREDENTIALS');
        Log::info('Firebase Credentials Path: '. $credentialsPath);

            $firebase = (new Factory)->withServiceAccount($credentialsPath);
            $messaging = $firebase->createMessaging();

            $message = CloudMessage::fromArray([
                'notification' => [
                    'title' => $title,
                    'body' => $body,

                ],
                'data' => [
                    'flag' => $flag,
                    'screen' => 'Cancel',
                ],
                'android' => [
                    'priority' => 'high',
                    'notification' => [
                        'image' => '', //'https://th-i.thgim.com/public/news/national/1flnfh/article68460471.ece/alternates/LANDSCAPE_1200/2024-07-12T061207Z_1704646941_RC2Y28A5H637_RTRMADP_3_INDIA-ELECTION-KEJRIWAL.JPG',
                        // 'sound' => env('NOTIFICATION_SOUND', 'custom_sound.wav'),
                        'defaultSound' => false,
                        'channel_id' => 'switch_notification',
                    ],
                ],
                'apns' => [
                    'payload' => [
                        'aps' => [
                            'sound' => 'default',
                            'badge' => 2,
                        ],
                    ],
                ],
                'token' => $fcm_token,
            ]);
            try {
                $response = $messaging->send($message);
                Log::info('Notification Response: ' . json_encode($response));
            } catch (\Kreait\Firebase\Exception\MessagingException $e) {
                Log::error("Failed to send message: " . $e->getMessage());
            } catch (\Kreait\Firebase\Exception\FirebaseException $e) {
                Log::error("Firebase error: " . $e->getMessage());
            }
    }


    public function send_message_notification($title, $body, $fcm_token, $flag, $agent_id) {
        $credentialsPath = env('FIREBASE_CREDENTIALS');
        Log::info('Firebase Credentials Path: '. $credentialsPath);

            $firebase = (new Factory)->withServiceAccount($credentialsPath);
            $messaging = $firebase->createMessaging();

            $message = CloudMessage::fromArray([
                'notification' => [
                    'title' => $title,
                    'body' => $body,
                ],
                'data' => [
                    'flag' => $flag,
                    'id' => $agent_id,
                    'screen' => $flag =='Cancel' ? 'Cancel' : 'ChatScreen',
                ],
                'android' => [
                    'priority' => 'high',
                    'notification' => [
                        'image' => '', //'https://th-i.thgim.com/public/news/national/1flnfh/article68460471.ece/alternates/LANDSCAPE_1200/2024-07-12T061207Z_1704646941_RC2Y28A5H637_RTRMADP_3_INDIA-ELECTION-KEJRIWAL.JPG',
                        // 'sound' => env('NOTIFICATION_SOUND', 'custom_sound.wav'),
                        'defaultSound' => false,
                        'channel_id' => 'switch_notification',
                    ],
                ],
                'apns' => [
                    'payload' => [
                        'aps' => [
                            'sound' => 'default',
                            'badge' => 2,
                        ],
                    ],
                ],
                'token' => $fcm_token,
            ]);
            try {
                $response = $messaging->send($message);
                Log::info('Notification Response: ' . json_encode($response));
            } catch (\Kreait\Firebase\Exception\MessagingException $e) {
                Log::error("Failed to send message: " . $e->getMessage());
            } catch (\Kreait\Firebase\Exception\FirebaseException $e) {
                Log::error("Firebase error: " . $e->getMessage());
            }
    }
}
