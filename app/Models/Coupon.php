<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\SoftDeletes;

class Coupon extends Model
{
    use SoftDeletes;
    //
    protected $perPage = 10;
    
    protected $fillable = [
        'coupon_code',
        'coupon_type',
        'discount_unit',
        'user_type',     // 'new_user','all_user'
        'sdate',
        'edate',
        'available_for',
        'applied',
        'status',
    ];


}
