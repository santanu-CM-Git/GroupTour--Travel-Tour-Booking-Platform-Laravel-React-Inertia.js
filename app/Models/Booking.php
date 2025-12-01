<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Booking extends Model
{
    //
    protected $perPage = 10;

    protected $fillable = [
        'customer_id',
        'agent_id',
        'sub_agent_id',
        'booking_type',
        'package_id',
        'start_date',
        'end_date',
        'adult',
        'children',

        'amount',
        'coupon_code',
        'coupon_discount',
        'tax',
        'booking_fee',
        'booking_tax',
        'agency_received',
        'final_amount',
        
        'order_id',
        'transaction_no',
        'signature',
        'trf_id',
        'payment_status',
        'paid_amount',
        'status',
        'refund_condition',
        'refund_amount',
        'admin_refund_amount',
        'agent_refund_amount'
    ];

    protected $appends = ['invoice_url'];

    public function getInvoiceUrlAttribute()
    {
        return route('invoice.view', ['booking_id'=>$this->id]);
    }

    // public function user () {
    //     return $this->belongsTo(User::class,'user_id','id');
    // }

    public function customer () {
        return $this->belongsTo(Customer::class,'customer_id','id');
    }

    public function agent () {
        return $this->belongsTo(Agent::class,'agent_id','id');
    }

    public function package () {
        return $this->belongsTo(Package::class,'package_id','id');
    }

    public function co_traveller () {
        return $this->hasMany(CoTraveller::class,'booking_id','id');
    }

    public function transactions () {
        return $this->hasMany(Transaction::class,'booking_id','id');
    }
}
