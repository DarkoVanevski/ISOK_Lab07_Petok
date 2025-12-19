<?php

namespace App\Http\Controllers;

use App\Actions\ApproveEnrollmentAction;
use App\Models\Enrollment;
use Illuminate\Http\Request;

class EnrollmentController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        //
    }

    /**
     * Show the form for creating a new resource.
     */
    public function create()
    {
        //
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        //
        $enrollment = Enrollment::create($request->validated());

        return response()->json($enrollment, 201);
    }
        public function approve(Enrollment $enrollment, ApproveEnrollmentAction $action)
    {
        $enrollment = $action->execute($enrollment);

        return response()->json($enrollment);
    }

    /**
     * Display the specified resource.
     */
    public function show(Enrollment $enrollment)
    {
        //
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(Enrollment $enrollment)
    {
        //
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, Enrollment $enrollment)
    {
        //
    }

    /**
     * Remove the specified resource from storage.
     */
    public function drop(Enrollment $enrollment)
    {
        //
        abort_if(
            $enrollment->status !== 'approved',
            400,
            'Enrollment can only be dropped if status is approved'
        );

        $enrollment->update(['status' => 'dropped']);

        return response()->json($enrollment);
    }
}
