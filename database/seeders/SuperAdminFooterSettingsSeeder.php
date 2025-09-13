<?php

namespace Database\Seeders;

use App\Models\SuperAdminSetting;
use Illuminate\Database\Seeder;

class SuperAdminFooterSettingsSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $inputs = [
            [
                'key' => 'plan_expire_notification',
                'value' => '6',
            ],
            [
                'key' => 'footer_text',
                'value' => ' With years of expertise in digital solutions, <strong>eFacture Maroc</strong> is designed to simplify and
        modernize electronic invoicing for businesses across Morocco.  
        More than just a tool, we provide a secure and scalable SaaS platform to help companies save time, ensure
        compliance, and focus on growth.',
            ],
            [
                'key' => 'address',
               'value' => 'Rue Soumaya, Résidence Shehrazade 3, 5ᵉ étage, N° 22, Palmiers – Casablanca, Maroc.',

            ],
            [
                'key' => 'email',
                'value' => 'contact@efacture-maroc.com',
            ],
            [
                'key' => 'phone',
                'value' => '+212 222222222',
            ],
            [
                'key' => 'facebook_url',
                'value' => 'https://www.facebook.com/efacture-maroc/',
            ],
            [
                'key' => 'twitter_url',
                'value' => 'https://twitter.com/efacture-maroc?lang=en',
            ],
            [
                'key' => 'youtube_url',
                'value' => 'https://www.youtube.com/?hl=en',
            ],
            [
                'key' => 'linkedin_url',
                'value' => 'https://www.linkedin.com/organization-guest/company/efacture-maroc',
            ],
        ];

        foreach ($inputs as $input) {
            SuperAdminSetting::create($input);
        }
    }
}
