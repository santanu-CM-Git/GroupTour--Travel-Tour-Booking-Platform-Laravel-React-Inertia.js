<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\SoftDeletes;

class Package extends Model
{
    use SoftDeletes;
    protected $perPage = 10;

    protected $fillable = [
        'agent_id',
        'sub_agent_id',
        'customer_id',
        'name',
        'location',
        'location_id',
        'description',
        'cover_photo',
        'seat_slots',
        'booked_slots',
        'price',
        'discounted_price',
        'children_price',
        'date_type',  //o:fixed date 1:custom date
        'start_date',
        'end_date',
        'itinerary',
        'refund',
        'document',
        'package_inclusion',
        'package_exclusion',
        'status'
    ];



    protected $casts = [
        'start_date' => 'date',
        'end_date' => 'date',
        'itinerary' => 'array',   // Laravel decodes JSON to array
        'refund' => 'array',      // Laravel decodes JSON to array
        // 'date_type' => 'boolean',
    ];

    protected $appends = ['cover_photo_url'];

    public function getCoverPhotoUrlAttribute()
    {
        if ($this->cover_photo) {
            return asset('storage/' . $this->cover_photo);
        }
        return null;
    }

    public function getDocumentUrlAttribute()
    {
        if ($this->document) {
            return asset('storage/' . $this->document);
        }
        return null;
    }

    public function getItineraryAttribute($value)
    {
        // Decode JSON into an array
        $itinerary = json_decode($value, true);

        // Check if it's a valid array
        if (!is_array($itinerary)) {
            return [];
        }

        // Iterate and modify image paths
        foreach ($itinerary as &$day) {
            if (!empty($day['images']) && is_array($day['images'])) {
                $day['images'] = array_map(function ($imagePath) {
                    // Remove possible slashes or clean up paths if necessary
                    $imagePath = ltrim(str_replace('\\', '/', $imagePath), '/');
                    return asset('storage/' . $imagePath);
                }, $day['images']);
            }
        }

        return $itinerary;
    }


    /***
     * Relationship
     *
     *
     */

     public function agent() {
        return $this->belongsTo(Agent::class,'agent_id','id');
     }

     public function customer () {
        return $this->belongsTo(Customer::class,'customer_id','id');
     }

     public function location () {
        return $this->belongsTo(Location::class,'location_id','id');
     }

     public function location_data () {
        return $this->belongsTo(Location::class,'location_id','id');
     }

     public function bookings () {
        return $this->hasMany(Booking::class,'package_id','id');
     }

     public function reviews () {
        return $this->hasMany(Review::class,'package_id','id');
     }

     public function request_quotes_lead () {
        return $this->hasMany(QuotesLead::class,'package_id','id');
     }


}
