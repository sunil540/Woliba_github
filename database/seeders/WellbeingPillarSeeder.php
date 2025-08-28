<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\WellbeingPillar;

class WellbeingPillarSeeder extends Seeder
{
    public function run(): void
    {
        WellbeingPillar::query()->upsert([
            ['name' => 'Physical'],
            ['name' => 'Mental'],
            ['name' => 'Social'],
            ['name' => 'Financial'],
            ['name' => 'Emotional'],
        ], ['name']);
    }
}
