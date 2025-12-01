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
        Schema::create('request_quotes', function (Blueprint $table) {
            $table->id();
            $table->foreignId('customer_id')->constrained('customers','id')->onDelete('cascade');
            $table->foreignId('location_id')->constrained('locations','id')->onDelete('cascade');
            $table->string('location');
            $table->date('sdate');
            $table->date('edate');
            $table->integer('edults');
            $table->integer('kids');
            $table->json('agent_ids')->nullable();
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('request_quotes');
    }
};
