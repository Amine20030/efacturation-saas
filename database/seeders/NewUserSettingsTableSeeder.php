<?php

namespace Database\Seeders;

use App\Models\UserSetting;
use Illuminate\Database\Seeder;

class NewUserSettingsTableSeeder extends Seeder
{
    /**
     * Run the database seeds.
     *
     * @return void
     */ 
    public function run()
    {
        $imageUrl = 'assets/images/efacture.png';
        $faviconImageUrl = 'images/favicon.png';

        UserSetting::create([
            'key' => 'app_name', 'value' => 'efacture-maroc',
        ]);
        UserSetting::create([
            'key' => 'app_logo', 'value' => $imageUrl,
        ]);
        UserSetting::create([
            'key' => 'company_name', 'value' => 'efacture-maroc',
        ]);
        UserSetting::create([
            'key' => 'country_code', 'value' => 'MA',
        ]);
        UserSetting::create([
            'key' => 'company_phone', 'value' => '6111111111',
        ]);
        UserSetting::create([
            'key' => 'date_format', 'value' => 'Y.m.d',
        ]);
        UserSetting::create([
            'key' => 'time_zone', 'value' => 'Africa/Casablanca',
        ]);
        UserSetting::create([
            'key' => 'favicon_icon',
            'value' => $faviconImageUrl,
        ]);
    }
}
