<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Halaman | {{ $title }}</title>
    <!-- <link rel="stylesheet" href="css/style.css"> -->
    <script src="https://cdn.tailwindcss.com"></script>
    <script>
    tailwind.config = {
      theme: {
        extend: {
          colors: {
            clifford: '#7ae0df',
          }
        }
      }
    }
  </script>

<script src="//unpkg.com/alpinejs" defer></script>

  
</head>

<body class="bg-white dark:bg-gray-900">

    @include('partials.navbar')

    <div class="">  
        @yield('container')
      </div>

  </body>
                                    
</html>