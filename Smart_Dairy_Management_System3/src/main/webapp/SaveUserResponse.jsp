<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Farmer Saved</title>
    <!-- Tailwind CSS for styling -->
    <script src="https://cdn.tailwindcss.com"></script>
    <!-- Google Fonts: Inter -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <style>
        /* Apply the Inter font family */
        body {
            font-family: 'Inter', sans-serif;
        }
    </style>
</head>
<body class="bg-gray-100 flex items-center justify-center min-h-screen">

    <!-- Main Card Container -->
    <div class="bg-white rounded-2xl shadow-xl p-8 max-w-lg w-full m-4 text-gray-800">
        
        <!-- Profile Image and Success Badge -->
        <div class="relative w-32 h-32 mx-auto mb-6">
            <img 
                src="https://placehold.co/128x128/34D399/FFFFFF?text=Farmer" 
                alt="Farmer's Photo" 
                class="w-full h-full rounded-full object-cover border-4 border-green-200 shadow-md"
                onerror="this.onerror=null;this.src='https://placehold.co/128x128/CCCCCC/FFFFFF?text=No+Image';"
            >
            <%-- 
            NOTE: To display the actual farmer's photo from the database, 
            you would need a separate servlet to stream the Blob data.
            The src attribute would then point to that servlet, e.g.:
            src="imageServlet?farmerId=${d.userid}"
            --%>
            <div class="absolute bottom-0 right-0 bg-green-600 rounded-full p-1.5 border-2 border-white shadow">
                <svg class="w-5 h-5 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="3" d="M5 13l4 4L19 7"></path>
                </svg>
            </div>
        </div>

        <!-- Header Text Section -->
        <div class="text-center mb-8">
            <h1 class="text-3xl font-bold">Farmer Registered!</h1>
            <p class="text-gray-500 mt-2">The new farmer's profile has been created successfully.</p>
        </div>

        <!-- Farmer Details Section -->
        <div class="space-y-4 bg-gray-50 p-6 rounded-lg border border-gray-200">
            <div class="flex justify-between items-center">
                <span class="font-medium text-gray-600">User ID:</span>
                <span class="font-semibold text-gray-900 bg-gray-200 px-3 py-1 rounded-full text-sm">${d.userid}</span>
            </div>
            <hr>
            <div class="flex justify-between items-center">
                <span class="font-medium text-gray-600">Name:</span>
                <span class="font-semibold text-gray-900">${d.userName}</span>
            </div>
            <hr>
            <div class="flex justify-between items-center">
                <span class="font-medium text-gray-600">Email:</span>
                <span class="font-semibold text-gray-900">${d.email}</span>
            </div>
            <hr>
            <div class="flex justify-between items-center">
                <span class="font-medium text-gray-600">Mobile:</span>
                <span class="font-semibold text-gray-900">${d.mobile}</span>
            </div>
            <hr>
            <div class="flex justify-between items-center">
                <span class="font-medium text-gray-600">Password:</span>
                <%-- Note: Displaying passwords is not recommended in a real application. --%>
                <span class="font-semibold text-gray-900 font-mono tracking-wider bg-red-100 text-red-700 px-3 py-1 rounded-md">${d.password}</span>
            </div>
        </div>

        <!-- Action Button -->
        <div class="mt-8">
            <a href="farmerRegister.jsp" class="block w-full text-center bg-green-600 text-white font-bold py-3 px-4 rounded-lg hover:bg-green-700 transition duration-300 ease-in-out shadow-md hover:shadow-lg">
                Register Another Farmer
            </a>
        </div>

    </div>

</body>
</html>

