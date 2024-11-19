<?php

namespace App\Http\Controllers\Admin\ManageProgram;
use Illuminate\Support\Facades\Validator;
use App\Http\Controllers\Controller;
use Illuminate\Support\Facades\Storage;
use Illuminate\Http\Request;
use App\Models\ManageProgram;
use Illuminate\Support\Facades\Redis;

class ManageProgramController extends Controller
{
    public function AddProgram(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'title' => 'required|string|max:255',
            'description' => 'required|string',
            'duration' => 'required',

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
                $imageName = "program_" . time() . '_' . uniqid() . '.' . $image->getClientOriginalExtension();
                $image->move(public_path("images/manage_programs"), $imageName);
                $imagePath = "images/manage_programs/{$imageName}";
            }
        }
        $duration_format = $request->duration . ' Week Plan';

        // Create new Program entry
        $program = ManageProgram::create([
            'title' => $request->title,
            'description' => $request->description,
            'image' => $imagePath,
            'duration' => $duration_format,
        ]);
    
        return response()->json([
            'message' => 'Program Added Successfully',
            'data' => $program,
            'status' => 'success',
        ], 200);
    }

    public function ViewProgram(){

        $programs = ManageProgram::orderBy('created_at', 'desc')->get();
        return response()->json([
            'status' => 'success',
            'programs' => $programs,
        ], 200);
    }

    public function DeleteProgram($id){

        $program = ManageProgram::find($id);
        if ($program) {
            $program->delete();
            return response()->json(['status' => 'success', 'message' => 'Program deleted successfully']);
        } else {
            return response()->json(['status' => 'error', 'message' => 'Program not found'], 404);
        }
    }

    public function ToggleStatus($id, Request $request){

        $program = ManageProgram::where('id', $id)->firstOrFail();
        if (!$program) {
            return response()->json([
                'status' => 'error',
                'message' => 'program not found with the given ID.'
            ], 404);
        }

        $program->status = $request->status;
        $program->save();

        return response()->json([
            'status' => 'success',
            'message' => 'Status updated successfully',
            'updated_status' => $program->status
        ]);
    }

    public function EditProgram($id){

         $manageprogram = ManageProgram::find($id);

          // Check if the blog category exists
        if (!$manageprogram) {
            return response()->json([
                'message' => 'Program not found',
                'status' => 'error',
                
            ], 404);
        }
        $manageprogram->image = asset($manageprogram->image); 

        // Return the blog category data
        return response()->json([
            'title' => $manageprogram->title,
            'description' => $manageprogram->description,
            'image' => asset($manageprogram->image),
            'duration'=> $manageprogram->duration ,
            'status' => 'success',
        ], 200);
    }

    public function UpdateProgram($id , Request $request){
        {
            // Validate the incoming request data
            $validator = Validator::make($request->all(), [
                'title' => 'required|string|max:255',
                'description' => 'required|string',
                'duration' => 'required',
            ]);
            
            // Check if validation fails
            if ($validator->fails()) {
                return response()->json(['errors' => $validator->errors()], 422);
            }

            // Find the existing blog category by ID
            $program = ManageProgram::findOrFail($id);

            // Handle icon file upload if exists
            $imagePath = $program->image; 
        
            if ($request->hasFile('image') && $request->file('image')->isValid()) {

                if ($program->image && Storage::exists($program->image)) {
                    Storage::delete($program->image);
                }
                
                // Get the new icon file
                $image = $request->file('image');
                $newImageName = "program_" . time() . '_' . uniqid() . '.' . $image->getClientOriginalExtension();
                $image->move(public_path("images/manage_programs"), $newImageName);
                $imagePath = "images/manage_programs/{$newImageName}";
            }
        
            // Update the blog category entry
            $program->update([
                'title' => $request->title,
                'description' => $request->description,
                'image' => $imagePath,  
                'duration'=>$request->duration,
            ]);
            
            return response()->json([
                'message' => 'Program updated successfully',
                'data' => $program,
                'status' => 'success',
            ], 200);
        }

    }
}
