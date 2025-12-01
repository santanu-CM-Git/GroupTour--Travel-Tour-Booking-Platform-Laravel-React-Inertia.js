<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Setting extends Model
{
    //
    protected $perPage = 10;
    
    protected $fillable = [
        'app_name',
        'app_logo',
        'title',
        'sub_title',
        'meta_title',
        'meta_keyword',
        'meta_data',
        'tax',
        'booking_fees'
    ];


}
