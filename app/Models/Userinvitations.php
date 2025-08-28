<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Userinvitations extends Model
{
    protected $table = "user_invitations";
    
    protected $fillable = [
        'first_name',
        'last_name',
        'email',
    ];
}
