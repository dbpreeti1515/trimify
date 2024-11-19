<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class ApproveNonApproveFood extends Model
{
    use HasFactory;
    protected $fillable = ['food_name','food_category_id','approval_status','program_id'];

    public function category()
    {
        return $this->belongsTo(FoodCategory::class, 'food_category_id');
    }
}
