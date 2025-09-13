<?php

namespace Database\Seeders;

use App\Models\MultiTenant;
use App\Models\Role as CustomRole;
use App\Models\User;
use Carbon\Carbon;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;

class AddClientUserSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $adminUser = User::whereEmail('admin@efacture-maroc.com')->first();
        $tenant = MultiTenant::create(['tenant_username' => 'client']);
        $adminUserTenantID = session('tenant_id', null);
        $client = [
            'first_name' => 'Client',
            'last_name' => 'Invoice',
            'email' => 'client@efacture-maroc.com',
            'email_verified_at' => Carbon::now(),
            'password' => Hash::make('123456'),
            'tenant_id' => $tenant->id,
        ];

        $client = User::create($client);
        $client->client()->create([
            'user_id' => $client->id,
            'postal_code' => '20000',
          
            'tenant_id' => $client->tenant_id,
        ]);
        $client->assignRole(CustomRole::ROLE_CLIENT);
    }
}
