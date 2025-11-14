<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Blog;
use App\Models\Type;
use App\Models\User;


class BlogController extends Controller
{
    public function index() {

        $title = '';

        if(request('type')){
            $type = Type::firstWhere('slug', request('type'));
            $title = ' in ' . $type->name;
        }

        if(request('author')){
            $author = User::firstWhere('username', request('author'));
            $title = ' in ' . $author->name;

        }

        return view('blogs',[
        'title' => "All Blogs",
        'blogs' => Blog::latest()->filter(request(['search','type','author']))->paginate(5)->withQueryString() 
        ]);
    }

    public function show(Blog $blog) {
        return view('blog',[
            'title' => 'Single Blog',
            'blog' => $blog
        ]);
}

}
