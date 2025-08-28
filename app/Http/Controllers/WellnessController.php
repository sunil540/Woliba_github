<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\WellnessInterest;
use App\Models\WellbeingPillar;

class WellnessController extends Controller
{
    public function index()
    {
        return response()->json(WellnessInterest::all());
    }

    public function store(Request $request)
    {
        $request->validate([
            'interests' => 'required|array',
            'interests.*' => 'exists:wellness_interests,id',
        ]);

        $request->user()->wellnessInterests()->sync($request->interests);

        return response()->json(['status' => true, 'message' => 'Interests saved']);
    }
}
