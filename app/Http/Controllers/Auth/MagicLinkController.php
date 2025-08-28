<?php

namespace App\Http\Controllers\Auth;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\User; 
use App\Models\MagicLink;
use Illuminate\Support\Facades\Auth;

class MagicLinkController extends Controller
{
    public function getUserByToken(Request $request)
        {
            $token = $request->query('token');

            if (!$token) {
                return response()->json([
                    'status'  => false,
                    'message' => 'Token is required.'
                ], 400);
            }

            $link = MagicLink::where('token', $token)->first();

            if (!$link) {
                return response()->json([
                    'status'  => false,
                    'message' => 'Invalid token.'
                ], 404);
            }

            if ($link->used) {
                return response()->json([
                    'status'  => false,
                    'message' => 'This magic link has already been used.'
                ], 410); // Gone
            }

            if ($link->expires_at < now()) {
                return response()->json([
                    'status'  => false,
                    'message' => 'This magic link has expired.'
                ], 410);
            }

        
            $link->update(['used' => true]);

            return response()->json([
                'status' => true,
                'message' => 'Magic link validated successfully.',
                'user'   => [
                    'first_name' => $link->user->first_name,
                    'last_name'  => $link->user->last_name,
                    'email'      => $link->user->email,
                ]
            ], 200);
        }

}
