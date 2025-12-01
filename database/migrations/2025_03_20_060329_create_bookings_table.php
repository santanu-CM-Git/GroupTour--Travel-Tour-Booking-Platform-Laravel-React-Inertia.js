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
        Schema::create('bookings', function (Blueprint $table) {
            $table->id();
            $table->unsignedBigInteger('customer_id');
            $table->unsignedBigInteger('agent_id');
            $table->unsignedBigInteger('sub_agent_id')->nullable();
            $table->enum('booking_type',['App','Website','Offline','Others'])->default('App');
            $table->unsignedBigInteger('package_id');
            $table->date('start_date')->nullable();
            $table->date('end_date')->nullable();
            $table->integer('adult')->default(0);
            $table->integer('children')->default(0);
            
            $table->double('amount',8,2)->default(0.00);
            $table->unsignedBigInteger('coupon_code')->nullable();
            $table->double('coupon_discount',8,2)->nullable()->default(0.00);
            $table->double('tax',8,2)->default(0.00);
            $table->double('booking_fee',8,2)->default(0.00);
            $table->double('booking_tax',8,2)->default(0.00);
            $table->double('agency_received',8,2)->default(0.00);
            $table->double('final_amount',8,2)->default(0.00);
            
            $table->string('order_id')->nullable();
            $table->string('transaction_no')->nullable();
            $table->string('signature')->nullable();
            $table->string('trf_id')->nullable();
            $table->enum('payment_status',['full','partisal'])->default('full');
            $table->double('paid_amount',8,2)->nullable()->default(0.00);
            $table->enum('status', ['pending', 'accepted', 'cancelled', 'rejected'])->default('pending');
            $table->string('refund_condition')->nullable();
            $table->double('refund_amount',8,2)->nullable()->default(0.00);
            $table->string('admin_refund_amount')->nullable();
            $table->string('agent_refund_amount')->nullable();
            $table->timestamps();

            // Add foreign key constraint for parent_id
            $table->foreign('customer_id')->references('id')->on('customers')->onDelete('cascade');
            $table->foreign('agent_id')->references('id')->on('agents')->onDelete('cascade');
            $table->foreign('sub_agent_id')->references('id')->on('agents')->onDelete('cascade');
            $table->foreign('package_id')->references('id')->on('packages')->onDelete('cascade');
            $table->foreign('coupon_code')->references('id')->on('coupons')->onDelete('cascade');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('bookings');
    }
};
