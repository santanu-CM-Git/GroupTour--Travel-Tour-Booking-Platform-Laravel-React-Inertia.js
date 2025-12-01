<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Laravel\Sanctum\HasApiTokens;
use Illuminate\Notifications\Notifiable;
use Illuminate\Database\Eloquent\SoftDeletes;

class User extends Authenticatable
{
    use HasFactory, HasApiTokens, Notifiable, SoftDeletes;
    protected $perPage = 10;
    /**
     * The attributes that are mass assignable.
     *
     * @var list<string>
     */
    protected $fillable = [
        'country_code',
        'mobile',
        'user_type',        //customer,agent,both
        'last_login_as',    //customer,agent
        'password',
    ];

    /**
     * The attributes that should be hidden for serialization.
     *
     * @var list<string>
     */
    protected $hidden = [
        'password',
        'remember_token',
    ];

    /**
     * The attributes that should be cast.
     *
     * @var array<string, string>
     */

    public function customer () {
        return $this->hasOne(Customer::class,'user_id','id');
    }

    public function agent () {
        return $this->hasOne(Agent::class,'agent_id','id');
    }

    public function bookings () {
        return $this->belongsToMany(Booking::class,'user_id');
    }

    public function reviews () {
        return $this->belongsToMany(Review::class,'user_id','id');
    }

    public function wishlist () {
        return $this->hasMany(Wishlist::class,'user_id','id');
    }

    public function request_quotes_lead () {
        return $this->hasMany(QuotesLead::class,'user_id','id');
    }

    public function co_traveller () {
        return $this->hasMany(CoTraveller::class,'user_id','id');
    }

    public function transactions () {
        return $this->hasMany(Transaction::class,'user_id','id');
    }

}
