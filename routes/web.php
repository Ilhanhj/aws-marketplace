<?php

use App\Models\Type;
use App\Models\User;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\BlogController;
use App\Http\Controllers\LoginController;
use App\Http\Controllers\RegisterController;
use App\Http\Controllers\AdminTypeController;
use App\Http\Controllers\DashboardBlogController;

/*
|--------------------------------------------------------------------------
| Web Routes
|--------------------------------------------------------------------------
|
| Here is where you can register web routes for your application. These
| routes are loaded by the RouteServiceProvider and all of them will
| be assigned to the "web" middleware group. Make something great!
|
*/

Route::get('/', function () {
    return view('home',[
        'title' => 'Home',
    ]);
});

Route::get('/student',function() {
    return view('student',[
        'title' => 'Student',

    ]);
});

// Notes : Bagian Blogs
// Multiple Blogs
Route::get('/blogs', [BlogController::class, 'index']);
// Single Page
Route::get('/blogs/{blog:slug}', [BlogController::class, 'show']);

// Notes : Bagian Type
// 3 Types
Route::get('/types', function() {
    return view('types', [
        'title' => 'Blog Categories',
        'types' => Type::all()
    ]);
}); 


// Notes : Bagian Login dan Register
Route::get('/login', [LoginController::class, 'index'])->name('login')->middleware('guest');
Route::post('/login', [LoginController::class, 'authenticate']);
Route::post('/logout', [LoginController::class, 'logout']);
Route::get('/register', [RegisterController::class,'index'])->middleware('guest');
Route::post('/register', [RegisterController::class,'store']);

Route::get('/dashboard', function(){
    return view('dashboard.index');
         })->middleware('auth');

Route::get('/dashboard/blogs/checkSlug', [DashboardBlogController::class, 'checkSlug'])->middleware('auth');
Route::resource('/dashboard/blogs', DashboardBlogController::class )->middleware('auth');

Route::get('/dashboard/types/checkSlug', [AdminTypeController::class, 'checkSlug']);
Route::resource('/dashboard/types', AdminTypeController::class)->except('show')->middleware('admin');