<?php

namespace Database\Seeders;

use App\Models\Admin;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class AdminSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        //
        Admin::create([
            'name' => 'Admin',
            'mobile' => '',
            'email' => 'admin@admin.com',
            'password' => bcrypt('12345678'),
            'fcm' => '',
            'created_at' => now(),
            'updated_at' => now()
        ]);
    }
}
