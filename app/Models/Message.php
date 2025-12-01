<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Message extends Model
{
    //
    protected $fillable = [
        'customer_id',
        'agent_id',
        'last_message',
        'uuid',
        'agora_channel_id',
        'agora_token'
    ];

    public function customer()
    {
        return $this->belongsTo(Customer::class);
    }
    public function agent()
    {
        return $this->belongsTo(Agent::class);
    }
    public function subagent()
    {
        return $this->belongsTo(Agent::class,'sub_agent_id','id');
    }


}
