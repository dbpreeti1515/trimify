<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\SubAdmin;
use App\Models\Blog;
use App\Models\ManageProgram;
use App\Models\FitzoneSession;

class DashboardController extends Controller
{
    //Dashboard
    public function Dashboard(){

        $subadmin = SubAdmin::all();
        $subadminCount = $subadmin->count();
        return response()->json([
            'status' => 'success',
            'subadmin' => $subadmin,
            'subadminCount' => $subadminCount,
        ]);
    }

    //Blog
    public function Blog(){

        $blog = Blog::all();
        $blogCount = $blog->count();
        return response()->json([
            'status' => 'success',
            'blog' => $blog,
            'blogCount' => $blogCount,
        ]);
    }

    //ManageProgram
    public function ManageProgram(){

        $manageprogram = ManageProgram::all();
        $programCount = $manageprogram->count();
        return response()->json([
            'status' => 'success',
            'manageprogram' => $manageprogram,
            'programCount' => $programCount,
        ]);
    }

    //FitzoneSession
    public function FitzoneSession(){
        
        $fitzonesessions = FitzoneSession::all();
        $sessionCount = $fitzonesessions->count();
        return response()->json([
            'status' => 'success',
            'fitzonesessions' => $fitzonesessions,
            'sessionCount' => $sessionCount,
        ]);
    }
}
