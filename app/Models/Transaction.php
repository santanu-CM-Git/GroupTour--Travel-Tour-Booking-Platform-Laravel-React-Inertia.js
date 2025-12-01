<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Transaction extends Model
{
    //
    protected $perPage = 10;
    
    protected $fillable = [
        'customer_id',
        'agent_id',
        'booking_id',
        'purpose',
        'type',
        'amount'
    ];

    // public function user () {
    //     return $this->belongsTo(User::class,'user_id','id');
    // }

    public function customer () {
        return $this->belongsTo(Customer::class,'customer_id','id');
    }

    public function agent () {
        return $this->belongsTo(Agent::class,'agent_id','id');
    }

    public function booking () {
        return $this->belongsTo(Booking::class,'booking_id','id');
    }

}
