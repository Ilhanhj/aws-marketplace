<?php

namespace App\Models;

use App\Models\Type;
use App\Models\User;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Cviebrock\EloquentSluggable\Sluggable;


class Blog extends Model
{
    use HasFactory, Sluggable;

    

    protected $guarded = ['id']; 

    protected $with = ['type','author'];

    public function scopeFilter($query, array $filters)
    {
    $query->when($filters['search'] ?? false, fn($query, $search) =>
               $query->where('title', 'like', '%' . $search . '%')
                 ->orWhere('body', 'like', '%' . $search . '%')
    );


    $query->when($filters['type'] ?? false, function($query, $type){
        return $query->whereHas('type', function($query) use ($type) {
            $query->where('slug', $type);
        });
    });

    $query->when($filters['author'] ?? false, function($query, $author){
        return $query->whereHas('author', function($query) use ($author) {
            $query->where('username', $author);
        });
    });
}
    // nama method sama dengan nama modelnya agar terhubung
    public function type()
    {
        return $this->belongsTo(Type::class);
    }

    public function author() 
    {
        return $this->belongsTo(User::class, 'user_id');
    }

    public function getRouteKeyName()
    {
        return 'slug';
    }

    public function sluggable(): array
    {
        return [
            'slug' => [
                'source' => 'title'
            ]
        ];
    }
}
