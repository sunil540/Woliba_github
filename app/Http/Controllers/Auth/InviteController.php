<?php

namespace App\Http\Controllers\Auth;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;  
use Illuminate\Support\Str;
use App\Models\User;
use App\Models\Userinvitations;
use App\Models\MagicLink;
use App\Notifications\MagicLinkNotification;
use Illuminate\Support\Facades\Hash;



class InviteController extends Controller
{

        public function postinvite(Request $request)
        {

            try {
            
                $data = $request->validate([
                    'first_name' => 'required|string|max:255',
                    'last_name'  => 'required|string|max:255',
                    'email'      => 'required|email|unique:user_invitations,email|unique:users,email',
                    'password'   => 'required|string|min:6',
                ]);

                
                $token = Str::random(64);

            
                $invitation = Userinvitations::create([
                    'first_name' => $data['first_name'],
                    'last_name'  => $data['last_name'],
                    'email'      => $data['email'],
                ]);

                
                $user = User::create([
                    'name'       => $data['first_name'].' '.$data['last_name'],
                    'first_name' => $data['first_name'],
                    'last_name'  => $data['last_name'],
                    'email'      => $data['email'],
                    'password'   => Hash::make($data['password']),
                ]);

                
                MagicLink::updateOrCreate(
                    ['user_id' => $user->id],
                    [
                        'token'      => $token,
                        'expires_at' => now()->addMinutes(30),
                    ]
                );

            
                $user->notify(new MagicLinkNotification($token));

            

                return response()->json([
                    'status'  => true,
                    'message' => 'Invitation sent successfully.',
                    'data'    => [
                        'invitation' => $invitation,
                        'user'       => $user,
                        'magic_link' => url("/magic-login/{$token}"),
                    ]
                ], 200);

            } catch (\Illuminate\Validation\ValidationException $e) {
                
                return response()->json([
                    'status'  => false,
                    'message' => 'Validation failed.',
                    'errors'  => $e->errors(),
                ], 422);

            } catch (\Exception $e) {
                //DB::rollBack();
                return response()->json([
                    'status'  => false,
                    'message' => 'Something went wrong.',
                    'error'   => $e->getMessage(),
                ], 500);
            }
        }


}
