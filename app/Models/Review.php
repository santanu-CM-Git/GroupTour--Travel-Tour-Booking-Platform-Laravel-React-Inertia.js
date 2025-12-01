<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\SoftDeletes;

class Review extends Model
{
    use SoftDeletes;
    //
    protected $perPage = 10;
    
    protected $fillable = [
        'customer_id',
        'agent_id',
        'package_id',
        'star',
        'message'
    ];

    // public function user() {
    //     return $this->belongsTo(User::class,'user_id','id');
    // }

    public function customer () {
        return $this->belongsTo(Customer::class,'customer_id','id');
    }

    public function agent() {
        return $this->belongsTo(Agent::class,'agent_id','id');
    }

    public function package () {
        return $this->belongsTo(Package::class,'package_id','id');
    }


}
