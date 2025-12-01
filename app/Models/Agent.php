<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Laravel\Sanctum\HasApiTokens;
use Illuminate\Notifications\Notifiable;
use Illuminate\Database\Eloquent\SoftDeletes;

class Agent extends Authenticatable
{
    use HasFactory, HasApiTokens, Notifiable, SoftDeletes;
    protected $perPage = 10;

    protected $guard = 'agent'; // If you have multi-auth (guards)

    protected $fillable = [
        'user_id',
        'country_code',
        'mobile',
        'name',
        'tag_line',
        'address',
        'lat',
        'long',
        'country',
        'email',
        'website_url',
        'google_profile',
        'fb_profile',
        'profile_photo',
        'cover_photo',
        'agent_type',     // Duplicate removed
        'parent_id',
        'access',
        'fcm'
    ];

    protected $hidden = [
        'remember_token',
    ];


    protected $casts = [
        'access' => 'array',
        'email_verified_at' => 'datetime', // optional if you have this
    ];

    /**
     * Relationships
     */
    public function user () {
        return $this->belongsTo(User::class,'user_id','id');
    }

    public function parent()
    {
        return $this->belongsTo(Agent::class, 'parent_id');
    }

    public function children()
    {
        return $this->hasMany(Agent::class, 'parent_id');
    }

    public function packages () {
        return $this->hasMany(Package::class,'agent_id','id');
    }

    public function bookings () {
        return $this->belongsToMany(Booking::class,'agent_id','id');
    }

    public function reviews () {
        return $this->hasMany(Review::class,'agent_id','id');
    }

    public function request_quotes_lead () {
        return $this->hasMany(QuotesLead::class,'agent_id','id');
    }

    public function user_type () {
        return $this->hasOne(AgentsUserType::class,'agent_id','id');
    }

    public function transactions () {
        return $this->hasMany(Transaction::class,'agent_id','id');
    }

    public function agent_payment_account () {
        return $this->hasOne(PaymentAccount::class,'agent_id','id');
    }



    protected $appends = ['profile_photo_url', 'cover_photo_url'];

    public function getProfilePhotoUrlAttribute()
    {
        if ($this->profile_photo) {
            return asset('storage/' . $this->profile_photo);
        }
        return asset('default/profile.png'); // Optional default image
    }

    public function getCoverPhotoUrlAttribute()
    {
        if ($this->cover_photo) {
            return asset('storage/' . $this->cover_photo);
        }
        return asset('default/cover.png'); // Optional default image
    }


    public function setNameAttribute($value)
    {
        $this->attributes['name'] = ucfirst($value);
    }
}
