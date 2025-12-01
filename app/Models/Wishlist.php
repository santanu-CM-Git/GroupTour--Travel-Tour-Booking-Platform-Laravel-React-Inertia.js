<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Wishlist extends Model
{
    //
    protected $perPage = 10;

    protected $fillable = [
        'customer_id',
        'package_id'
    ];

    // public function user () {
    //     return $this->belongsTo(Wishlist::class,'user_id','id');
    // }

    public function customer () {
        return $this->belongsTo(Customer::class,'customer_id','id');
    }

    public function package () {
        return $this->belongsTo(Package::class,'package_id','id');
    }
}
