<?php

namespace App\Http\Controllers\Admin\Fitzone;
use Illuminate\Support\Facades\Validator;
use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Fitzone;
use Illuminate\Support\Facades\Storage;

class FitzoneController extends Controller
{
    public function ViewFitzone(){

        $fitzones = Fitzone::orderBy('created_at', 'desc')->get();
        return response()->json([
            'status' => 'success',
            'fitzones' => $fitzones,
        ]);
    }

    public function AddFitzone(Request $request){

        $validator = Validator::make($request->all(), [
            'title' => 'required|string|max:255',
            'description' => 'required|string',
        ]);
    
        // Check if validation fails
        if ($validator->fails()) {
            return response()->json(['errors' => $validator->errors()], 422);
        }
        $imagePath = null;
        if ($request->hasFile('image')) {
            $image = $request->file('image');
            
            // Check if image is a single file and is valid
            if (is_array($image)) {
                $image = $image[0]; // get the first image if multiple uploaded
            }
    
            if ($image->isValid()) {
                $imageName = "fitzone_" . time() . '_' . uniqid() . '.' . $image->getClientOriginalExtension();
                $image->move(public_path("/images/fitzone"), $imageName);
                $imagePath = "/images/fitzone/{$imageName}";
            }
        }


        // Create new Program entry
        $fitzone = Fitzone::create([
            'title' => $request->title,
            'description' => $request->description,
            'image' => $imagePath,
       
        ]);
    
        return response()->json([
            'message' => 'Fitzone Added Successfully',
            'data' => $fitzone,
            'status' => 'success',
        ], 200);

    }

    public function UpdateFitzone($id, Request $request){

        {
            // Validate the incoming request data
            $validator = Validator::make($request->all(), [
                'title' => 'required|string|max:255',
                'description' => 'required|string',
         
            ]);
            
            // Check if validation fails
            if ($validator->fails()) {
                return response()->json(['errors' => $validator->errors()], 422);
            }

            // Find the existing blog category by ID
            $fitzone = Fitzone::findOrFail($id);

            // Handle icon file upload if exists
            $imagePath = $fitzone->image; 
        
            if ($request->hasFile('image') && $request->file('image')->isValid()) {

                if ($fitzone->image && Storage::exists($fitzone->image)) {
                    Storage::delete($fitzone->image);
                }
                
                // Get the new icon file
                $image = $request->file('image');
                $newImageName = "fitzone_" . time() . '_' . uniqid() . '.' . $image->getClientOriginalExtension();
                $image->move(public_path("/images/fitzone"), $newImageName);
                $imagePath = "/images/fitzone/{$newImageName}";
            }
        
            // Update the blog category entry
            $fitzone->update([
                'title' => $request->title,
                'description' => $request->description,
                'image' => $imagePath,  
              
            ]);
            
            return response()->json([
                'message' => 'Program updated successfully',
                'data' => $fitzone,
                'status' => 'success',
            ], 200);
        }
    }

    public function ToggleStatus($id, Request $request){

        $fitzone = Fitzone::where('id', $id)->firstOrFail();
        if (!$fitzone) {
            return response()->json([
                'status' => 'error',
                'message' => 'fitzone not found with the given ID.'
            ], 404);
        }

        $fitzone->status = $request->status;
        $fitzone->save();

        return response()->json([
            'status' => 'success',
            'message' => 'Status updated successfully',
            'updated_status' => $fitzone->status
        ]);
    }

    public function DeleteFitzone($id){

        $fitzone = Fitzone::find($id);
        if ($fitzone) {
            $fitzone->delete();
            return response()->json(['status' => 'success', 'message' => 'Fitzone deleted successfully']);
        } else {
            return response()->json(['status' => 'error', 'message' => 'Fitzone not found'], 404);
        }
    }
}
