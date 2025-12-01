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
        Schema::create('packages', function (Blueprint $table) {
            $table->id();
            $table->unsignedBigInteger('agent_id');
            $table->unsignedBigInteger('sub_agent_id')->nullable();
            $table->unsignedBigInteger('customer_id')->nullable();
            $table->string('name')->nullable();
            $table->string('location')->index();
            $table->foreignId('location_id')->constant('locations','id')->onDelete('cascade');
            $table->text('description')->nullable();
            $table->string('cover_photo')->nullable();
            $table->integer('seat_slots')->default(0)->nullable();
            $table->integer('booked_slots')->nullable()->default(0);
            $table->double('price',8,2)->default(0.00);
            $table->double('discounted_price',8,2)->default(0.00);
            $table->double('children_price',8,2)->default(0.00);
            $table->boolean('date_type')->default(0);   //0:fixed date 1:custom date
            $table->date('start_date')->nullable();
            $table->date('end_date');
            $table->json('itinerary');
            $table->json('refund');
            $table->text('document');
            $table->text('package_inclusion');
            $table->text('package_exclusion');
            $table->enum('status',['Active','Inactive']);
            $table->timestamps();
            $table->softDeletes();

            // Add foreign key constraint for parent_id
            $table->foreign('agent_id')->references('id')->on('agents')->onDelete('cascade');
            $table->foreign('sub_agent_id')->references('id')->on('agents')->onDelete('cascade');
            $table->foreign('customer_id')->references('id')->on('customers')->onDelete('cascade');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('bookings');
        Schema::dropIfExists('packages');
        Schema::dropIfExists('coupons');
    }
};
