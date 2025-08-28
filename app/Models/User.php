<?php

namespace App\Models;

use Laravel\Sanctum\HasApiTokens;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;

class User extends Authenticatable
{
    use HasApiTokens, HasFactory, Notifiable;

    protected $fillable = [
        'first_name',
        'last_name',
        'name',
        'email',
        'password',
        'dob',
        'contact_number',
        'confirmation_flag',
        'registration_complete',
    ];

    public function wellnessInterests()
    {
        return $this->belongsToMany(\App\Models\WellnessInterest::class, 'user_wellness_interests')
                    ->withTimestamps();
    }

    
    public function wellbeingPillars()
    {
        return $this->belongsToMany(\App\Models\WellbeingPillar::class, 'user_wellbeing_pillars', 'user_id', 'wellbeing_pillar_id')
                    ->withTimestamps();
    }

    
    public function pillars()
    {
        return $this->wellbeingPillars();
    }

    protected $hidden = [
        'password',
        'remember_token',
    ];

    
    protected $casts = [
        'email_verified_at' => 'datetime',
        'password' => 'hashed',
    ];
}
