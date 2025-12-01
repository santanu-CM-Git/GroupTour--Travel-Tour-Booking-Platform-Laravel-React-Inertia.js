<?php

namespace Database\Seeders;

use App\Models\Coupon;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class CouponSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        //
        Coupon::insert([
            [
                'coupon_code'   => 'GT-Coupon-1',
                'coupon_type'   => 'Percentage',
                'discount_unit' => '10',
                'user_type' => 'new_user',
                'sdate'     => '2025-04-01',
                'edate'     => '2025-04-01',
                'available_for' => 10,
                'applied'       => 0,
                'status'    =>  'Active',
            ],
            [
                'coupon_code'   => 'GT-Coupon-2',
                'coupon_type'   => 'Percentage',
                'discount_unit' => '5',
                'user_type' => 'all_user',
                'sdate'     => '2025-04-01',
                'edate'     => '2025-04-01',
                'available_for' => 10,
                'applied'       => 0,
                'status'    =>  'Active'
            ],
        ]);
    }
}
