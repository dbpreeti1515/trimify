<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class FitzoneIntroduction extends Model
{
    use HasFactory;
    protected $fillable = ['fitzone_id','description'];
}
