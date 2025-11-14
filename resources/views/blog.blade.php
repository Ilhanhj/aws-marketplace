@extends('layouts.main')

@section('container')
<div class="pt-24">
    <div class="xl:container m-auto px-6 text-gray-600 md:px-12 xl:px-16">
      <div class="lg:bg-gray-800 dark:lg:bg-darker lg:p-16 rounded-[4rem] space-y-6 md:flex md:gap-6 justify-center md:space-y-0 lg:items-center">
        <div class="md:7/12">
          <div class="sm:w-full rounded-3xl overflow-hidden transition-all duration-500 group-hover:rounded-xl">
            @if ($blog->image)
            <img src="{{ asset('storage/' .  $blog->image)}}"
            alt="art cover" loading="lazy" width="1000" height="667" class="w-full object-cover transition duration-500 group-hover:scale-[1.03]"/>
              @else
              <img src="https://source.unsplash.com/600x300/?coding"
              alt="art cover" loading="lazy" width="1000" height="667" class="h-56 w-full object-cover transition duration-500 group-hover:scale-[1.03]"/>
            @endif
          </div>
          <h2 class="text-3xl font-bold text-gray-900 md:text-4xl dark:text-white pt-3">
           {{ $blog->title }}
          </h2>
          <h2 class="text-xl font-semibond text-gray-900 md:text-2xl dark:text-white my-4">
            <div class="flex gap-4">
              <a href="/blogs?type={{ $blog->type->slug }}" class="px-3 py-1 rounded-full border border-gray-100 text-sm font-medium text-primary transition duration-300 hover:border-transparent hover:bg-primary hover:text-white dark:border-gray-700 dark:text-gray-300">
                {{ $blog->type->name }}
              </a>
              <a href="/blogs?author={{ $blog->author->username }}" class="block text-md font-semibold text-gray-800 dark:text-white underline">
                {{ $blog->author->name }}
               </a>
            </div>
          </h2>
           <div class="my-4"> {!! $blog->body !!}</div>
          <a
              href="/blogs"
              class="relative flex h-12 w-full items-center justify-center px-8 before:absolute before:inset-0 before:rounded-full before:bg-sky-100 before:bg-gradient-to-b before:transition before:duration-300 hover:before:scale-105 active:duration-75 active:before:scale-95 dark:before:border-gray-700 dark:before:bg-gray-50 sm:w-max"
            >
              <span
                class="relative text-base font-semibold text-sky-600 dark:text-gray-800"
                >Back to blog</span
              >
          </a>
        </div>
      </div>
    </div>
  </div>

@endsection