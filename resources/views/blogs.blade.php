@extends('layouts.main')

@section('container')

  
<div class="pt-28">
    <div class="container m-auto px-6 text-gray-600 md:px-12 xl:px-6">
      <div class="mb-2 space-y-2 text-center">
        <h2 class="text-3xl font-bold text-gray-800 md:text-4xl dark:text-white">{{ $title }} Blog's</h2>
        <p class="text-gray-600 dark:text-gray-300 lg:mx-auto lg:w-6/12">
          Quam hic dolore cumque voluptate rerum beatae et quae, tempore sunt, debitis dolorum
          officia aliquid explicabo? Excepturi, voluptate?
        </p>
      </div>
      <div class="flex justify-center mb-2">
        <form action="/blogs" class="w-1/2 mt-5 justify-end">
            <div class="relative flex items-center px-2 p-1 rounded-xl bg-white dark:bg-gray-900 border dark:border-gray-700 border-primary/10 shadow-md md:p-2 lg:pr-3">
                <div class="pl-6 py-3">
                  <svg class="w-6 h-6 text-gray-800 dark:text-white" aria-hidden="true" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24">
                    <path stroke="currentColor" stroke-linecap="round" stroke-width="2" d="m21 21-3.5-3.5M17 10a7 7 0 1 1-14 0 7 7 0 0 1 14 0Z"/>
                  </svg>
                </div>
                @if (request('type'))
                <input type="hidden" name="type" value="{{ request('type') }}">          
              @endif
              @if (request('author'))
              <input type="hidden" name="author" value="{{ request('author') }}">          
            @endif
                <input autocomplete="text" placeholder="Cari" class="w-full p-4 rounded-full dark:placeholder-white text-white bg-transparent" type="text" name="search" value="{{ request('search') }}">
                <div class="md:pr-1.5 lg:pr-0">
                    <button type="submit" title="Start buying" class="relative h-12 w-20 sm:w-auto ml-auto sm:px-6 before:absolute before:inset-0 before:rounded-full before:bg-primary dark:before:bg-teal-950 before:transition before:duration-300 hover:before:scale-105 active:duration-75 active:before:scale-95">
                        <span class="relative hidden w-max text-white dark:text-teal-500 font-semibold md:block">
                            Cari
                        </span>
                        <svg xmlns="http://www.w3.org/2000/svg" class="relative h-6 w-6 mx-auto text-white dark:text-teal-500 md:hidden" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
                            <path stroke-linecap="round" stroke-linejoin="round" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z" />
                        </svg>
                    </button>
                </div>
            </div>
        </form>
      </div>
      @if ($blogs->count())
      <div class="grid grid-cols-1 lg:grid-cols-2 gap-6">
        @foreach ($blogs as $blog)
          <div class="group relative -mx-4 sm:-mx-8 p-6 sm:p-8 rounded-3xl bg-white dark:bg-transparent border border-transparent hover:border-gray-100 dark:shadow-none dark:hover:border-gray-700 dark:hover:bg-gray-800 shadow-2xl shadow-transparent hover:shadow-gray-600/10 sm:gap-8 sm:flex transition duration-300 hover:z-10">
            <div class="sm:w-2/6 rounded-3xl overflow-hidden transition-all duration-500 group-hover:rounded-xl">
              @if ($blog->image)
          <img src="{{ asset('storage/' .  $blog->image)}}"
          alt="art cover" loading="lazy" width="1000" height="667" class="w-full h-full object-cover transition duration-500 group-hover:scale-[1.03]"/>
            @else
            <img src="https://source.unsplash.com/600x300/?coding"
            alt="art cover" loading="lazy" width="1000" height="667" class="h-56 w-full object-cover transition duration-500 group-hover:scale-[1.03]"/>
          @endif
            </div>

            <div class="sm:p-2 sm:pl-0 sm:w-4/6">
              <span class="mt-4 mb-2 inline-block font-medium text-gray-400 dark:text-gray-500 sm:mt-0">{{ $blog->created_at->diffForHumans()  }}</span>
              <a href="/blogs/{{ $blog->slug }}" class="block text-2xl font-semibold text-gray-800 dark:text-white underline">
               {{ $blog->title }}
              </a>
              <p class="my-6 text-gray-600 dark:text-gray-300">
                {{ $blog->excerpt }}
              </p>
  
              <div class="flex gap-4"> 
                <a href="/blogs?type={{ $blog->type->slug }}" class="px-3 py-1 rounded-full border border-gray-100 text-sm font-medium text-primary transition duration-300 hover:border-transparent hover:bg-primary hover:text-white dark:border-gray-700 dark:text-gray-300">
                  {{ $blog->type->name }}
                </a>
                <a href="/blogs?author={{ $blog->author->username }}" class="block text-md font-semibold text-gray-800 dark:text-white underline">
                  {{ $blog->author->name }}
                 </a>
              </div>
            </div>
          </div>
        
          @endforeach

      </div>
    </div>
  </div>
  @else
<p class="text-center text-2xl">Posts Not Found</p>
@endif
      

<div class="flex justify-end xl:container pb-2">
  <div class="flex">
    {{ $blogs->links() }}
    </div>
</div>
@endsection