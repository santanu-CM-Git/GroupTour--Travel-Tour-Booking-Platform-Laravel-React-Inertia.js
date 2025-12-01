<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class QuotesLead extends Model
{
    //
    protected $perPage = 10;

    protected $fillable = [
        'request_quotes_id',
        'agent_id',
        'sub_agent_id',
        'package_id'
    ];

    public function customer () {
        return $this->belongsTo(Customer::class,'customer_id','id');
    }

    public function agent () {
        return $this->belongsTo(Agent::class,'agent_id','id');
    }

    // public function user () {
    //     return $this->belongsTo(User::class,'user_id','id');
    // }

    public function package () {
        return $this->belongsTo(Package::class,'package_id','id');
    }

    public function request_quote () {
        return $this->belongsTo(RequestQuote::class,'request_quotes_id','id');
    }

}
