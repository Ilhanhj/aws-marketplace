<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\User;

class RegisterController extends Controller
{
    public function index()
    {
        return view('register.index',[
            'title' => 'Register'
        ]);
    }

    public function store(Request $request)
    {   
        $validatedData = $request->validate([
            'name' => ['required','min:8','max:255'],
            'username' => ['required','min:8','max:255','unique:users'],
            'email' => ['required','email:dns','unique:users'],
            'password' => ['required','min:8','max:255']
        ]);
        User::create($validatedData);

        return redirect('/login')->with('success','Register is successfully made. Please Login to your new Accout');
    }
}
