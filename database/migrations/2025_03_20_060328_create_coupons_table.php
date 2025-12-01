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
        Schema::create('coupons', function (Blueprint $table) {
            $table->id();
            $table->string('coupon_code');
            $table->enum('coupon_type',['flat','percentage'])->default('percentage');
            $table->double('discount_unit',8,2)->default(0.00);
            $table->enum('user_type',['new_user','all_user'])->default('all_user');
            $table->date('sdate')->nullable();
            $table->date('edate')->nullable();
            $table->enum('status',['Active','Inactive'])->default('Active');
            $table->integer('available_for')->default(0);  // total
            $table->integer('applied')->default(0);         // applied
            $table->timestamps();
            $table->softDeletes();


        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('coupons');
    }
};
