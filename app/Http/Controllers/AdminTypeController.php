<?php

namespace App\Http\Controllers;

use App\Models\Type;
use Illuminate\Http\Request;
use \Cviebrock\EloquentSluggable\Services\SlugService;


class AdminTypeController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {

        return view('dashboard.types.index',[
            'types' => Type::all()
        ]);
    }

    /**
     * Show the form for creating a new resource.
     */
    public function create()
    {
        return view('dashboard.types.create',[
            'types' => Type::all()
        ]);
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        $validatedData = $request->validate([
            'name' => 'required',
            'slug' => 'required|unique:types',
        ]);


        Type::create($validatedData);
        $validatedData['user_id'] = auth()->user()->id;

        
        return redirect('/dashboard/types')->with('success', 'New Types has been added');
    }

    /**
     * Display the specified resource.
     */
    public function show(Type $type)
    {
        //
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(Type $type)
    {
        return view('/dashboard.types.edit',[
            'type' => $type,
            'types' => Type::all()
        ]);
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, Type $type)
    {
        $rules = [
            'name' => 'required'
        ];

        if($request->slug != $type->slug){
            $rules['slug'] = 'required|unique:types';
        }

        $validatedData = $request->validate($rules);

        Type::where('id', $type->id)
        ->update($validatedData);

        return redirect('/dashboard/types')->with('success', 'New Types has been edited');
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(Type $type)
    {
        
        Type::destroy($type->id);
        
        return redirect('/dashboard/types')->with('success', 'New Types has been deleted');
    }

    public function checkSlug(Request $request)
    {   
        $slug = SlugService::createSlug(Type::class, 'slug', $request->name);
        return response()->json(['slug' => $slug]);
    }
}
