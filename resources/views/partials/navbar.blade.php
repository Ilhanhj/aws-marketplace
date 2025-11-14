<header>
    <nav class="fixed z-10 w-full dark:bg-gray-900 bg-white md:absolute md:bg-transparent">
        <div class="container m-auto px-2 md:px-12 lg:px-7">
            <div class="flex flex-wrap items-center justify-between py-4 gap-6 md:py-4 md:gap-0 relative">
                <input type="checkbox" name="toggle_nav" id="toggle_nav" class="hidden peer">
                
                <!-- LOGO -->
                <div class="w-full px-6 flex justify-between lg:w-max md:px-0">
                    <a href="#" aria-label="logo" class="flex space-x-2 items-center">
                        <div aria-hidden="true" class="flex space-x-1">
                            <div class="h-4 w-4 rounded-full bg-gray-900 dark:bg-white"></div>
                            <div class="h-6 w-2 bg-teal-500"></div>
                        </div>
                        <span class="text-2xl font-bold text-gray-900 dark:text-white">
                            Juldan's Market
                        </span>
                    </a>

                    <!-- MOBILE MENU -->
                    <div class="flex items-center lg:hidden max-h-10">
                        <label role="button" for="toggle_nav" aria-label="humburger" id="hamburger" class="relative p-6 -mr-6">
                            <div aria-hidden="true" id="line" class="m-auto h-0.5 w-6 rounded bg-sky-900 dark:bg-gray-300 transition duration-300"></div>
                            <div aria-hidden="true" id="line2" class="m-auto mt-2 h-0.5 w-6 rounded bg-sky-900 dark:bg-gray-300 transition duration-300"></div>
                        </label>
                    </div>
                </div>

                <!-- MENU -->
                <div class="hidden absolute top-full transition translate-y-1 lg:peer-checked:translate-y-0 lg:translate-y-0 left-0 
                lg:top-0 lg:relative peer-checked:flex w-full 
                lg:flex lg:flex-row flex-col 
                flex-wrap justify-end items-center 
                gap-6 p-6 rounded-xl 
                bg-white dark:bg-gray-900 lg:gap-0 
                lg:p-0  
                lg:bg-transparent lg:w-7/12">

                    <div class="text-gray-600 dark:text-gray-300 lg:pr-4 lg:w-auto w-full lg:pt-0">
                        <ul class="tracking-wide font-medium text-sm flex-col flex lg:flex-row gap-6 lg:gap-0">

                            <li>
                                <a href="/" class="block md:px-4 transition hover:text-teal-700">
                                    <span>Beranda</span>
                                </a>
                            </li>

                            <li>
                                <a href="/blogs" class="block md:px-4 transition hover:text-teal-700">
                                    <span> Produk</span>
                                </a>
                            </li>

                            <li>
                                <a href="/student" class="block md:px-4 transition hover:text-teal-700">
                                    <span>Artikel & Tips Belanja</span>
                                </a>
                            </li>

                            <li>
                                <a href="/types" class="block md:px-4 transition hover:text-teal-700">
                                    <span>Kategori</span>
                                </a>
                            </li>

                        </ul>
                    </div>

                    @auth
                    <!-- USER DROPDOWN -->
                    <div x-data="{ isOpen: false }" class="relative inline-block">
                        <button @click="isOpen = !isOpen" 
                            class="relative z-10 flex items-center p-2 text-sm text-gray-600 dark:text-white bg-white dark:bg-gray-800 border border-transparent rounded-md focus:ring">
                            <span class="mx-1">Halo, {{ auth()->user()->name }}</span>
                            <svg class="w-5 h-5 mx-1" viewBox="0 0 24 24">
                                <path d="M12 15.7L18 9.7L16.6 8.3L12 12.9L7.4 8.3L6 9.7L12 15.7Z" fill="currentColor"/>
                            </svg>
                        </button>

                        <div x-show="isOpen" @click.away="isOpen = false"
                            x-transition
                            class="absolute right-0 z-20 w-56 py-2 mt-2 bg-white rounded-md shadow-xl dark:bg-gray-800">

                            <a class="flex items-center p-3 -mt-2 text-sm hover:bg-gray-100 dark:hover:bg-gray-700">
                                <img class="w-9 h-9 rounded-full object-cover mx-1"
                                    src="https://images.unsplash.com/photo-1523779917675-b6ed3a42a561?auto=format&fit=face&w=500&q=200">

                                <div class="mx-1">
                                    <h1 class="text-sm font-semibold text-gray-700 dark:text-gray-200">{{ auth()->user()->name }}</h1>
                                    <p class="text-sm text-gray-500 dark:text-gray-400">{{ auth()->user()->email }}</p>
                                </div>
                            </a>

                            <hr class="border-gray-200 dark:border-gray-700">

                            <a href="#" class="block px-4 py-3 text-sm hover:bg-gray-100 dark:hover:bg-gray-700">
                                Dashboard Penjual
                            </a>

                            <form action="/logout" method="post" class="block px-4 py-3 text-sm hover:bg-gray-100 dark:hover:bg-gray-700">
                                @csrf
                                <button type="submit">Keluar</button>
                            </form>

                        </div>
                    </div>

                    @else

                    <!-- AUTH BUTTONS -->
                    <div class="w-full lg:pl-2 space-y-2 border-teal-200 lg:w-auto lg:space-y-0 sm:w-max lg:border-l">
                        <a href="/register">
                            <button type="button" class="w-full py-3 px-6 rounded-full transition dark:hover:bg-gray-800 sm:w-max">
                                <span class="text-teal-800 dark:text-teal-300 font-semibold text-sm">
                                    Daftar
                                </span>
                            </button>
                        </a>

                        <a href="/login">
                            <button type="button" class="w-full py-3 px-6 rounded-full transition bg-teal-300 hover:bg-teal-100 sm:w-max">
                                <span class="text-teal-900 font-semibold text-sm">
                                    Masuk
                                </span>
                            </button>
                        </a>
                    </div>

                    @endauth

                </div>
            </div>
        </div>
    </nav>
</header>
