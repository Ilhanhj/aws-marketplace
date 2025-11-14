@extends('layouts.main')

@section('container')
<div class="pt-28">
      <div  class="pt-12 pb-2">
        <div class="xl:container m-auto px-6 text-gray-600 md:px-12 xl:px-6">
          <div class="mb-12 space-y-2 text-center">
            <h2 class="text-3xl font-bold text-gray-800 md:text-4xl dark:text-white">Types</h2>
            <p class="lg:mx-auto lg:w-6/12 text-gray-600 dark:text-gray-300">
              Postingan-postingan Types.
            </p>
          </div>           

  <div class="py-2">
  <div class="xl:container m-auto px-6 text-gray-500 md:px-12">
    <div
      class="mt-16 grid divide-x divide-y divide-gray-100 dark:divide-gray-700 overflow-hidden rounded-3xl border border-gray-100 dark:border-gray-700 sm:grid-cols-2 lg:grid-cols-3 lg:divide-y-0 xl:grid-cols-3"
    >
    @foreach ( $types as $type)
      <div class="group relative bg-white dark:bg-gray-800 transition hover:z-[1] hover:shadow-2xl hover:shadow-gray-600/10">
        <div class="relative space-y-8 py-12 p-8">
          <img
            src="https://cdn-icons-png.flaticon.com/512/4341/4341139.png"
            class="w-12"
            width="512"
            height="512"
            alt="burger illustration"
          />

          <div class="space-y-2">
            <a href="/blogs?type={{$type->slug }}"
              class="text-xl font-medium text-gray-700 dark:text-white transition group-hover:text-primary"
            >
              {{ $type->name }}
            </a>
            <p class="text-sm text-gray-600 dark:text-gray-300">
              Semua blog yang membahas tentang {{ $type->name }}
            </p>
          </div>
          <a href="/blogs?type={{$type->slug }}" class="flex items-center justify-between group-hover:text-primary">
            <span class="text-sm">Read more</span>
            <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor" class="w-5 h-5 -translate-x-4 text-2xl opacity-0 transition duration-300 group-hover:translate-x-0 group-hover:opacity-100">
              <path fill-rule="evenodd" d="M12.97 3.97a.75.75 0 011.06 0l7.5 7.5a.75.75 0 010 1.06l-7.5 7.5a.75.75 0 11-1.06-1.06l6.22-6.22H3a.75.75 0 010-1.5h16.19l-6.22-6.22a.75.75 0 010-1.06z" clip-rule="evenodd" />
            </svg>                
          </a>
        </div>
      </div>
      @endforeach
    </div>
  </div>
</div>
                                    
        </div>
      </div>
@endsection



