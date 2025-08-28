<?php

namespace App\Http\Controllers\Auth;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Userinvitations;
use App\Models\User;
use App\Models\Otp;
use App\Notifications\OtpNotification;
use Carbon\Carbon;

class OtpController extends Controller
{
    public function verifyEmail(Request $request)
    {
        $request->validate(['email' => 'required|email']);
        $invitation = Userinvitations::where('email', $request->email)->firstOrFail();

        return response()->json([
            'first_name' => $invitation->first_name,
            'last_name'  => $invitation->last_name,
            'email'      => $invitation->email,
        ]);
    }

    public function sendOtp(Request $request)
    {
        
        $user = User::where('email', $request->email)->firstOrFail();
        $otp = rand(100000, 999999);

        Otp::create([
            'user_id' => $user->id,
            'code' => $otp,
            'expires_at' => now()->addMinutes(20),
        ]);

        $user->notify(new OtpNotification($otp));

        return response()->json(['message' => 'OTP sent']);
    }


    public function verifyOtp(Request $request)
    {
        $data = $request->validate([
            'email' => 'required|email',
            'otp'   => 'required|digits:6',
        ]);

        $otpRecord = Otp::whereHas('user', function ($query) use ($data) {
                $query->where('email', $data['email']);
            })
            ->where('code', $data['otp'])
            ->where('used', 0) 
            ->where('expires_at', '>', now()) 
            ->first();

        if (!$otpRecord) {
            return response()->json([
                'message' => 'Invalid or expired OTP'
            ], 422);
        }

        $otpRecord->update(['used' => 1]);

        return response()->json([
            'message' => 'OTP verified successfully',
            'user' => [
                'first_name' => $otpRecord->user->first_name,
                'last_name'  => $otpRecord->user->last_name,
                'email'      => $otpRecord->user->email,
            ]
        ]);
    }




}
