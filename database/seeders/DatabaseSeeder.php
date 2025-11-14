<?php

namespace Database\Seeders;

// use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use App\Models\Blog;
use App\Models\Type;
use App\Models\User;
use Illuminate\Database\Seeder;

class DatabaseSeeder extends Seeder
{
    /**
     * Seed the application's database.
     */
    public function run(): void
    {
        User::create([
            'name' => 'Ilhan Haffiyan Juldan',
            'username' => 'han',
            'email' => 'ilhanzuldan11@gmail.com',
            'password' => bcrypt('123123123'),
            'is_admin' => true

        ]);

       User::factory(5)->create();
       Blog::factory(20)->create();
       Type::factory(5)->create();



        // Type::create([
        //     'name'=> 'Backend',
        //     'slug'=> 'backend'
        // ]);

        // Type::create([
        //     'name'=> 'Frontend',
        //     'slug'=> 'frontend'
        // ]);

        // Type::create([
        //     'name'=> 'UIUX',
        //     'slug'=> 'uiux'
        // ]);
    }
}