<?php

namespace App\Models;

use App\Models\Blog;
use Cviebrock\EloquentSluggable\Sluggable;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;


class Type extends Model
{
    use HasFactory,Sluggable;
    protected $guarded = ['id'];

    public function blogs() 
    {
        return $this->hasMany(Blog::class);
    }

    public function sluggable(): array
    {
        return [
            'slug' => [
                'source' => 'name'
            ]
        ];
    }
}
