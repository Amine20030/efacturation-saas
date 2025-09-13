<?php

namespace Database\Seeders;

use App\Models\Setting;
use App\Models\User;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class AddAddressFieldsInSettingSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $user = User::role('admin')->first();

        if(!empty($user)) {
            $tenantId = $user->tenant_id;
            $settings = [
                ['key' => 'city', 'value' => 'Casablanca', 'tenant_id' => $tenantId],
                ['key' => 'state', 'value' => 'Casablanca-Settat', 'tenant_id' => $tenantId],
                ['key' => 'country', 'value' => 'Maroc', 'tenant_id' => $tenantId],
                ['key' => 'zipcode', 'value' => '20000', 'tenant_id' => $tenantId],
                ['key' => 'fax_no', 'value' => '+212 5XXXXXXX', 'tenant_id' => $tenantId],
                ['key' => 'show_additional_address_in_invoice', 'value' => 0, 'tenant_id' => $tenantId],
            ];
            foreach ($settings as $setting) {
                Setting::create($setting);
            }
        }
    }
}
