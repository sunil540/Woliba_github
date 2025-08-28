<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void
    {
        Schema::create('user_wellness_interests', function (Blueprint $table) {
            $table->id();
            $table->foreignId('user_id')
                  ->constrained('users')
                  ->cascadeOnDelete();
            $table->foreignId('wellness_interest_id')
                  ->constrained('wellness_interests')
                  ->cascadeOnDelete();

            $table->timestamps();

            // prevent duplicates per user
            $table->unique(['user_id', 'wellness_interest_id'], 'user_interest_unique');
            $table->index('wellness_interest_id');
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('user_wellness_interests');
    }
};
