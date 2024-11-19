<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class WorkOutSession extends Model
{
    use HasFactory;

    protected $fillable = ['fitzone_id','title','description'];
}
