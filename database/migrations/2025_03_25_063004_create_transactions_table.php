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
        Schema::create('transactions', function (Blueprint $table) {
            $table->id();
            $table->foreignId('customer_id')->constrained('customers','id')->onDelete('cascade');
            $table->foreignId('agent_id')->constrained('agents','id')->onDelete('cascade');
            $table->foreignId('booking_id')->nullable()->constrained('bookings','id')->onDelete('cascade');
            $table->string('purpose');
            $table->enum('type',['credit','debit'])->default('credit');
            $table->double('amount',8,2)->default(0.00);
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('transactions');
    }
};
