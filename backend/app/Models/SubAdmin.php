<?php

namespace App\Models;

use Illuminate\Foundation\Auth\User as Authenticatable;

class SubAdmin extends Authenticatable
{
    protected $guard = 'sub_admins';
    
    protected $fillable = ['name', 'email','hospital' ,'location','phone','designation','password','status'];

}


