<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>DairyFlow - Product Registration Success</title>

    <!-- Tailwind CSS for modern styling -->
    <script src="https://cdn.tailwindcss.com"></script>
    
    <!-- Google Fonts: Inter for clean typography -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    
    <!-- Font Awesome for icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

    <style>
        body {
            font-family: 'Inter', sans-serif;
            background-color: #f3f4f6; /* gray-100 */
        }
        
        /* --- Animation Keyframes --- */
        @keyframes popIn {
            0% { opacity: 0; transform: scale(0.5); }
            100% { opacity: 1; transform: scale(1); }
        }

        .animated-card {
             animation: popIn 0.6s cubic-bezier(0.25, 0.46, 0.45, 0.94) forwards;
        }
        
        .success-checkmark__circle {
            stroke-dasharray: 166;
            stroke-dashoffset: 166;
            stroke-width: 2;
            stroke-miterlimit: 10;
            stroke: #22c55e; /* green-500 */
            fill: none;
            animation: stroke 0.6s cubic-bezier(0.65, 0, 0.45, 1) forwards;
        }

        .success-checkmark__check {
            transform-origin: 50% 50%;
            stroke-dasharray: 48;
            stroke-dashoffset: 48;
            animation: stroke 0.3s cubic-bezier(0.65, 0, 0.45, 1) 0.8s forwards;
        }

        @keyframes stroke {
            100% { stroke-dashoffset: 0; }
        }
    </style>
</head>
<body class="flex flex-col min-h-screen">

    <!-- Header -->
    <header class="bg-green-600 text-white shadow-lg">
        <div class="container mx-auto px-6 py-4 text-center">
            <h1 class="text-3xl font-bold">DairyFlow</h1>
            <p class="text-green-200">Smart Dairy And Management System</p>
        </div>
    </header>

    <!-- Main Content -->
    <main class="flex-grow flex items-center justify-center p-4">
        <div class="w-full max-w-lg mx-auto bg-white rounded-2xl shadow-2xl p-8 text-center animated-card">
            
            <!-- Animated Success Icon -->
            <div class="mx-auto mb-4 h-20 w-20">
                <svg class="success-checkmark" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 52 52">
                    <circle class="success-checkmark__circle" cx="26" cy="26" r="25" fill="none"/>
                    <path class="success-checkmark__check" fill="none" stroke="#22c55e" stroke-width="4" d="M14.1 27.2l7.1 7.2 16.7-16.8"/>
                </svg>
            </div>

            <h1 class="text-3xl font-bold text-gray-800 mb-2">Product Registered!</h1>
            <p class="text-gray-500 mb-6">The product has been successfully added to the system.</p>
            
            <!-- Product Details -->
            <div class="bg-gray-50 rounded-lg p-4 text-left space-y-3 border border-gray-200">
                 <p class="flex justify-between"><span class="font-semibold text-gray-600">Product Name:</span> <span class="text-gray-800 font-medium">${d.productName}</span></p>
                 <p class="flex justify-between"><span class="font-semibold text-gray-600">Product Type:</span> <span class="text-gray-800 font-medium">${d.productCompany}</span></p>
                 <p class="flex justify-between"><span class="font-semibold text-gray-600">Quantity:</span> <span class="text-gray-800 font-medium">${d.quantity}</span></p>
                 <p class="flex justify-between"><span class="font-semibold text-gray-600">Unit Price:</span> <span class="text-gray-800 font-medium">₹${d.unitPrice}</span></p>
                 <div class="text-left">
                     <span class="font-semibold text-gray-600">Description:</span>
                     <p class="text-gray-700 text-sm mt-1">${d.description}</p>
                 </div>
            </div>

            <!-- Action Buttons -->
            <div class="mt-8 space-y-3">
                <a href="OperatorDashBoard.jsp?username=${id}" class="block w-full bg-green-600 text-white font-bold py-3 px-4 rounded-lg hover:bg-green-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-green-500 transition-all duration-300 transform hover:scale-105">
                    <i class="fas fa-tachometer-alt mr-2"></i>Go to Dashboard
                </a>
                <a href="Dairyproduct.jsp" class="block w-full bg-gray-200 text-gray-700 font-bold py-3 px-4 rounded-lg hover:bg-gray-300 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-gray-400 transition-all duration-300 transform hover:scale-105">
                    <i class="fas fa-plus mr-2"></i>Add Another Product
                </a>
            </div>
        </div>
    </main>

    <!-- Footer -->
    <footer class="bg-green-600 text-white text-center py-3 mt-auto">
        &copy; 2025 DairyFlow. All rights reserved.
    </footer>

</body>
</html>

