<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\BlogCategory;
use App\Models\Blog;
use Illuminate\Support\Facades\Validator;
use Illuminate\Support\Facades\Storage;

class BlogController extends Controller
{
    //get all blog categories
    public function GetBlogCategories(){
        $blogcategories = BlogCategory::orderBy('created_at', 'desc')->get();
        return response()->json([
            'status' => 'success',
            'blogcategories' => $blogcategories,
        ]);
    }

    public function AddBlog(Request $request){

        $validator = Validator::make($request->all(), [
            'title' => 'required|string|max:255',
        ]);
    
        // Check if validation fails
        if ($validator->fails()) {
            return response()->json(['errors' => $validator->errors()], 422);
        }
        // Handle icon file upload
        $iconPath = null;
        if ($request->hasFile('image') && $request->file('image')->isValid()) {
            $image = $request->file('image');
            $imageName = "blog_image_" . time() . '_' . uniqid() . '.' . $image->getClientOriginalExtension();
            $image->move(public_path("images/blog"), $imageName);
            $iconPath = "images/blog/{$imageName}";
        }
        // Create new Blog Category entry
        $blog = Blog::create([
            'title' => $request->title,
            'description' => $request->content,
            'blog_category_id'=> $request->category_id,
            'visibility_status' => $request->status, 
            'image'=> $iconPath
        ]);
        
        return response()->json([
            'message' => 'Blog Added Successfully',
            'data' => $blog,
            'status' => 'success',
        ], 200);
    }

    public function UpdateBlog($id,Request $request){

        {
            // Validate the incoming request data
            $validator = Validator::make($request->all(), [
                'title' => 'required|string|max:255',
             
            ]);
            
            // Check if validation fails
            if ($validator->fails()) {
                return response()->json(['errors' => $validator->errors()], 422);
            }

            // Find the existing blog category by ID
            $blog = Blog::findOrFail($id);

            // Handle icon file upload if exists
            $iconPath = $blog->image; 
        
            if ($request->hasFile('image') && $request->file('image')->isValid()) {

                if ($blog->image && Storage::exists($blog->image)) {
                    Storage::delete($blog->image);
                }
                
                // Get the new icon file
                $image = $request->file('image');
                $newImageName = "blog_image_" . time() . '_' . uniqid() . '.' . $image->getClientOriginalExtension();
                $image->move(public_path("images/blogcategory"), $newImageName);
                $iconPath = "images/blogcategory/{$newImageName}";
            }
        
            // Update the blog category entry
            $blog->update([
                'title' => $request->title,
                'description' => $request->content,
                'blog_category_id'=> $request->category_id,
                'visibility_status' => $request->status, 
                'image'=> $iconPath
            ]);
            
            return response()->json([
                'message' => 'Blog Updated Successfully',
                'data' => $blog,
                'status' => 'success',
            ], 200);
        }
    }

    public function ViewBlog(){

        $blogs = Blog::with('category')  
                ->orderBy('created_at', 'desc')  
                ->get();
        return response()->json([
            'status' => 'success',
            'blogs' => $blogs,
        ]);
    }

    public function Deleteblog($id){

        $blog = Blog::find($id);
        if ($blog) {
            $blog->delete();
            return response()->json(['status' => 'success', 'message' => 'Blog deleted successfully']);
        } else {
            return response()->json(['status' => 'error', 'message' => 'Blog not found'], 404);
        }
    }

    public function EditBlogCategory($id){
         $blog = Blog::find($id);

          // Check if the blog category exists
        if (!$blog) {
            return response()->json([
                'message' => 'Blog category not found',
                'status' => 'error',
                
            ], 404);
        }
        $blog->image = asset($blog->image); 

        // Return the blog category data
        return response()->json([
            'title' => $blog->title,
            'description' => $blog->description,
            'image' => asset($blog->image),
            'visibility_status'=> $blog->visibility_status,
            'blog_category_id'=> $blog->blog_category_id ,

            'status' => 'success',
        ], 200);
    }

    public function ToggleStatus($id,Request $request){

        $blog = Blog::where('id', $id)->firstOrFail();
        if (!$blog) {
            return response()->json([
                'status' => 'error',
                'message' => 'Blog not found with the given ID.'
            ], 404);
        }

        $blog->status = $request->status;
        $blog->save();

        return response()->json([
            'status' => 'success',
            'message' => 'Status updated successfully',
            'updated_status' => $blog->status
        ]);
    }

    public function togglePublishPrivate($id,Request $request){
        $blog = Blog::where('id', $id)->firstOrFail();
        
        if (!$blog) {
            return response()->json([
                'status' => 'error',
                'message' => 'Blog not found with the given ID.'
            ], 404);
        }

        $blog->visibility_status = $request->status;
        $blog->save();

        return response()->json([
            'status' => 'success',
            'message' => 'Status updated successfully',
            'updated_status' => $blog->visibility_status,
        ]);
    }
}
