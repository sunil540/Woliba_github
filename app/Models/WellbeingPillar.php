<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class WellbeingPillar extends Model
{
    protected $fillable = ['name'];

    public function users()
    {
        return $this->belongsToMany(User::class, 'user_wellbeing_pillars')
                    ->withTimestamps();
    }
}
