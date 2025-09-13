<?php

namespace App\Console\Commands;

use App\Models\Client;
use App\Models\User;
use Illuminate\Console\Command;
use Stancl\Tenancy\Database\TenantScope;

class DebugClientData extends Command
{
    protected $signature = 'app:debug-client-data';

    protected $description = 'Print client user, client row and tenant IDs for debugging';

    public function handle(): int
    {
        $clientUser = User::whereEmail('client@efacture-maroc.com')->first();
        if (! $clientUser) {
            $this->error('client@efacture-maroc.com user not found');
            return self::FAILURE;
        }

        $this->info('Client user id: '.$clientUser->id.' tenant_id: '.(string)$clientUser->tenant_id);

        $clientRowAnyTenant = Client::withoutGlobalScope(new TenantScope())
            ->where('user_id', $clientUser->id)
            ->first();

        if (! $clientRowAnyTenant) {
            $this->error('No clients row for this user_id in any tenant');
            return self::SUCCESS;
        }

        $this->info('Client row id: '.$clientRowAnyTenant->id.' tenant_id: '.(string)$clientRowAnyTenant->tenant_id);

        return self::SUCCESS;
    }
}


