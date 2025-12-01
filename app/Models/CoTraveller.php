<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class CoTraveller extends Model
{
    //
    protected $perPage = 10;

    protected $fillable = [
        'customer_id',
        'booking_id',
        'name',
        'country_code',
        'phone_no'
    ];

    // public function user () {
    //     return $this->belongsTo(User::class,'user_id','id');
    // }

    public function customer () {
        return $this->belongsTo(Customer::class,'customer_id','id');
    }

    public function booking () {
        return $this->belongsTo(Booking::class,'booking_id','id');
    }

}
