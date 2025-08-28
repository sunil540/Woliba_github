<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class WellnessInterest extends Model
{
    protected $fillable = ['name'];

    public function users()
    {
        return $this->belongsToMany(User::class, 'user_wellness_interests')
                    ->withTimestamps();
    }
}
