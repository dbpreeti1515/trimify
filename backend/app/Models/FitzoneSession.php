<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class FitzoneSession extends Model
{
    use HasFactory;
    protected $fillable = ['fitzone_id','workoutcat_id','title','description','video'];
}
