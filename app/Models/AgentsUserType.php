<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class AgentsUserType extends Model
{
    //
    protected $perPage = 10;
    
    protected $fillable = [
        'agent_id',
        'user_type_id'
    ];

    public function agent () {
        return $this->belongsTo(Agent::class,'agent_id','id');
    }

    public function user_type () {
        return $this->belongsTo(UserType::class,'user_type_id','id');
    }

}
