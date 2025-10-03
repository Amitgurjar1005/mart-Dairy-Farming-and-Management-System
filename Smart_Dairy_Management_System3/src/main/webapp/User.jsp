<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>DairyFlow - User Registration</title>
    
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
            background-color: #f0f9ff; /* sky-50 */
        }

        /* --- Animation Keyframes --- */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .form-card {
            animation: fadeIn 0.6s ease-in-out forwards;
        }

        /* Custom styling for file input */
        input[type="file"]::file-selector-button {
            @apply bg-emerald-500 text-white font-semibold py-2 px-4 border-none rounded-md cursor-pointer transition-colors duration-300 hover:bg-emerald-600;
        }
    </style>
</head>
<body class="flex items-center justify-center min-h-screen p-4">

    <div class="w-full max-w-md mx-auto bg-white rounded-2xl shadow-2xl p-8 form-card">
        <div class="text-center mb-6">
            <h2 class="text-3xl font-bold text-gray-800">Create New User</h2>
            <p class="text-gray-500">Register a new farmer in the system.</p>
        </div>

        <form action="User" method="post" enctype="multipart/form-data" onsubmit="return validateForm()">
            <!-- Hidden operator ID field -->
            <input type="hidden" name="operatorid" value="<%=request.getParameter("operatorid")%>">

            <div class="space-y-4">
                <!-- User ID -->
                <div class="relative">
                    <label for="userid" class="block text-sm font-medium text-gray-600 mb-1">User ID</label>
                    <input type="text" id="userid" name="userid" class="w-full pl-10 pr-4 py-2 border border-gray-300 rounded-lg bg-gray-100 cursor-not-allowed focus:outline-none" readonly required>
                    <i class="fas fa-id-card absolute left-3 top-9 text-gray-400"></i>
                    <small class="text-xs text-gray-500 mt-1">Generated automatically.</small>
                </div>

                <!-- Name -->
                <div class="relative">
                    <label for="userName" class="block text-sm font-medium text-gray-600 mb-1">Full Name</label>
                    <input type="text" id="userName" name="userName" class="w-full pl-10 pr-4 py-2 border border-gray-300 rounded-lg focus:ring-emerald-500 focus:border-emerald-500 transition" required>
                    <i class="fas fa-user absolute left-3 top-9 text-gray-400"></i>
                </div>

                <!-- Email -->
                <div class="relative">
                    <label for="Email" class="block text-sm font-medium text-gray-600 mb-1">Email</label>
                    <input type="email" id="Email" name="Email" class="w-full pl-10 pr-4 py-2 border border-gray-300 rounded-lg focus:ring-emerald-500 focus:border-emerald-500 transition" required>
                    <i class="fas fa-envelope absolute left-3 top-9 text-gray-400"></i>
                </div>

                <!-- Mobile -->
                <div>
                    <label for="Mobile" class="block text-sm font-medium text-gray-600 mb-1">Mobile Number</label>
                    <div id="mobile-container" class="flex items-center border border-gray-300 rounded-lg focus-within:ring-1 focus-within:ring-emerald-500 focus-within:border-emerald-500 transition-all duration-300">
                        <span class="pl-3 pr-2 text-gray-500">+91</span>
                        <input type="tel" id="Mobile" name="Mobile" placeholder="98765 43210" class="w-full p-2 border-l border-gray-200 focus:outline-none rounded-r-lg" required>
                    </div>
                    <div id="mobile-error" class="text-red-500 text-xs mt-1 h-3"></div>
                </div>


                <!-- Password -->
                <div>
                    <div class="relative">
                        <label for="password" class="block text-sm font-medium text-gray-600 mb-1">Password</label>
                        <input type="password" id="password" name="password" class="w-full pl-10 pr-4 py-2 border border-gray-300 rounded-lg focus:ring-emerald-500 focus:border-emerald-500 transition" required>
                        <i class="fas fa-lock absolute left-3 top-9 text-gray-400"></i>
                    </div>
                    <div id="password-error" class="text-red-500 text-xs mt-1 h-3"></div>
                    <div class="mt-2 text-sm">
                        <input type="checkbox" id="showPassword" class="h-4 w-4 text-emerald-600 border-gray-300 rounded focus:ring-emerald-500" onclick="togglePassword('password')">
                        <label for="showPassword" class="ml-2 text-gray-600">Show Password</label>
                    </div>
                </div>

                <!-- Farmer Photo -->
                <div>
                    <label for="Farmerphoto" class="block text-sm font-medium text-gray-600 mb-1">Upload Photo</label>
                    <input type="file" id="Farmerphoto" name="f1" accept="image/*" class="w-full text-sm text-gray-500 file:mr-4 file:py-2 file:px-4 file:rounded-full file:border-0 file:text-sm file:font-semibold file:bg-emerald-50 file:text-emerald-700 hover:file:bg-emerald-100" required>
                </div>

                <!-- Submit Button -->
                <div>
                    <button type="submit" class="w-full bg-emerald-600 text-white font-bold py-3 px-4 rounded-lg hover:bg-emerald-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-emerald-500 transition-all duration-300 transform hover:scale-105">
                        <i class="fas fa-user-plus mr-2"></i>Register User
                    </button>
                </div>
            </div>
        </form>

        <div class="text-center mt-6 text-xs text-gray-400">
            &copy; 2025 DairyFlow. All Rights Reserved.
        </div>
    </div>

<script>
    function togglePassword(id) {
        const field = document.getElementById(id);
        field.type = field.type === "password" ? "text" : "password";
    }

    let randomNum; // fixed random number per page load
    function generateUserId() {
        if (!randomNum) {
            randomNum = Math.floor(1000 + Math.random() * 9000); // 4-digit random
        }
        return "@" + randomNum;
    }

    function validateForm() {
        let isValid = true;
        
        // --- Mobile Validation ---
        const phoneInput = document.getElementById("Mobile");
        const phone = phoneInput.value;
        const mobileError = document.getElementById("mobile-error");
        const mobileContainer = document.getElementById("mobile-container");
        
        mobileError.textContent = "";
        mobileContainer.classList.remove("border-red-500");

        if (phone.length !== 10 || isNaN(phone)) {
            mobileError.textContent = "Phone number must be exactly 10 digits.";
            mobileContainer.classList.add("border-red-500");
            isValid = false;
        }

        // --- Password Validation ---
        const passwordInput = document.getElementById("password");
        const password = passwordInput.value;
        const passwordError = document.getElementById("password-error");

        passwordError.textContent = "";
        passwordInput.classList.remove("border-red-500");
        
        if (password.length < 4) {
            passwordError.textContent = "Password must be at least 4 characters long.";
            passwordInput.classList.add("border-red-500");
            isValid = false;
        }

        return isValid;
    }

    document.addEventListener("DOMContentLoaded", function () {
        const idField = document.getElementById("userid");
        idField.value = generateUserId(); // Generate ID on load

        // --- Event Listeners to clear errors on input ---
        const mobileInput = document.getElementById("Mobile");
        mobileInput.addEventListener("input", function() {
            document.getElementById("mobile-error").textContent = "";
            document.getElementById("mobile-container").classList.remove("border-red-500");
        });

        const passwordInput = document.getElementById("password");
        passwordInput.addEventListener("input", function() {
             document.getElementById("password-error").textContent = "";
             passwordInput.classList.remove("border-red-500");
        });
    });
</script>

</body>
</html>

