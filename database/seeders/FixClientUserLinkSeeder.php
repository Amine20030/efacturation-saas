<?php

namespace Database\Seeders;

use App\Models\Client;
use App\Models\User;
use Illuminate\Database\Seeder;

class FixClientUserLinkSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $clientUser = User::whereEmail('client@efacture-maroc.com')->first();
        $adminUser = User::whereEmail('admin@efacture-maroc.com')->first();

        if (! $clientUser || ! $adminUser) {
            return;
        }

        $clientRow = Client::where('user_id', $adminUser->id)->first();
        if ($clientRow) {
            $clientRow->user_id = $clientUser->id;
            $clientRow->save();
        }
    }
}


