<?php

namespace App\Http\Controllers\Admin\Fitzone;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\FitzoneIntroduction;

class FitzoneIntroController extends Controller
{
    public function GetFitzone($id){

        $intro = FitzoneIntroduction::where('fitzone_id',$id)->first();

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
    public function SaveFitzone(Request $request){

        $request->validate([
            // 'id' => 'required|integer',
            'content' => 'required|string',
        ]);

        $id = $request->id;
        $intro = FitzoneIntroduction::where('fitzone_id',$id)->first();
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
            FitzoneIntroduction::create([
                'fitzone_id' => $request->id,
                'description' => $request->content,
            ]);

            return response()->json([
                'status' => 'success',
                'message' => 'Introduction added successfully.',
            ], 201);
        }

    }
}
