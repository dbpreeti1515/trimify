<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Notification;

class NotificationController extends Controller
{
    public function AddNotification(Request $request){

        $validated = $request->validate([
            'message' => 'required', 
        ]);

        // Create a new notification message
        $notification = new Notification();
        $notification->message = $validated['message'];
        $notification->save();

        return response()->json([
            'status'=>'success',    
            'message' => 'Notification added successfully!',
            'notification' => $notification
        ], 200);

    }

    public function FetchNotification(){

        $notifications = Notification::orderBy('created_at', 'desc')->get();
        return response()->json([
            'status' => 'success',
            'notification' => $notifications,
        ],200);
    }
}
