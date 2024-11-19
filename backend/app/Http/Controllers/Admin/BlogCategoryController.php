<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\BlogCategory;
use Illuminate\Support\Facades\Validator;
use Illuminate\Support\Facades\Storage;

class BlogCategoryController extends Controller
{
    public function AddBlogCategory(Request $request){
        // Validate the incoming request data
        $validator = Validator::make($request->all(), [
            'title' => 'required|string|max:255',
            'description' => 'required',
            // 'icon' => 'required', // Validate icon file
            'icon' => 'required|file|mimes:jpg,jpeg,png,gif,webp|max:6144',
        ]);
        
        // Check if validation fails
        if ($validator->fails()) {
            return response()->json(['errors' => $validator->errors()], 422);
        }
    
        // Handle icon file upload
        $iconPath = null; 
    
        if ($request->hasFile('icon') && $request->file('icon')->isValid()) {
            $image = $request->file('icon');
            // Generate a unique name for the image
            $newImageName = "icon_image_" . time() . '_' . uniqid() . '.' . $image->getClientOriginalExtension();
            // Move the file to the desired directory
            $image->move(public_path("images/blogcategory"), $newImageName);
            // Set the path of the uploaded image
            $iconPath = "images/blogcategory/{$newImageName}";
        }
    
        // Create new Blog Category entry
        $blog = BlogCategory::create([
            'title' => $request->title,
            'description' => $request->description,
            'status' => 'Active',
            'icon' => $iconPath, 
        ]);
        
        return response()->json([
            'message' => 'Blog Category added successfully',
            'data' => $blog,
            'status' => 'success',
        ], 200);
    }

    public function GetBlogCategories(){

        $blogs = BlogCategory::orderBy('created_at', 'desc')->get();
        return response()->json([
            'status' => 'success',
            'blogs' => $blogs,
        ]);
    }

    public function DeleteBlogCategories($id){

        $blog = BlogCategory::find($id);
        if ($blog) {
            $blog->delete();
            return response()->json(['status' => 'success', 'message' => 'Blog Category deleted successfully']);
        } else {
            return response()->json(['status' => 'error', 'message' => 'Blog not found'], 404);
        }
    }

    public function ToggleStatus($id, Request $request){

        $blogcategory = BlogCategory::where('id', $id)->firstOrFail();
        $blogcategory->status = $request->status;
        $blogcategory->save();

        return response()->json([
            'status' => 'success',
            'message' => 'Status updated successfully',
            'updated_status' => $blogcategory->status
        ]);
    }

    public function UpdateBlogCategory($id, Request $request){

        {
            // Validate the incoming request data
            $validator = Validator::make($request->all(), [
                'title' => 'required|string|max:255',
                'description' => 'required',
                'icon' => 'mimes:jpg,jpeg,png,gif,webp,pdf|max:6144', 
            ]);
            
            // Check if validation fails
            if ($validator->fails()) {
                return response()->json(['errors' => $validator->errors()], 422);
            }

            // Find the existing blog category by ID
            $category = BlogCategory::findOrFail($id);

            // Handle icon file upload if exists
            $iconPath = $category->icon; 
        
            if ($request->hasFile('icon') && $request->file('icon')->isValid()) {

                if ($category->icon && Storage::exists($category->icon)) {
                    Storage::delete($category->icon);
                }
                
                // Get the new icon file
                $image = $request->file('icon');
                $newImageName = "icon_image_" . time() . '_' . uniqid() . '.' . $image->getClientOriginalExtension();
                $image->move(public_path("images/blogcategory"), $newImageName);
                $iconPath = "images/blogcategory/{$newImageName}";
            }
        
            // Update the blog category entry
            $category->update([
                'title' => $request->title,
                'description' => $request->description,
                'status' => 'Active',
                'icon' => $iconPath,  
            ]);
            
            return response()->json([
                'message' => 'Blog Category updated successfully',
                'data' => $category,
                'status' => 'success',
            ], 200);
        }
    }

    public function getBlogCategory($id)
    {
        // Fetch the blog category based on the given id
        $blogCategory = BlogCategory::find($id);

        // Check if the blog category exists
        if (!$blogCategory) {
            return response()->json([
                'message' => 'Blog category not found',
                'status' => 'error',
                
            ], 404);
        }
        $blogCategory->icon = asset($blogCategory->icon); 

        // Return the blog category data
        return response()->json([
            'title' => $blogCategory->title,
            'description' => $blogCategory->description,
            'icon' => asset($blogCategory->icon), // Assuming the icon is stored as a path
            'status' => 'success',
        ], 200);
    }
}
