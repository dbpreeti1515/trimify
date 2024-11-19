<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Nutrition;
use Illuminate\Support\Facades\Validator;
use Illuminate\Support\Facades\Storage;

class NutritionFoodController extends Controller
{
    public function Nutrition()
    {
        try {
            $nutrition = Nutrition::orderBy('created_at', 'desc')->get();
            return response()->json([
                'status' => 'success',
                'nutrition' => $nutrition,
            ]);
        } catch (\Exception $e) {
            return response()->json([
                'status' => 'error',
                'message' => 'Failed to fetch nutrition data.',
            ], 500);
        }
    }

    public function ToggleStatus($id,Request $request){

        $nutrition = Nutrition::where('id', $id)->firstOrFail();
        if (!$nutrition) {
            return response()->json([
                'status' => 'error',
                'message' => 'Nutrition not found with the given ID.'
            ], 404);
        }

        $nutrition->status = $request->status;
        $nutrition->save();

        return response()->json([
            'status' => 'success',
            'message' => 'Status updated successfully',
            'updated_status' => $nutrition->status
        ]);
    }
    
    public function AddNutrition(Request $request){
    
           // Validate the incoming data
           $validator = Validator::make($request->all(), [
            'title' => 'required|string|max:255',
            'protein' => 'required|numeric|min:0',
            'carbs' => 'required|numeric|min:0',
            'calories' => 'required|numeric|min:0',
            'fats' => 'required|numeric|min:0',
            'description' => 'nullable|string|max:1000',
        ]);
    
        if ($validator->fails()) {
            // If validation fails, return the errors
            return response()->json([
                'error' => 'Validation failed',
                'messages' => $validator->errors()
            ], 422);
        }
        $nutrition = Nutrition::create([
            'nutrition_title' => $request->title,  
            'protein_in_gm' => $request->protein,
            'carbs_in_gm' => $request->carbs,
            'calories_in_gm' => $request->calories,
            'fats_in_gm' => $request->fats,
            'nutri_description' => $request->description,
            'nutri_img_url' => $request->image_url ?? null,        
        ]);

        return response()->json([
            'message' => 'Nutrition Added Successfully',
            'data' => $nutrition,
            'status' => 'success',
        ], 200);
    }


    public function UploadNutrition(Request $request)
    {
        // Retrieve 'data' from the request
        $data = $request->input('data');
    
        // Validate the incoming data
        $validator = Validator::make($data, [
            // '*.Nutrition_id' => 'required|string|max:255',
            // 'nutrition_title' => 'required|string|max:255',
            // 'protein' => 'required|numeric|min:0',
            // 'carbs' => 'required|numeric|min:0',
            // 'calories' => 'required|numeric|min:0',
            // 'fats' => 'required|numeric|min:0',
            // 'nutri_description' => 'nullable|string|max:1000',
        ]);
    
        if ($validator->fails()) {
            // If validation fails, return the errors
            return response()->json([
                'error' => 'Validation failed',
                'messages' => $validator->errors()
            ], 422);
        }
    
        if (empty($data) || !is_array($data)) {
            return response()->json(['error' => 'Invalid data format or empty data'], 400);
        }
    
        // Insert or skip records based on existing Nutrition_id
        foreach ($data as $row) {
            // Check if Nutrition_id already exists in the database
            $existingRecord = Nutrition::where('nutrition_title', $row['nutrition_title'])->first();
            
            // If record does not exist, create a new one
            if (!$existingRecord) {
                Nutrition::create([
                    // 'Nutrition_id' => $row['Nutrition_id'],
                    'nutrition_title' => $row['nutrition_title'],
                    'nutri_img_url' => $row['nutri_img_url'],
                    'nutri_description' => $row['nutri_description'],
                    'protein_in_gm' => $row['protein_in_gm'],
                    'carbs_in_gm' => $row['carbs_in_gm'] ?? 0,
                    'calories_in_gm' => $row['calories_in_gm'],
                    'fats_in_gm' => $row['fats_in_gm'],
                    
                ]);
            }
        }
    
        return response()->json([
            'success' => true, 
            'message' => 'Nutrition data uploaded successfully',
            'status' => 'success'
        ]);
    }
    

        
}
