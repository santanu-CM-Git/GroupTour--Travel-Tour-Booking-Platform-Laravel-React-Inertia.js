<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Location extends Model
{
    use HasFactory;
    protected $perPage = 10;
    
    protected $fillable = [
        'name',
        'image',
        'backgroud_image',
        'country',
        'latitude',
        'longitude'
    ];


    /**
     * Accessor to get full image URLs (Optional)
     */
    protected $appends = ['image_url','backgroud_image_url'];


    public function getImageUrlAttribute()
    {
        if ($this->image) {
            return asset('storage/' . $this->image);
        }
        return null;
    }

    public function getBackgroudImageUrlAttribute () {
        if ($this->backgroud_image) {
            return asset('storage/' . $this->backgroud_image);
        }
        return null;
    }

    public function package () {
        return $this->hasMany(Package::class,'location_id','id');
    }
}
