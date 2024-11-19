<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Nutrition extends Model
{
    use HasFactory;

    protected $fillable = ['nutrition_title','nutri_img_url','nutri_description','protein_in_gm','carbs_in_gm','calories_in_gm','fats_in_gm'];
}
