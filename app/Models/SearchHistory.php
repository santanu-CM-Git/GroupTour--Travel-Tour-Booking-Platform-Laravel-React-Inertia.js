<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class SearchHistory extends Model
{
    //
    use HasFactory;
    protected $perPage = 10;

    protected $fillable = [
        'customer_id',
        'string',
        'location',
        'location_name'
    ];

    public function customer () {
        return $this->belongsTo(Customer::class,'customer_id','id');
    }

    public function location () {
        return $this->belongsTo(Location::class,'location','id');
    }


}
