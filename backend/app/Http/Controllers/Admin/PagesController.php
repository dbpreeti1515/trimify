<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Cms;

class PagesController extends Controller
{

    public function GetPages(){

        $Cms = Cms::orderBy('created_at', 'desc')->get();
        return response()->json([
            'status' => 'success',
            'Cms' => $Cms,
        ], 200);
    }

    public function ToggleStatus($id, Request $request){

        $cms = Cms::where('id', $id)->firstOrFail();
        $cms->status = $request->status;
        $cms->save();

        return response()->json([
            'status' => 'success',
            'message' => 'Status updated successfully',
            'updated_status' => $cms->status
        ], 200);
    }

    public function UpdatePageContent(Request $request, $id)
    {
        // Validate the incoming request data
        $validatedData = $request->validate([
            'page_name' => 'required|string|max:255',
            'description' => 'required|string',
        ]);
    
        try {
            // Find the page by ID
            $cms = Cms::findOrFail($id);
    
            // Update the page with the new data
            $cms->page_name = $validatedData['page_name'];
            $cms->description = $validatedData['description'];
            $cms->save();
    
            // Return a success response
            return response()->json(['message' => 'Page content updated successfully.'], 200);
    
        } catch (\Exception $e) {
            // Handle any errors
            return response()->json(['message' => 'Failed to update page content.', 'error' => $e->getMessage()], 500);
        }
    }
}
