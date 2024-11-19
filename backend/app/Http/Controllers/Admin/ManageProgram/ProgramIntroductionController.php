<?php

namespace App\Http\Controllers\Admin\ManageProgram;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;
use App\Models\ProgramIntroduction;

class ProgramIntroductionController extends Controller
{
    // public function ProgramIntro(Request $request){

    //     $validator = Validator::make($request->all(), [
    //         'content' => 'required|string',
    //     ]);
    
    //     // Check if validation fails
    //     if ($validator->fails()) {
    //         return response()->json(['errors' => $validator->errors()], 422);
    //     }

    //     $programintro = ProgramIntroduction::create([
    //         'program_id'=>$request->id,
    //         'description' => $request->content,
    //     ]);
    
    //     return response()->json([
    //         'message' => 'Program Introduction Added Successfully',
    //         'data' => $programintro,
    //         'status' => 'success',
    //     ], 200);

    // }

    public function getIntro($id)
    {
        $intro = ProgramIntroduction::where('program_id',$id)->first();

        if ($intro) {
            return response()->json([
                'status' => 'success',
                'content' => $intro->description,
            ], 200);
        }

        return response()->json([
            'status' => 'not_found',
            'message' => 'Introduction not found.',
        ], 404);
    }

    public function saveIntro(Request $request)
    {
        $request->validate([
            // 'id' => 'required|integer',
            'content' => 'required|string',
        ]);

        $id = $request->id;
        $intro = ProgramIntroduction::where('program_id',$id)->first();
        if ($intro) {
            // Update existing introduction
            $intro->description = $request->content;
            $intro->save();

            return response()->json([
                'status' => 'success',
                'message' => 'Introduction updated successfully.',
            ], 200);
        } else {
            // Create new introduction
            ProgramIntroduction::create([
                'program_id' => $request->id,
                'description' => $request->content,
            ]);

            return response()->json([
                'status' => 'success',
                'message' => 'Introduction added successfully.',
            ], 201);
        }
    }
}
