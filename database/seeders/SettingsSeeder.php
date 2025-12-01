<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use App\Models\Setting;

class SettingsSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        //
        Setting::insert([
            'app_name'      => 'Group Tour',
            'app_logo'      => '',
            'title'         => 'Group Tour',
            'sub_title'     => '',
            'meta_title'    => '',
            'meta_data'     => '',
            'meta_keyword'  => '',
            'tax'           => 18,
            'booking_fees'  => 5,
        ]);
    }
}
