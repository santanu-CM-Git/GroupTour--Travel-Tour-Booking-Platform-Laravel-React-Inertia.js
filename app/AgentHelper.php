<?php

namespace App;
use Illuminate\Support\Facades\Auth;

trait AgentHelper
{
    //
    /**
     * Get agent_id and sub_agent_id from authenticated agent
     * 
     * @return array
     */
    public function getAgentIds()
    {
        $agent = auth()->user();

        if (!$agent) {
            return ['error' => true,'message' => 'Unauthorized','agent_id' => null,'sub_agent_id' => null];
        }

        if ($agent->parent_id !== null) {
            // This is a sub-agent
            return ['error' => false,'agent_id' => $agent->parent_id,'sub_agent_id' => $agent->id , 'agent' => $agent];
        } else {
            // This is a main agent
            return ['error' => false,'agent_id' => $agent->id,'sub_agent_id' => null , 'agent' => $agent];
        }
    }
}
