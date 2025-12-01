<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Laravel\Sanctum\HasApiTokens;
use Illuminate\Notifications\Notifiable;
use Illuminate\Database\Eloquent\SoftDeletes;

class Customer extends Authenticatable
{
    //
    use HasFactory, HasApiTokens, Notifiable, SoftDeletes;
    protected $perPage = 10;

    protected $guard = 'customer'; // If you have multi-auth (guards)

    protected $fillable = [
        'user_id',
        'country_code',
        'mobile',
        'first_name',
        'last_name',
        'address',
        'lat',
        'long',
        'country',
        'profile_photo',
        'fcm'
    ];

    protected $hidden = [
        'remember_token',
    ];

    protected $casts = [
        'email_verified_at' => 'datetime',
        // Laravel 10+ supports the 'hashed' cast if you want it.
        // 'password' => 'hashed',
    ];

    protected $appends = ['profile_photo_url','full_name'];


    /**
     * Accessor example (Optional)
     */
    public function getFullNameAttribute()
    {
        return "{$this->first_name} {$this->last_name}";
    }



    public function getProfilePhotoUrlAttribute()
    {
        if ($this->profile_photo) {
            return asset('storage/' . $this->profile_photo);
        }
        return asset('storage/uploads/profile.png');
        // return asset('uploads/profile.png'); // Optional default image
    }


    public function user() {
        return $this->belongsTo(User::class,'user_id','id');
    }

    public function bookings () {
        return $this->hasMany(Booking::class,'customer_id','id');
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

    public function search_history () {
        return $this->hasMany(SearchHistory::class,'customer_id','id');
    }


}
