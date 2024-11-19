<?php

namespace App\Http\Controllers\Admin\ManageProgram;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\FoodCategory;
use Illuminate\Support\Facades\Redis;
use Illuminate\Support\Facades\Validator; 
use Illuminate\Support\Facades\Storage;

class FoodCategoryController extends Controller
{
    public function GetFoodCategory(){

        $foodcategories = FoodCategory::orderBy('created_at', 'desc')->get();
        return response()->json([
            'status' => 'success',
            'foodcategories' => $foodcategories,
        ]);
    }

    public function AddCategory(Request $request){

        $validator = Validator::make($request->all(), [
            'name' => 'required|string',
            'image' => 'nullable|image|mimes:jpeg,png,jpg,gif|max:2048', 
        ]);
        

        // Check if validation fails
        if ($validator->fails()) {
            return response()->json(['errors' => $validator->errors()], 422);
        }

        $imagePath = null;
        if ($request->hasFile('image') && $request->file('image')->isValid()) {
            $image = $request->file('image');
            $imageName = "food_Cat_" . time() . '_' . uniqid() . '.' . $image->getClientOriginalExtension();
            $image->move(public_path("/images/foodcategory"), $imageName);
            $imagePath = "/images/foodcategory/{$imageName}";
        }

        // Create new FAQ entry
        $foodcategory= FoodCategory::create([
            'name' => $request->name,
            'image'=>$imagePath,
        ]);
        return response()->json([
            'message' => 'Food category added successfully',
            'data' => $foodcategory,
        ], 200);
    }
    public function UpdateCategory(Request $request, $editId)
    {
        // Validate the incoming request data
        $validator = Validator::make($request->all(), [

            'name' => 'required|string|max:255',  // Make sure 'name' is required
            // 'image' => 'nullable|image|mimes:jpeg,png,jpg,gif|max:2048',  
        ]);
    
        if ($validator->fails()) {
            return response()->json(['errors' => $validator->errors()], 422);
        }
    
        // Find the FoodCategory by its ID
        $foodcategory = FoodCategory::find($editId);
    
        // Check if the category exists
        if (!$foodcategory) {
            return response()->json(['message' => 'Food Category not found'], 404);
        }
    
        $iconPath = $foodcategory->image; // Retain the old image path if no new image is uploaded
        
        if ($request->hasFile('image') && $request->file('image')->isValid()) {
            // Delete old image if a new image is uploaded
            if (Storage::exists($foodcategory->image)) {
                Storage::delete($foodcategory->image);
            }
            
            // Process the new image upload
            $image = $request->file('image');
            $newImageName = "food_Cat" . time() . '_' . uniqid() . '.' . $image->getClientOriginalExtension();
            $image->move(public_path("/images/foodcategory"), $newImageName);
            $iconPath = "/images/foodcategory/{$newImageName}";
        }
    
        // Update the category
        $foodcategory->update([
            'name' => $request->name,
            'image' => $iconPath
        ]);
    
        // Return the updated category
        return response()->json([
            'message' => 'Food Category updated successfully',
            'data' => $foodcategory,
        ], 200);
    }

    public function DeleteFoodCategory($id){
    
        $foodcategory= FoodCategory::find($id);
        if ($foodcategory) {
            $foodcategory->delete();
            return response()->json(['status' => 'success', 'message' => 'Food Category deleted successfully']);
        } else {
            return response()->json(['status' => 'error', 'message' => 'Food not found'], 404);
        }
    }
}
