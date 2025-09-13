<?php

namespace App\Console\Commands;

use App\Models\Client;
use App\Models\User;
use Illuminate\Console\Command;

class FixClientLink extends Command
{
    /**
     * The name and signature of the console command.
     *
     * @var string
     */
    protected $signature = 'app:fix-client-link';

    /**
     * The console command description.
     *
     * @var string
     */
    protected $description = 'Repair client row to link to the correct client user';

    /**
     * Execute the console command.
     */
    public function handle(): int
    {
        $clientUser = User::whereEmail('client@efacture-maroc.com')->first();
        $adminUser = User::whereEmail('admin@efacture-maroc.com')->first();

        if (! $clientUser || ! $adminUser) {
            $this->error('Required users not found.');
            return self::FAILURE;
        }

        $row = Client::where('user_id', $adminUser->id)->first();
        if (! $row) {
            $this->info('No client row linked to admin was found. Nothing to change.');
            return self::SUCCESS;
        }

        $row->user_id = $clientUser->id;
        // ensure tenant consistency so BelongsToTenant scope resolves
        $row->tenant_id = $clientUser->tenant_id;
        $row->save();

        $this->info('Client row successfully linked to client user.');
        return self::SUCCESS;
    }
}


