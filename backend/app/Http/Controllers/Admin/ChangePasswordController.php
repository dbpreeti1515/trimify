<?php

namespace App\Http\Controllers\Admin;

use Illuminate\Http\Request;
use App\Http\Controllers\Controller;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Mail;
use Illuminate\Support\Facades\Cache;
use Illuminate\Support\Facades\Validator;
use App\Mail\SendOtpMail;
use App\Models\Admin;

class ChangePasswordController extends Controller
{
    public function updatePassword(Request $request)
    {
        // Validate input
        $request->validate([
            'old_password' => 'required',
            'new_password' => 'required|string|min:6',
        ]);
    
        $user = Auth::user();
        
        // Check if old password is correct
        if (!Hash::check($request->old_password, $user->password)) {
            return response()->json([
                'status' => 'error',
                'message' => 'The old password you entered is incorrect.'
            ], 401);
        }
    
        // Update password
        $user->password = Hash::make($request->new_password);
        $user->save;
    
        return response()->json([
            'status' => 'success',
            'message' => 'Your password has been updated successfully.'
        ], 200);
    }
    
    public function sendOtpForEmailUpdate(Request $request){

        $request->validate([
            'email' => 'required|email',
        ]);
    
        // Generate a random 6-digit OTP
        $otp = random_int(100000, 999999);
    
        // Store OTP in cache with a 10-minute expiration
        Cache::put('email_update_otp_' . auth()->id(), $otp, now()->addMinutes(10));

        $admin = Auth::user(); 
        $admin->otp = $otp;     
        $admin->save();          
    
        // Send OTP to the provided email
        Mail::to($request->email)->send(new SendOtpMail($otp));
    
        return response()->json([
            'status' => 'success',
            'message' => 'OTP has been sent to your email.'
        ], 200);

    }

    public function verifyOtpAndUpdateEmail(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'otp' => 'required|numeric|digits:6',
            'email' => 'required|email',
        ]);
    
        if ($validator->fails()) {
            return response()->json([
                'status' => 'error',
                'errors' => $validator->errors(),
            ], 422);
        }
        $admin = Auth::user();

        // Check if the OTP matches the saved OTP
        $cachedOtp = Cache::get('email_update_otp_' . $admin->id);
        if ($cachedOtp && $cachedOtp == $request->otp) {
            // OTP matches, update email
            $admin->email = $request->email;
            $admin->otp = null;  
            $admin->save();

            // Clear the cached OTP and log the user out
            Cache::forget('email_update_otp_' . $admin->id);
          

            return response()->json([
                'status' => 'success',
                'message' => 'Email updated successfully. Please log in again.',
            ]);
        }

        return response()->json([
            'status' => 'error',
            'message' => 'Invalid OTP. Please try again.',
        ], 400);
    }
}
