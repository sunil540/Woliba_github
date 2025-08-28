<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Validation\Rules\Password;
use App\Models\User;
use Exception;

class UserProfileController extends Controller
{
    
    public function portupdate(Request $request)
    {
        try {
            
            $data = $request->validate([
                'email'             => 'required|email|exists:users,email',
                'password'          => ['required', Password::min(8)->mixedCase()->numbers()->uncompromised()],
                'dob'               => 'required|date',
                'contact_number'    => 'required|string|max:15',
                'confirmation_flag' => 'required|boolean',
            ]);

           
            $user = User::where('email', $data['email'])->first();

            if (!$user) {
                return response()->json([
                    'status'  => false,
                    'message' => 'User not found with this email.',
                ], 404);
            }

            
            $user->update([
                'password'          => Hash::make($data['password']),
                'dob'               => $data['dob'],
                'contact_number'    => $data['contact_number'],
                'confirmation_flag' => $data['confirmation_flag'],
            ]);

            return response()->json([
                'status'  => true,
                'message' => 'Profile updated successfully for ' . $user->email,
            ]);

        } catch (Exception $e) {
            return response()->json([
                'status'  => false,
                'message' => 'Something went wrong.',
                'error'   => $e->getMessage(),
            ], 500);
        }
    }




}
