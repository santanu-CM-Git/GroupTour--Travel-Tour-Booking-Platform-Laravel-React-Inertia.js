<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('quotes_leads', function (Blueprint $table) {
            $table->id();
            $table->foreignId('request_quotes_id')->constrained('request_quotes','id')->onDelete('cascade');
            $table->foreignId('agent_id')->constrained('agents','id')->onDelete('cascade');
            $table->foreignId('sub_agent_id')->nullable()->constrained('agents','id')->onDelete('cascade');
            $table->foreignId('package_id')->constrained('packages','id')->onDelete('cascade');
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('quotes_leads');
    }
};
