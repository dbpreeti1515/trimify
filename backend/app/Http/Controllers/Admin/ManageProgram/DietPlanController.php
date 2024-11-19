<?php

namespace App\Http\Controllers\Admin\ManageProgram;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\DietPlan;
use Illuminate\Support\Facades\Redis;
use Illuminate\Support\Facades\Validator;

class DietPlanController extends Controller
{
    public function AddDietMeal(Request $request){

        $validator = Validator::make($request->all(), [
            'week' => 'required|string',
            'day' => 'required|string',
            'meal' => 'required|string',
            'food' => 'required|string',
       
        ]);
        
        // Check if validation fails
        if ($validator->fails()) {
            return response()->json(['errors' => $validator->errors()], 422);
        }
         // Create new Blog Category entry
         $diet= DietPlan::create([
            'week' => $request->week,
            'day' => $request->day,
            'meal' => $request->meal,
            'food' => $request->food, 
            'program_id'=>$request->id
        ]);
        
        return response()->json([
            'message' => 'Diet and Meal added successfully',
            'data' => $diet,
            'status' => 'success',
        ], 200);

    }
    public function DeleteDietMeal($id){

        $diet= DietPlan::find($id);
        if ($diet) {
            $diet->delete();
            return response()->json(['status' => 'success', 'message' => 'Diet deleted successfully']);
        } else {
            return response()->json(['status' => 'error', 'message' => 'Diet not found'], 404);
        }

    }
    public function UpdateDietMeal($id, Request $request){

        $validator = Validator::make($request->all(), [
            'week' => 'required|string',
            'day' => 'required|string',
            'meal' => 'required|string',
            'food' => 'required|string',
       
        ]);
        
        // Check if validation fails
        if ($validator->fails()) {
            return response()->json(['errors' => $validator->errors()], 422);
        }
        $diet = DietPlan::findOrFail($id);

        $diet->update([
            'week' => $request->week,
            'day' => $request->day,
            'meal' => $request->meal,
            'food' => $request->food,


        ]);
        
        return response()->json([
            'message' => 'Diet updated successfully',
            'data' => $diet,
            'status' => 'success',
        ], 200);
        

    }
  

    public function GetDietMeal($program_id)
    {
        $diet = DietPlan::where('program_id', $program_id)  
            ->orderBy('created_at', 'desc')
            ->get();
    
        return response()->json([
            'status' => 'success',
            'diet' => $diet,
        ]);
    }

}
