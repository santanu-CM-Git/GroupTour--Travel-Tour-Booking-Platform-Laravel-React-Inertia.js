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
        Schema::create('agents', function (Blueprint $table) {
            $table->id();
            $table->foreignId('user_id')->constrained('users','id')->onDelete('cascade');
            $table->string('country_code');
            $table->string('mobile')->unique();
            $table->string('name')->nullable();
            $table->string('tag_line')->nullable();
            $table->text('address')->nullable();
            $table->string('lat')->nullable();
            $table->string('long')->nullable();
            $table->string('country')->nullable();
            $table->string('email')->nullable();
            $table->string('website_url')->nullable();
            $table->string('google_profile')->nullable();
            $table->string('fb_profile')->nullable();
            $table->string('profile_photo')->nullable();
            $table->string('cover_photo')->nullable();

            $table->unsignedBigInteger('parent_id')->nullable();
            $table->string('fcm')->nullable();
            $table->rememberToken();
            $table->timestamps();
            $table->softDeletes();

            // Add foreign key constraint for parent_id
            $table->foreign('parent_id')->references('id')->on('agents')->onDelete('cascade');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('agents');
    }
};
