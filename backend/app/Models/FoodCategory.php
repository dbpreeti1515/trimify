<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class FoodCategory extends Model
{
    use HasFactory;
    protected $fillable = ['name', 'image'];
       
    public function foods()
    {
        return $this->hasMany(ApproveNonApproveFood::class, 'food_category_id');
    }

    
}
