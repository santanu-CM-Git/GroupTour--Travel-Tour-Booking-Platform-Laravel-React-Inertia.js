<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class AgentNotification extends Model
{
    //
    protected $perPage = 10;
    
    protected $fillable = [
        'agent_id',
        'title',
        'description'
    ];

    public function agent () {
        return $this->belongsTo(Agent::class,'agent_id','id');
    }
}
