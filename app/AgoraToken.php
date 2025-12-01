<?php

namespace App;
use App\Agora\RtcTokenBuilder;
use Carbon\Carbon;
use Illuminate\Support\Str;
// use App\Traits\DetaTimeTrait;
use App\Agora\code2\RtcTokenBuilder2;
use Illuminate\Support\Facades\Log;

trait AgoraToken
{
    // use DetaTimeTrait;
    
    public function generateAgoraToken($uuid)
    {
        // Get the value of the environment variable AGORA_APP_ID.
        $appId = env('AGORA_APP_ID');
        // Get the value of the environment variable AGORA_APP_CERTIFICATE.
        $appCertificate = env('AGORA_APP_CERTIFICATE');
        // $uuid = Str::uuid()->toString();
        $channelName = 'channel_'.time().'_'.$uuid;
        $uid = 0;
        $tokenExpirationInSeconds = 24*7*60;
        $currentTimestamp = now()->timestamp;//carbon::create($datetime)->timestamp;
        $privilegeExpirationInSeconds = $currentTimestamp + $tokenExpirationInSeconds;
        // Generate Token
        $agoraToken = RtcTokenBuilder2::buildTokenWithUid($appId, $appCertificate, $channelName, $uid, RtcTokenBuilder2::ROLE_PUBLISHER, $privilegeExpirationInSeconds);
        $return['uuid'] = $uuid;
        $return['channel_id'] = $channelName;
        $return['token'] = $agoraToken;
        $return['expires_at'] = $privilegeExpirationInSeconds;
        return $return;
    }
}
