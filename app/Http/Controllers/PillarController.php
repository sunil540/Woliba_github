<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Log;
use App\Models\WellbeingPillar;


class PillarController extends Controller
{
    public function index()
    {
        return response()->json(WellbeingPillar::all());
    }

 public function store(Request $request)
    {
        $data = $request->validate([
            'pillars'   => 'required|array|min:1',
            'pillars.*' => 'integer|exists:wellbeing_pillars,id',
        ]);

        try {
            $user = $request->user(); // or auth()->user()
            if (! $user) {
                return response()->json(['message' => 'Unauthenticated'], 401);
            }

            
            $user->wellbeingPillars()->sync($data['pillars']);

            return response()->json([
                'message' => 'Pillars saved successfully',
                
                'pillars' => $user->wellbeingPillars()->pluck('wellbeing_pillars.id')->toArray(),
            ], 200);
        } catch (\Exception $e) {
            \Log::error('Error saving wellbeing pillars: '.$e->getMessage());
            return response()->json(['message' => 'Server error while saving pillars'], 500);
        }
    }



}
