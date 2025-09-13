<?php

namespace Database\Seeders;

use App\Models\AdminTestimonial;
use Illuminate\Database\Seeder;

class AdminTestimonialSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $input = [
            [
                'name' => 'Sara Benali',
                'description' => 'eFacture Maroc has helped me structure my business by organizing client details and keeping track of late payments. The mobile app is incredibly simple and easy to use. ',
                'position' => 'Founder, Casablanca Creative Studio',
            ],
            [
                'name' => 'Youssef El Amrani',
                'description' => 'I have been using eFacture Maroc for two of my small businesses over the past few years. It is the most customizable and user-friendly invoicing software I’ve come across, with exceptional customer support.',
                'position' => 'Director, Atlas Homes Solutions',
            ],
            [
                'name' => 'Laila Bennis',
                'description' => 'It goes without saying: first impressions matter a lot for any business. Whether it’s showing how professional or reliable you are, it all starts with the first email you send.',
                'position' => 'Director of Sales, Atlas Power Solutions',
            ],
        ];

        foreach ($input as $testimonial) {
            AdminTestimonial::create($testimonial);
        }
    }
}
