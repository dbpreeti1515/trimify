<?php

namespace App\Http\Controllers\Admin\ManageProgram;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator; 
use App\Models\ApproveNonApproveFood;

class ApprovedNonApprovedController extends Controller
{
    public function AddFood(Request $request){

        $validator = Validator::make($request->all(), [
            'foodName' => 'required|string|max:255',
            'category' => 'required|integer|exists:food_categories,id',
            'approvalStatus' => 'required',

        ]);
    
        // Check if validation fails
        if ($validator->fails()) {
            return response()->json(['errors' => $validator->errors()], 422);
        }
          // Create new Blog Category entry
          $food = ApproveNonApproveFood::create([
            'food_name' => $request->foodName,
            'food_category_id' => $request->category,
            'approval_status'=> $request->approvalStatus,
            'program_id'=>$request->id
        ]);
        
        return response()->json([
            'message' => 'Food Added Successfully',
            'data' => $food,
            'status' => 'success',
        ], 200);
    }
    
    public function GetFood($program_id)
    {
        $foods = ApproveNonApproveFood::with('category')
            ->where('program_id', $program_id)  // Filter by program_id
            ->orderBy('created_at', 'desc')
            ->get();
    
        return response()->json([
            'status' => 'success',
            'foods' => $foods,
        ]);
    }

    public function UpdateFood(Request $request, $id){

        $validator = Validator::make($request->all(), [
            'foodName' => 'required|string|max:255',
            'category' => 'required|integer|exists:food_categories,id',
            'approvalStatus' => 'required',
        ]);
    
        // Check if validation fails
        if ($validator->fails()) {
            return response()->json(['errors' => $validator->errors()], 422);
        }

        $food = ApproveNonApproveFood::findOrFail($id);
         // Update the blog category entry
         $food->update([
            'food_name' => $request->foodName,
            'food_category_id' => $request->category,
            'approval_status'=> $request->approvalStatus,
    
        ]);
        
        return response()->json([
            'message' => 'Food updated successfully',
            'data' => $food,
            'status' => 'success',
        ], 200);
    }
}
