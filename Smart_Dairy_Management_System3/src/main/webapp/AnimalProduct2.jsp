<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Animal Product</title>
    
    <!-- Tailwind CSS for modern styling -->
    <script src="https://cdn.tailwindcss.com"></script>
    
    <!-- Google Fonts: Inter for clean typography -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    
    <!-- Font Awesome for icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

    <style>
        /* Custom styles to complement Tailwind */
        body {
            font-family: 'Inter', sans-serif;
            background-color: #f1f5f9; /* Tailwind's slate-100 */
            background-image: linear-gradient(to right top, #d1d5db, #dce0e4, #e8eaec, #f3f5f5, #ffffff);
        }
        
        /* --- Animation Keyframes --- */
        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }

        @keyframes slideInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* Class to apply entrance animations */
        .animated-form {
             animation: slideInUp 0.7s ease-out forwards;
             opacity: 0;
        }

        /* Style for the custom file input */
        .file-input-wrapper {
            position: relative;
            overflow: hidden;
            display: inline-block;
            cursor: pointer;
        }

        .file-input-wrapper input[type=file] {
            position: absolute;
            left: 0;
            top: 0;
            opacity: 0;
            cursor: pointer;
            width: 100%;
            height: 100%;
        }

        .file-input-label {
            display: flex;
            align-items: center;
            justify-content: center;
        }
    </style>
</head>
<body class="flex items-center justify-center min-h-screen p-4">

    <div class="w-full max-w-4xl mx-auto bg-white rounded-2xl shadow-2xl overflow-hidden animated-form">
        <div class="md:flex">
            <!-- Left side with image -->
            <div class="hidden md:block w-1/2 bg-cover" style="background-image: url('https://placehold.co/800x1200/a7f3d0/166534?text=Healthy+Feed');">
                <div class="bg-black bg-opacity-40 h-full flex flex-col justify-end p-8 text-white">
                    <h2 class="text-3xl font-bold mb-2">Quality Nutrition for Healthy Livestock</h2>
                    <p class="text-gray-200">Fill in the product details to add new items to your inventory.</p>
                </div>
            </div>

            <!-- Right side with form -->
            <div class="w-full md:w-1/2 p-8">
                <h2 class="text-3xl font-bold text-gray-800 mb-2">Add Animal Product</h2>
                <p class="text-gray-500 mb-6">Enter the information below.</p>
                
                <form action="SaveAnimal" method="POST" enctype="multipart/form-data" class="space-y-5">
                    
                    <div class="grid grid-cols-1 sm:grid-cols-2 gap-5">
                        <!-- Operator -->
                        <div>
                            <label for="operator" class="block text-sm font-medium text-gray-700">Operator</label>
                            <div class="relative mt-1">
                                <span class="absolute inset-y-0 left-0 flex items-center pl-3">
                                    <i class="fas fa-user-tie text-gray-400"></i>
                                </span>
                                <input type="text" id="operator" name="operator" value="<%=request.getParameter("username")%>" class="w-full pl-10 pr-3 py-2 border border-gray-300 rounded-lg focus:ring-emerald-500 focus:border-emerald-500" required>
                            </div>
                        </div>

                        <!-- Product Name -->
                        <div>
                            <label for="productName" class="block text-sm font-medium text-gray-700">Product Name</label>
                             <div class="relative mt-1">
                                <span class="absolute inset-y-0 left-0 flex items-center pl-3">
                                    <i class="fas fa-tag text-gray-400"></i>
                                </span>
                                <input type="text" id="productName" name="productName" class="w-full pl-10 pr-3 py-2 border border-gray-300 rounded-lg focus:ring-emerald-500 focus:border-emerald-500" required>
                            </div>
                        </div>
                    </div>

                    <!-- Brand -->
                    <div>
                        <label for="brand" class="block text-sm font-medium text-gray-700">Brand</label>
                        <div class="relative mt-1">
                            <span class="absolute inset-y-0 left-0 flex items-center pl-3">
                                <i class="fas fa-copyright text-gray-400"></i>
                            </span>
                            <input type="text" id="brand" name="brand" class="w-full pl-10 pr-3 py-2 border border-gray-300 rounded-lg focus:ring-emerald-500 focus:border-emerald-500" required>
                        </div>
                    </div>

                    <div class="grid grid-cols-1 sm:grid-cols-2 gap-5">
                        <!-- Weight -->
                        <div>
                            <label for="weight" class="block text-sm font-medium text-gray-700">Weight (Kg)</label>
                            <input type="number" id="weight" name="weight" step="0.01" class="mt-1 w-full p-2 border border-gray-300 rounded-lg focus:ring-emerald-500 focus:border-emerald-500" required>
                        </div>

                        <!-- Price -->
                        <div>
                            <label for="price" class="block text-sm font-medium text-gray-700">Price (₹)</label>
                            <input type="number" id="price" name="price" step="0.01" class="mt-1 w-full p-2 border border-gray-300 rounded-lg focus:ring-emerald-500 focus:border-emerald-500" required>
                        </div>
                    </div>

                    <!-- Expiry Date -->
                    <div>
                        <label for="expiryDate" class="block text-sm font-medium text-gray-700">Expiry Date</label>
                        <input type="date" id="expiryDate" name="expiryDate" class="mt-1 w-full p-2 border border-gray-300 rounded-lg focus:ring-emerald-500 focus:border-emerald-500" required>
                    </div>

                    <!-- Image Upload -->
                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-1">Product Image</label>
                        <div class="file-input-wrapper w-full border-2 border-dashed border-gray-300 rounded-lg p-6 text-center hover:border-emerald-500 transition duration-300">
                            <div class="file-input-label">
                                <div>
                                    <i class="fas fa-cloud-upload-alt text-4xl text-gray-400"></i>
                                    <p class="mt-2 text-sm text-gray-600">
                                        <span class="font-semibold text-emerald-600">Click to upload</span> or drag and drop
                                    </p>
                                    <p id="file-name" class="mt-1 text-xs text-gray-500"></p>
                                </div>
                            </div>
                            <input type="file" id="image" name="f1" accept="image/*" required onchange="document.getElementById('file-name').textContent = this.files[0].name">
                        </div>
                    </div>

                    <!-- Submit Button -->
                    <div>
                        <button type="submit" class="w-full bg-emerald-600 text-white font-bold py-3 px-4 rounded-lg hover:bg-emerald-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-emerald-500 transition-all duration-300 transform hover:scale-105 hover:shadow-xl">
                            <i class="fas fa-save mr-2"></i>Save Product
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>

</body>
</html>
