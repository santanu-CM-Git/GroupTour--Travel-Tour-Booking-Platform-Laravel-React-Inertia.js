<?php

namespace App;
use Illuminate\Support\Facades\Auth;

trait UserHelper
{
    //
    public function getAuthenticatedUser()
    {
        $customer = Auth::user();

        if (!$customer) {
            return ['error' => true,'message' => 'Unauthorized','user' => null];
        }

        return ['error' => false, 'customer_id'=>$customer->id, 'customer' => $customer];
    }
}
