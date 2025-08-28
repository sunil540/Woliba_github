<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void
    {
        Schema::create('user_wellbeing_pillars', function (Blueprint $table) {
            $table->id();
            $table->foreignId('user_id')
                  ->constrained('users')
                  ->cascadeOnDelete();
            $table->foreignId('wellbeing_pillar_id')
                  ->constrained('wellbeing_pillars')
                  ->cascadeOnDelete();

            $table->timestamps();

            // prevent duplicates per user
            $table->unique(['user_id', 'wellbeing_pillar_id'], 'user_pillar_unique');
            $table->index('wellbeing_pillar_id');
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('user_wellbeing_pillars');
    }
};
