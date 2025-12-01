<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class UserNotification extends Model
{
    //
    protected $perPage = 10;
    
    protected $fillable = [
        'customer_id',
        'title',
        'description'
    ];

    // public function user () {
    //     return $this->belongsTo(User::class,'user_id','id');
    // }

    public function customer () {
        return $this->belongsTo(Customer::class,'customer_id','id');
    }

}
