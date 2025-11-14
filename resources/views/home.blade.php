@extends('layouts.main')

@section('container')
<div>
    <!-- Background -->
    <img class="absolute  dark:block" 
         src="images/bg.png" 
         alt="image" 
         loading="lazy">

    <div class="relative container m-auto px-6 md:px-12 lg:px-7">

        <div class="py-40 lg:pt-36 w-full mx-auto flex flex-col gap-8 items-center text-center">

            <!-- Headline -->
            <h1 class="text-gray-900 dark:text-white font-bold text-4xl md:text-6xl xl:text-6xl leading-tight">
                Temukan Produk Terbaik,  
                <span class="text-teal-950 dark:text-teal-950">Tanpa Ribet.</span>
            </h1>

            <!-- Subtext -->
            <p class="text-white dark:text-white text-lg leading-relaxed max-w-2xl">
                Marketplace modern dengan ribuan pilihan produk, penjual terpercaya, 
                dan harga yang ramah dompet. Semua ada dalam satu platform mudah digunakan.
            </p>

            <!-- Search Bar -->
            <div class="w-full max-w-xl rounded-full flex items-center p-2 shadow-lg">
                <!-- Search Bar -->
<form action="/blogs" class="w-full max-w-2xl mt-4">
    <div class="relative flex items-center bg-white dark:bg-gray-900 border border-gray-200 dark:border-gray-700 
                rounded-full shadow-lg px-4 py-2">

        <!-- Icon -->
        <div class="pl-2">
            <svg class="w-6 h-6 text-gray-600 dark:text-gray-300" aria-hidden="true" xmlns="http://www.w3.org/2000/svg" 
                 fill="none" viewBox="0 0 24 24">
                <path stroke="currentColor" stroke-linecap="round" stroke-width="2" 
                      d="m21 21-3.5-3.5M17 10a7 7 0 1 1-14 0 7 7 0 0 1 14 0Z"/>
            </svg>
        </div>

        <!-- Keep Hidden Filters -->
        @if (request('type'))
            <input type="hidden" name="type" value="{{ request('type') }}">
        @endif

        @if (request('author'))
            <input type="hidden" name="author" value="{{ request('author') }}">
        @endif

        <!-- Input -->
        <input 
            type="text" 
            name="search" 
            value="{{ request('search') }}" 
            autocomplete="off"
            placeholder="Cari produk, kategori, atau lainnya..."
            class="flex-1 px-3 py-3 bg-transparent text-gray-800 dark:text-white 
                   placeholder-gray-500 dark:placeholder-gray-400 focus:outline-none"
        >

        <!-- Button -->
        <button 
            type="submit"
            class="ml-2 px-6 py-2 rounded-full bg-teal-800 hover:bg-teal-700 text-white font-semibold text-sm 
                   transition flex items-center justify-center">
            Cari
        </button>
    </div>
</form>

            </div>

            <!-- CTA Buttons -->
            <div class="flex flex-wrap gap-4 mt-4 justify-center">
                <button 
                    type="button" 
                    class="py-3 px-7 rounded-full bg-teal-800 hover:bg-teal-700 text-white font-semibold text-sm transition">
                    Mulai Belanja
                </button>

                <button 
                    type="button" 
                    class="py-3 px-7 rounded-full border border-gray-300 dark:border-gray-700 dark:hover:bg-gray-800 text-teal-900 dark:text-white font-semibold text-sm transition">
                    Lihat Kategori
                </button>
            </div>

            <!-- Category Quick Access -->
            <div class="grid grid-cols-3 sm:grid-cols-5 gap-6 mt-10">
                <div class="flex flex-col items-center text-white">
                    <div class="p-3 bg-teal-800 rounded-xl shadow-md">📱</div>
                    <p class="mt-2 text-sm">Gadget</p>
                </div>
                <div class="flex flex-col items-center text-white">
                    <div class="p-3 bg-teal-800 rounded-xl shadow-md">👟</div>
                    <p class="mt-2 text-sm">Fashion</p>
                </div>
                <div class="flex flex-col items-center text-white">
                    <div class="p-3 bg-teal-800 rounded-xl shadow-md">🍳</div>
                    <p class="mt-2 text-sm">Dapur</p>
                </div>
                <div class="flex flex-col items-center text-white">
                    <div class="p-3 bg-teal-800 rounded-xl shadow-md">🎧</div>
                    <p class="mt-2 text-sm">Aksesoris</p>
                </div>
                <div class="flex flex-col items-center text-white">
                    <div class="p-3 bg-teal-800 rounded-xl shadow-md">🏠</div>
                    <p class="mt-2 text-sm">Home</p>
                </div>
            </div>

            <!-- Trust Badges -->
            <div class="flex flex-wrap gap-6 mt-10 text-white text-sm justify-center">
                <div class="flex items-center gap-2">
                    <span class="text-xl">🔒</span>  
                    <p>Aman & Terverifikasi</p>
                </div>
                <div class="flex items-center gap-2">
                    <span class="text-xl">⚡</span>  
                    <p>Pengiriman Cepat</p>
                </div>
                <div class="flex items-center gap-2">
                    <span class="text-xl">💬</span>  
                    <p>Dukungan 24/7</p>
                </div>
            </div>

        </div>
    </div>
</div>
@endsection
