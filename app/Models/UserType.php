<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class UserType extends Model
{
    //
    protected $perPage = 10;
    
    protected $fillable = [
        'agent_id',
        'name',
        'permission'
    ];

    protected $casts = [
        'permission' => 'array'
    ];

    public function agent () {
        return $this->belongsTo(Agent::class,'agent_id','id');
    }

    public function agent_user_type () {
        return $this->hasMany(AgentsUserType::class,'user_type_id','id');
    }

}
