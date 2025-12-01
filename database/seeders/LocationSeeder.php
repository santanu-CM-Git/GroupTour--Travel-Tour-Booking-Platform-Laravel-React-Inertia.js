<?php

namespace Database\Seeders;

use App\Models\Location;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class LocationSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        //
        Location::insert([
            [
                'name'  => 'Jammu & Kashmir',
                'image' => 'locations/kashmir.jpg',
                'backgroud_image' => 'locations/kashmir.jpg',
                'country'  => 'India',
                'latitude' => '33.325225',
                'longitude' => '75.290005'
            ],
            [
                'name' => 'Leh & Ladakh',
                'image' => 'locations/ladakh.jpg',
                'backgroud_image' => 'locations/ladakh.jpg',
                'country'  => 'India',
                'latitude' => '34.193846',
                'longitude' => '77.577111'
            ],
            [
                'name' => 'Manali',
                'image' => 'locations/manali.jpg',
                'backgroud_image' => 'locations/manali.jpg',
                'country'  => 'India',
                'latitude' => '32.244203',
                'longitude' => '77.192934'
            ],
            [
                'name' => 'Singapore',
                'image' => 'locations/singapore.jpg',
                'backgroud_image' => 'locations/singapore.jpg',
                'country'  => 'Singapore',
                'latitude' => '1.340037',
                'longitude' => '103.997216'
            ]


        ]);
    }
}
