<?php

namespace App\Http\Controllers\Admin\Fitzone;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\FitzoneSession;
use App\Models\WorkOutSession;
use Illuminate\Support\Facades\Validator;
use Illuminate\Support\Facades\Storage;

class SessionController extends Controller
{
    public function FitzoneSession($id){

        $fitzone = FitzoneSession::where('fitzone_id',$id)->
        orderBy('created_at', 'desc')->get();
        
        return response()->json([
            'status' => 'success',
            'fitzone' => $fitzone,
        ]);
    }

    public function AddFitzoneSession(Request $request){

        $validator = Validator::make($request->all(), [
            'title' => 'required|string|max:255',
            'description' => 'required',
            'video' => 'required'
        ]);
    
        // Check if validation fails
        if ($validator->fails()) {
            return response()->json(['errors' => $validator->errors()], 422);
        }

        $videoPath = null; 
    
        if ($request->hasFile('video') && is_array($request->file('video'))) {
            foreach ($request->file('video') as $video) {
                if ($video->isValid()) {
                    // Generate a unique name for the video
                    $newVideoName = "vid_".time() . '_' . uniqid() . '.' . $video->getClientOriginalExtension();

                    // Move the video file to the desired directory
                    $video->move(public_path("videos/session"), $newVideoName);

                    // Add the video path to the array
                    $videoPaths[] = "videos/session/{$newVideoName}";
                }
            }
        }

         // Create new Blog Category entry
         $session = FitzoneSession::create([
            'title' => $request->title,
            'description' => $request->description,
            'fitzone_id'=>$request->id,
            'video' => json_encode($videoPaths),
            'workoutcat_id'=> $request->category
        ]);
        
        return response()->json([
            'message' => 'Session Added Successfully',
            'data' => $session,
            'status' => 'success',
        ], 200);
    }

    public function UpdateFitzoneSession($id, Request $request)
    {
        // Find the existing session by ID
        $session = FitzoneSession::find($id);
    
        // Check if session exists
        if (!$session) {
            return response()->json([
                'message' => 'Session not found.',
                'status' => 'error',
            ], 404);
        }
        // Validate the request data
        $validator = Validator::make($request->all(), [
            'title' => 'required|string|max:255',
            'description' => 'required',
          
        ]);
    
        // Check if validation fails
        if ($validator->fails()) {
            return response()->json(['errors' => $validator->errors()], 422);
        }

        $videoPaths = json_decode($session->video, true);
    
        if ($request->hasFile('video') && is_array($request->file('video'))) {
            // Delete old videos if they exist
            if (count($videoPaths) > 0) {
                foreach ($videoPaths as $videoPath) {
                    // Check if the old video file exists and delete it
                    if (Storage::exists(public_path($videoPath))) {
                        Storage::delete(public_path($videoPath));
                    }
                }
            }
    
            $newVideoPaths = [];
            // Process each video file
            foreach ($request->file('video') as $video) {
                if ($video->isValid()) {
                    $newVideoName = "video_" . time() . '_' . uniqid() . '.' . $video->getClientOriginalExtension();
                    $video->move(public_path("videos/session"), $newVideoName);
                    $newVideoPaths[] = "videos/session/{$newVideoName}";
                }
            }
            $videoPaths = $newVideoPaths; 
        }
    
        $session->update([
            'title' => $request->title,
            'description' => $request->description,
            'fitzone_id' => $request->id,
            'video' => json_encode($videoPaths),  
            'workoutcat_id' => $request->category,
        ]);
    
        return response()->json([
            'message' => 'Session Updated Successfully',
            'data' => $session,
            'status' => 'success',
        ], 200);
    }
    
    public function ToggleStatus($id,Request $request){

        $session = FitzoneSession::where('id', $id)->firstOrFail();
        $session->status = $request->status;
        $session->save();

        return response()->json([
            'status' => 'success',
            'message' => 'Status updated successfully',
            'updated_status' => $session->status
        ]);
    }

    public function Getworkoutsession(){

        $category = WorkOutSession::orderBy('created_at', 'desc')->get();
        return response()->json([
            'status' => 'success',
            'category' => $category,
        ]);
    }
}
