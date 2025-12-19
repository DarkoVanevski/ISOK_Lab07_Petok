<?php

namespace App\Http\Controllers;

use App\Models\Course;
use Illuminate\Http\Request;

class CourseController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index(Request $request)
    {
        //
        $query = Course::query();

        if ($request->has('search')) {
            $search = $request->input('search');
            $query->where('title', 'like', "%{$search}%");
        }

        if ($request->has('level')) {
            $level = $request->input('level');
            $query->where('level', $level);
        }

        $courses = $query->get(['title', 'level', 'start_date', 'seats']);

        return response()->json($courses);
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
         $course = Course::create($request->validated());

        return response()->json($course, 201);
    }

    /**
     * Display the specified resource.
     */
    public function show(Course $course)
    {
        //
        $course->load('enrollments');

        return response()->json([
            'title' => $course->title,
            'summary' => $course->summary,
            'level' => $course->level,
            'start_date' => $course->start_date,
            'seats' => $course->seats,
            'enrollments' => $course->enrollments,
        ]);
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(Course $course)
    {
        //
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, Course $course)
    {
        //
         $course->update($request->validated());

        return response()->json($course);
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(Course $course)
    {
        //
         abort_if(
            $course->approvedEnrollments()->exists(),
            400,
            'Cannot delete course with approved enrollments'
        );

        $course->delete();

        return response()->json(null, 204);
    }
}
