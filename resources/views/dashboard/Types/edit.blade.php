@extends('dashboard.layouts.main')


@section('container')
<div class="ml-auto mb-6 lg:w-[75%] xl:w-[80%] 2xl:w-[85%]">
    <div class="px-6 pt-6 2xl:container">
        <h1 class="text-3xl font-semibold text-white ml-3 py-3">Create Types for Blogs</h1>
        <hr class="ml-3"></div>

        <section class="max-w-4xl ml-9 mt-10 p-6 mx-auto  bg-white rounded-md shadow-md dark:bg-gray-800">
            <h2 class="text-lg font-semibold text-gray-700 capitalize dark:text-white">Form to create new types</h2>
        
            <form action="/dashboard/types/{{ $type->id }}" method="post">
                @method('put')
                @csrf
                <div class="pb-5">
                    <div>
                        <label class="text-gray-700 dark:text-gray-200" for="name">Type Name</label>
                        <input id="name" type="text" class="block w-full px-4 py-2 mt-2 text-gray-700 bg-white border border-gray-200 rounded-md dark:bg-gray-800 dark:text-gray-300 dark:border-gray-600 focus:border-blue-400 focus:ring-blue-300 focus:ring-opacity-40 dark:focus:border-blue-300 focus:outline-none focus:ring @error('name') 
                            is-invalid
                        @enderror" name="name" required autofocus value="{{ old('name', $type->name) }}">
                    </div>
                    @error('name')
                    <p class="text-red-500">
                        {{ $message }}
                    </p>
                    @enderror
                    <div>
                        <label class="text-gray-700 dark:text-gray-200" for="slug">Slug</label>
                        <input id="slug" type="text" class="block w-full px-4 py-2 mt-2 text-gray-700 bg-white border border-gray-200 rounded-md dark:bg-gray-800 dark:text-gray-300 dark:border-gray-600 focus:border-blue-400 focus:ring-blue-300 focus:ring-opacity-40 dark:focus:border-blue-300 focus:outline-none focus:ring @error('slug') 
                            is-invalid
                        @enderror" name="slug" required autofocus  value="{{ old('slug', $type->slug) }}">
                    </div>
                    @error('slug')
                    <p class="text-red-500">
                        {{ $message }}
                    </p>
                    @enderror
                <div class="flex justify-end mt-6">
                    <button class="px-8 py-2.5 leading-5 text-white transition-colors duration-300 transform bg-emerald-700 rounded-md hover:bg-emerald-600 focus:outline-none focus:bg-emerald-600">Create Blog</button>
                </div>
            </div>
        </form>
        </section>        
        <script>
            const name = document.querySelector('#name');
            const slug = document.querySelector('#slug');

            name.addEventListener('change', function(e) {  
                fetch('/dashboard/types/checkSlug?name=' + name.value)
                .then(response => response.json())
                .then(data => slug.value = data.slug)
            });

        </script>
@endsection