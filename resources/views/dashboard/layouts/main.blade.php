<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard        </title>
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

  <link rel="stylesheet" type="text/css" href="https://unpkg.com/trix@2.0.8/dist/trix.css">
  <script type="text/javascript" src="https://unpkg.com/trix@2.0.8/dist/trix.umd.min.js"></script>
  <script src="//unpkg.com/alpinejs" defer></script>

  <style>
    trix-toolbar [data-trix-button-group] {
      background-color: #5eead4;
    } 
    
    trix-toolbar [data-trix-button-group="file-tools"] {
      display: none;
    }

    .trix-content * {
      color: #fff;
    }
  </style>
  
</head>
@include('dashboard.layouts.sidebar')
@include('dashboard.layouts.header')

<body class="bg-white dark:bg-gray-900">
      
        @yield('container')

    </div>
  </body>
                                      
                                    
</html>