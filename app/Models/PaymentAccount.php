<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class PaymentAccount extends Model
{
    //
    protected $fillable = [
        'agent_id',
        'agent_name',
        'bank_account_no',
        'ifsc_code',
        'bank_name',
        'branch_name',
        'account_holder_name',
        'account_type',
        'email',
        'phone_no',
        'street',
        'street2',
        'state',
        'city',
        'pincode',
        'country',
        'pan',
        'gst',
        'contactId',
        'fundAccountId',
        'razorpayAccountId'
    ];

    public function user () {
        return $this->hasOne(User::class,'agent_id','id');
    }
}
