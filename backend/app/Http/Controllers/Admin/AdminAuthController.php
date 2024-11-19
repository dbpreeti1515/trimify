<?php

namespace App\Http\Controllers\Admin;

use App\Models\Admin;
use Illuminate\Http\Request;
use App\Http\Controllers\Controller;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Validator;
use Illuminate\Support\Facades\Hash;

class AdminAuthController extends Controller

 {
    public function login(Request $request)
    {
        // Validate the incoming request data using the Validator facade
        $validator = Validator::make($request->all(), [
            'email' => 'required|email',
            'password' => 'required|string',
        ]);

        // Check if validation fails
        if ($validator->fails()) {
            return response()->json([
                'status' => 422,
                'validation_errors' => $validator->errors(),
                'message' => 'Validation failed',
            ], 422);
        }

        // Retrieve validated data
        $validatedData = $validator->validated();

        // Attempt to find the admin user by email
        $admin = Admin::where('email', $validatedData['email'])->first();

        // Check if admin exists and password matches
        if (!$admin || !Hash::check($validatedData['password'], $admin->password)) {
            return response()->json([
                'status' => 401,
                'message' => 'Invalid email or password',
            ], 401); 
        }

        // Create a new token for the authenticated admin
        $token = $admin->createToken($admin->email . 'Token')->plainTextToken;

        return response()->json([
            'status' => 'success',
            'token' => $token,
            'message' => 'Logged in Successfully',
            'admin' => [
                'name' => $admin->name,
                'email' => $admin->email,
            ]
        ], 200);
    }

    public function logout(Request $request)
    {
        auth()->user()->tokens()->delete();
        return response()->json([
            'message' => 'Successfully logged out',
            'status'=>200,
        ]);
    }
}

