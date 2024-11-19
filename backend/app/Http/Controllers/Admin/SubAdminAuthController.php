<?php

namespace App\Http\Controllers\Admin;

use Illuminate\Http\Request;
use App\Http\Controllers\Controller;
use App\Models\SubAdmin; 
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Validator;

class SubAdminAuthController extends Controller
{
   
    public function AddSubAdmin(Request $request)
    {
        // Define validation rules and error messages
        $validator = Validator::make($request->all(), [
            'name' => 'required|string|max:255',
            'email' => 'required|email|unique:sub_admins,email',
            'hospital' => 'required|string',
            'location' => 'required',
            'phone' => 'required|digits:10',
            'designation' => 'required|string',
            'password' => 'required|string|min:8',
        ]);

        // Check if validation fails
        if ($validator->fails()) {
            // Return JSON response with error messages
            return response()->json([
                'status' => 'error',
                'message' => 'Validation errors occurred.',
                'errors' => $validator->errors(), // Errors array containing all validation errors
            ], 422);
        }

        // Create the sub-admin if validation passes
        $subAdmin = SubAdmin::create([
            'name' => $request->name,
            'email' => $request->email,
            'hospital' => $request->hospital,
            'location' => $request->location,
            'phone' => $request->phone,
            'designation' => $request->designation,
            'password' => Hash::make($request->password),
            'status' => 'Active',
        ]);

        // Return success response
        return response()->json([
            'status' => 'success',
            'message' => 'Sub-Admin added successfully',
            'subAdmin' => $subAdmin,
        ], 200);
    }

    public function ViewSubAdmin(){
    
        $subAdmins = SubAdmin::orderBy('created_at', 'desc')->get();
        return response()->json([
            'status' => 'success',
            'subAdmins' => $subAdmins,
        ]);
    }

    public function UpdateSubAdmin(Request $request)
    {
       
        $subAdmin = SubAdmin::find($request->id); 
        if (!$subAdmin) {
            return response()->json(['status' => 'error', 'message' => 'Sub-admin not found.'], 404);
        }
        // Update the sub-admin fields
        $subAdmin->name = $request->name;
        $subAdmin->email = $request->email;
        $subAdmin->hospital = $request->hospital;
        $subAdmin->location = $request->location;
        $subAdmin->phone = $request->phone;
        $subAdmin->designation = $request->designation;

        // Update password only if provided
        if ($request->password) {
            $subAdmin->password = bcrypt($request->password);
        }
        $subAdmin->save();

        return response()->json(['status' => 'success', 'message' => 'Sub-admin updated successfully.'], 200);
    }

    public function ToggleStatus($id,Request $request){

        $user = SubAdmin::where('id', $id)->firstOrFail();
        // Update the status based on the incoming request
        $user->status = $request->status;
        $user->save();

        return response()->json([
            'status' => 'success',
            'message' => 'Status updated successfully',
            'updated_status' => $user->status
        ]);
    }

    public function deleteSubAdmin($id,Request $request){

        $user = SubAdmin::find($id);
        if ($user) {
            $user->delete();
            return response()->json(['status' => 'success', 'message' => 'Sub-admin deleted successfully']);
        } else {
            return response()->json(['status' => 'error', 'message' => 'User not found'], 404);
        }
    }
}
