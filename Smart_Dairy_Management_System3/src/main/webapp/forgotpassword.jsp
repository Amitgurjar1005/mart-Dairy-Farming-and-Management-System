<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>DairyFlow - Forgot Password</title>
    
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
    </style>
</head>
<body class="flex items-center justify-center min-h-screen p-4">

    <div class="w-full max-w-md mx-auto bg-white rounded-2xl shadow-2xl p-8 form-card">
        <div class="text-center mb-6">
            <h2 class="text-3xl font-bold text-gray-800">Reset Password</h2>
            <p class="text-gray-500">Enter your details to set a new password.</p>
        </div>

        <form action="forgot" method="POST">
            <div class="space-y-5">
                <!-- Role Selection -->
                <div class="relative">
                    <label for="type" class="block text-sm font-medium text-gray-600 mb-1">Select Role</label>
                    <select name="a3" id="type" class="w-full appearance-none pl-10 pr-4 py-2 border border-gray-300 rounded-lg focus:ring-emerald-500 focus:border-emerald-500 transition" required>
                        <option value="" disabled selected>Choose your role</option>
                        <option value="User">User</option>
                        <option value="operator">Operator</option>
                    </select>
                    <i class="fas fa-users absolute left-3 top-9 text-gray-400"></i>
                    <i class="fas fa-chevron-down absolute right-3 top-9 text-gray-400"></i>
                </div>

                <!-- User ID -->
                <div class="relative">
                    <label for="opuid" class="block text-sm font-medium text-gray-600 mb-1">User ID</label>
                    <input type="text" name="a1" id="opuid" placeholder="Enter your User ID" class="w-full pl-10 pr-4 py-2 border border-gray-300 rounded-lg focus:ring-emerald-500 focus:border-emerald-500 transition" required>
                    <i class="fas fa-id-card absolute left-3 top-9 text-gray-400"></i>
                </div>

                <!-- New Password -->
                <div class="relative">
                    <label for="password" class="block text-sm font-medium text-gray-600 mb-1">New Password</label>
                    <input type="password" name="a2" id="password" placeholder="Enter new password" class="w-full pl-10 pr-4 py-2 border border-gray-300 rounded-lg focus:ring-emerald-500 focus:border-emerald-500 transition" required>
                    <i class="fas fa-lock absolute left-3 top-9 text-gray-400"></i>
                    <div class="mt-2 text-sm">
                        <input type="checkbox" id="showPassword" class="h-4 w-4 text-emerald-600 border-gray-300 rounded focus:ring-emerald-500" onclick="togglePassword()">
                        <label for="showPassword" class="ml-2 text-gray-600">Show Password</label>
                    </div>
                </div>

                <!-- Submit Button -->
                <div>
                    <button type="submit" class="w-full bg-emerald-600 text-white font-bold py-3 px-4 rounded-lg hover:bg-emerald-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-emerald-500 transition-all duration-300 transform hover:scale-105">
                        <i class="fas fa-key mr-2"></i>Reset Password
                    </button>
                </div>
            </div>
        </form>

        <div class="text-center mt-6 text-xs text-gray-400">
            &copy; 2025 DairyFlow. All Rights Reserved.
        </div>
    </div>

<script>
    function togglePassword() {
        const passwordField = document.getElementById("password");
        passwordField.type = passwordField.type === "password" ? "text" : "password";
    }
</script>

</body>
</html>
