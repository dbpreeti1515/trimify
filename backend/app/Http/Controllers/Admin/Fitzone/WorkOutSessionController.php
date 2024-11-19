<?php

namespace App\Http\Controllers\Admin\Fitzone;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\WorkOutSession;
use Illuminate\Support\Facades\Validator;

class WorkOutSessionController extends Controller
{
    public function GetWorkOutCat($id){

        $workoutcat = WorkOutSession::where('fitzone_id', $id)->orderBy('created_at', 'desc')->get();
        return response()->json([
            'status' => 'success',
            'category' => $workoutcat,
        ]);
    }

    public function ToggleStatus($id,Request $request){

        $worksession = WorkOutSession::where('id', $id)->firstOrFail();
        $worksession->status = $request->status;
        $worksession->save();

        return response()->json([
            'status' => 'success',
            'message' => 'Status updated successfully',
            'updated_status' => $worksession->status
        ]);
    }

    public function DeleteFitzoneworksession($id){

        $worksesssion = WorkOutSession::find($id);
        if ($worksesssion) {
            $worksesssion->delete();
            return response()->json(['status' => 'success', 'message' => 'Work Out Session deleted successfully']);
        } else {
            return response()->json(['status' => 'error', 'message' => 'Work Out Session not found'], 404);
        }
    }

    public function AddWorkOutCat(Request $request){

        $validator = Validator::make($request->all(), [
            'title' => 'required|string|max:255',
            'description' => 'required',
        ]);
    
        // Check if validation fails
        if ($validator->fails()) {
            return response()->json(['errors' => $validator->errors()], 422);
        }
         // Create new Blog Category entry
         $workoutsession = WorkOutSession::create([
            'title' => $request->title,
            'description' => $request->description,
            'fitzone_id'=>$request->id,
        ]);
        
        return response()->json([
            'message' => 'Work-Out Session Category Added Successfully',
            'data' => $workoutsession,
            'status' => 'success',
        ], 200);
    }

    public function UpdateWorkOutCat($id,Request $request){
        $validator = Validator::make($request->all(), [
            'title' => 'required|string|max:255',
            'description' => 'required',
        ]);
    
        // Check if validation fails
        if ($validator->fails()) {
            return response()->json(['errors' => $validator->errors()], 422);
        }
        $workoutsession = WorkOutSession::findOrFail($id);
         // Update the blog category entry
         $workoutsession->update([
            'title' => $request->title,
            'description' => $request->description,
      
        ]);
        
        return response()->json([
            'message' => 'Work-Out Session Category  Updated Successfully',
            'data' => $workoutsession,
            'status' => 'success',
        ], 200);

    }
}
