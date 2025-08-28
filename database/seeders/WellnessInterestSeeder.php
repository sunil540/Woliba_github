<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\WellnessInterest;

class WellnessInterestSeeder extends Seeder
{
    public function run(): void
    {
        WellnessInterest::query()->upsert([
            ['name' => 'Yoga'],
            ['name' => 'Meditation'],
            ['name' => 'Fitness'],
            ['name' => 'Nutrition'],
        ], ['name']); 
    }
}
