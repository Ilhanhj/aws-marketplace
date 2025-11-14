@extends('dashboard.layouts.main')


@section('container')
<div class="ml-auto mb-6 lg:w-[75%] xl:w-[80%] 2xl:w-[85%]">
    <div class="px-6 pt-6 2xl:container">
        <h1 class="text-3xl font-semibold text-white ml-3 py-3">Edit New Blogs</h1>
        <hr class="ml-3"></div>

        <section class="max-w-4xl ml-9 mt-10 p-6 mx-auto  bg-white rounded-md shadow-md dark:bg-gray-800">
            <h2 class="text-lg font-semibold text-gray-700 capitalize dark:text-white">Form to edit new blog</h2>
        
            <form action="/dashboard/blogs/{{ $blog->slug }}" method="post" enctype="multipart/form-data">
                @method('put')
                @csrf
                <div class="pb-5">
                    <div>
                        <label class="text-gray-700 dark:text-gray-200" for="title">Title</label>
                        <input id="title" type="text" class="block w-full px-4 py-2 mt-2 text-gray-700 bg-white border border-gray-200 rounded-md dark:bg-gray-800 dark:text-gray-300 dark:border-gray-600 focus:border-blue-400 focus:ring-blue-300 focus:ring-opacity-40 dark:focus:border-blue-300 focus:outline-none focus:ring @error('title') 
                            is-invalid
                        @enderror" name="title" required autofocus value="{{ old('title', $blog->title) }}">
                    </div>
                    @error('title')
                    <p class="text-red-500">
                        {{ $message }}
                    </p>
                    @enderror
                    <div>
                        <label class="text-gray-700 dark:text-gray-200" for="slug">Slug</label>
                        <input id="slug" type="text" class="block w-full px-4 py-2 mt-2 text-gray-700 bg-white border border-gray-200 rounded-md dark:bg-gray-800 dark:text-gray-300 dark:border-gray-600 focus:border-blue-400 focus:ring-blue-300 focus:ring-opacity-40 dark:focus:border-blue-300 focus:outline-none focus:ring @error('slug') 
                            is-invalid
                        @enderror" name="slug" required autofocus value="{{ old('slug',$blog->slug) }}">
                    </div>
                    @error('slug')
                    <p class="text-red-500">
                        {{ $message }}
                    </p>
                    @enderror
                    <div>
                        <label class="text-gray-700 dark:text-gray-200" for="type">Type</label>
                        <select class="block w-full px-4 py-2 mt-2 text-gray-700 bg-white border border-gray-200 rounded-md dark:bg-gray-800 dark:text-gray-300 dark:border-gray-600 focus:border-blue-400 focus:ring-blue-300 focus:ring-opacity-40 dark:focus:border-blue-300 focus:outline-none focus:ring" id="type" name="type_id" required autofocus value="{{ old('type') }}"> 
                        @foreach ( $types as $type)
                         @if (old('type_id',$blog->type_id) ==  $type->id)
                             <option value="{{ $type->id }}" selected>{{ $type->name }}</option>
                           @else
                             <option value="{{ $type->id }}">{{ $type->name }}</option>
                         @endif
                        @endforeach
                        </select>
                    </div>
                </div>
                <div>
                    <label class="text-gray-700 dark:text-gray-200" for="file">File</label>
                    <input type="hidden" name="oldImage" value="{{ $blog->image }}">
                    @if ($blog->image)
                    <img src="{{ asset('storage/' . $blog->image) }}" class="img-preview w-2/6" >
                    @else
                    <img class="img-preview w-2/6">
                @endif
                    <input class=" block w-full text-sm text-gray-900 border border-gray-300 rounded-lg cursor-pointer bg-gray-50 dark:text-gray-400 focus:outline-none dark:bg-gray-700 dark:border-gray-600 dark:placeholder-gray-400 @error('image') is-invalid @enderror" id="image" type="file" name="image" onchange="previewImage()">
                        <p class="mt-1 text-sm text-gray-500 dark:text-gray-300" id="file">SVG, PNG or JPG  (MAX. 1 Mb).</p>
                    @error('image')
                <p class="text-red-500">
                    {{ $message }}
                </p>
                @enderror
                    </label>
                </div>
                <div>
                    <label class="text-gray-700 dark:text-gray-200" for="body">Body</label>
                    @error('body')
                    <p class="text-red-500">
                        {{ $message }}
                    </p>
                    @enderror
                    <input id="body" type="hidden" name="body" required value="{{ old('body',$blog->body) }}" >
                    <trix-editor input="body" class="text-white"></trix-editor>    
                </div>

                <div class="flex justify-end mt-6">
                    <button class="px-8 py-2.5 leading-5 text-white transition-colors duration-300 transform bg-emerald-700 rounded-md hover:bg-emerald-600 focus:outline-none focus:bg-emerald-600">Edit Blog</button>
                </div>
                </form>
        </section>        
        <script>
            const title = document.querySelector('#title');
            const slug = document.querySelector('#slug');

            title.addEventListener('change', function(e) {  
                fetch('/dashboard/blogs/checkSlug?title=' + title.value)
                .then(response => response.json())
                .then(data => slug.value = data.slug)
            });

            document.addEventListener('trix-file-accept', function() {
                e.preventDefault();
            });

            
            function previewImage() {

                const image = document.querySelector('#image');
                const imgPreview = document.querySelector('.img-preview');

                imgPreview.style.display = 'block';

                const oFReader = new FileReader();
                oFReader.readAsDataURL(image.files[0]);

                oFReader.onload = function(oFREvent) {
                    imgPreview.src = oFREvent.target.result;
                }

}

        </script>
@endsection