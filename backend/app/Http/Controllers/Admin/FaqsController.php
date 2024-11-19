<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Faq;
use Illuminate\Support\Facades\Validator;  // Import Validator

class FaqsController extends Controller
{
    public function AddFaq(Request $request)
    {
        // Validate the incoming request data
        $validator = Validator::make($request->all(), [
            'question' => 'required|string|max:255', 
            'answer' => 'required|string',          
        ]);

        // Check if validation fails
        if ($validator->fails()) {
            return response()->json(['errors' => $validator->errors()], 422);
        }

        // Create new FAQ entry
        $faq = Faq::create([
            'question' => $request->question,
            'answer' => $request->answer,
            'status' => 'Active', 
        ]);
        return response()->json([
            'message' => 'FAQ added successfully',
            'data' => $faq,
        ], 200);
    }

    public function UpdateFaqs(Request $request, $editId)
    {
        // Validate the incoming request data
        $validator = Validator::make($request->all(), [
            'question' => 'required|string|max:255',
            'answer' => 'required|string',
        ]);

        if ($validator->fails()) {
            return response()->json(['errors' => $validator->errors()], 422);
        }

        // Find the FAQ by its ID
        $faq = Faq::find($editId);

        // Check if the FAQ exists
        if (!$faq) {
            return response()->json(['message' => 'FAQ not found'], 404);
        }

        // Update the FAQ
        $faq->update([
            'question' => $request->question,
            'answer' => $request->answer,

        ]);

        // Return the updated FAQ
        return response()->json([
            'message' => 'FAQ updated successfully',
            'data' => $faq,
        ], 200);
    }


    public function ViewFaqs(){
    
        $faqs = Faq::orderBy('created_at', 'desc')->get();
        return response()->json([
            'status' => 'success',
            'faqs' => $faqs,
        ]);
    }

    public function ToggleStatus($id, Request $request){

        $faq = Faq::where('id', $id)->firstOrFail();
        $faq->status = $request->status;
        $faq->save();

        return response()->json([
            'status' => 'success',
            'message' => 'Status updated successfully',
            'updated_status' => $faq->status
        ]);
    }

    public function deleteFaq($id){
        
        $faq = Faq::find($id);

        if ($faq) {
            $faq->delete();
            return response()->json(['status' => 'success', 'message' => 'Faq deleted successfully']);
        } else {
            return response()->json(['status' => 'error', 'message' => 'Faq not found'], 404);
        }
    }

}
