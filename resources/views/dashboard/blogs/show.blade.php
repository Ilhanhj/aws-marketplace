@extends('dashboard.layouts.main')


@section('container')

<div class="scale-75 ml-44 z-0>
    <div class="lg:container m-auto px-6 text-gray-600">
      <div class="lg:bg-gray-800 dark:lg:bg-darker p-5 rounded-[4rem] space-y-6 md:flex md:gap-6 justify-center md:space-y-0 lg:items-center">
        <div class="group overflow-hidden">
            <div class="flex gap-2 pb-5">
                {{-- Back --}}
                    <a href="/dashboard/blogs" class="bg-green-500 p-2"><svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="#000000" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M19 12H6M12 5l-7 7 7 7"/></svg></a>
                 {{-- Edit --}}
                    <a href="/dashboard/blogs/{{ $blog->slug }}/edit" class="bg-yellow-500 p-2 rounded-xl">
                    <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="#fff" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polygon points="16 3 21 8 8 21 3 21 3 16 16 3"></polygon></svg>
                    </a>
                 {{-- Delete --}}
                 <form action="/dashboard/blogs/{{ $blog->slug }}" method="post">
                  @method('delete')
                  @csrf
                  <button class="bg-red-500 p-2 rounded-xl" onclick="return confirm('Are you sure ?')">
                  <a href="" class="">
                   <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="#fff" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="3 6 5 6 21 6"></polyline><path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"></path><line x1="10" y1="11" x2="10" y2="17"></line><line x1="14" y1="11" x2="14" y2="17"></line></svg>
                  </a>
                      </button>
                  </form>
                </div>
          <a href="/blogs?type={{ $blog->type->slug }}" class="bg-teal-500 text-white font-semibold p-2 "> {{ $blog->type->name }}</a>
          @if ($blog->image)
          <img src="{{ asset('storage/' .  $blog->image)}}"
          alt="art cover" loading="lazy" class="w-1/2 object-cover transition duration-500 group-hover:scale-[1.03]"/>
            @else
            <img src="https://source.unsplash.com/600x300/?coding"
            alt="art cover" loading="lazy" width="400" height="150" class="h-14 w-full object-cover transition duration-500 group-hover:scale-[1.03]"/>
          @endif
          <h2 class="text-3xl font-bold text-gray-900 md:text-4xl dark:text-white pt-7">
           {{ $blog->title }}
          </h2>
           <div class="my-4 text-gray-400 mb-5"> {!! $blog->body !!}</div>
        </div>
      </div>
    </div>
  </div>
@endsection