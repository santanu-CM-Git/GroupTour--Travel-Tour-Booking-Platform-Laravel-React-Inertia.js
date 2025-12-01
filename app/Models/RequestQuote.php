<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class RequestQuote extends Model
{
    //
    protected $perPage = 10;

    protected $fillable = [
        'customer_id',
        'location_id',
        'location',
        'sdate',
        'edate',
        'edults',
        'kids',
        'agent_ids'
    ];

    protected $casts = [
        'agent_ids' => 'array',   // Laravel decodes JSON to array
    ];

    // public function user () {
    //     return $this->belongsTo(User::class,'user_id','id');
    // }

    public function customer () {
        return $this->belongsTo(Customer::class,'customer_id','id');
    }

    public function request_quotes_lead () {
        return $this->hasMany(QuotesLead::class,'request_quotes_id','id');
    }

    public function location_data () {
        return $this->belongsTo(Location::class,'location_id','id');
    }



}
