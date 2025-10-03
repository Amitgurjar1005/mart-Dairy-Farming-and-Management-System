<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>File Upload and Search</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 20px;
            padding: 0;
            background-color: #f4f4f9;
            color: #333;
        }
        h1 {
            color: #555;
        }
        form {
            margin-bottom: 20px;
            padding: 15px;
            border: 1px solid #ccc;
            border-radius: 5px;
            background: #fff;
            max-width: 500px;
        }
        label {
            font-weight: bold;
            display: block;
            margin-bottom: 5px;
        }
        input, button {
            width: 100%;
            margin-bottom: 10px;
            padding: 10px;
            font-size: 14px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }
        button {
            background-color: #007bff;
            color: #fff;
            border: none;
            cursor: pointer;
        }
        button:hover {
            background-color: #0056b3;
        }
    </style>
    <script>
        function validateUploadForm() {
         
            const codeInput = document.querySelector('input[name="code"]');
            const nameInput = document.querySelector('input[name="name"]');
            const ageInput = document.querySelector('input[name="age"]');

           
            if (!codeInput.value.trim()) {
                alert('Please enter a code.');
                return false;
            }
            if (!nameInput.value.trim()) {
                alert('Please enter a name.');
                return false;
            }
            if (!ageInput.value.trim() || isNaN(ageInput.value) || ageInput.value <= 0) {
                alert('Please enter a valid age.');
                return false;
            }
            return true;
        }
    </script>
</head>
<body>

    <h1>File Upload and Search</h1>

    <!-- Upload Form -->
    <form id="uploadForm" action="upload" method="POST" enctype="multipart/form-data" onsubmit="return validateUploadForm()">
        <label for="file">Select a file (image, audio, PDF, etc.):</label>
        <input type="file" id="file" name="file" accept="image/*,audio/*,.pdf">
 <label for="file">Select a file (image, audio, PDF, etc.):</label>
        <input type="file"  name="file2" accept="video/*,audio/*,.pdf" >
        <label for="code">Code:</label>
        <input type="text" name="code" id="code" placeholder="Enter unique code" required>

        <label for="name">Name:</label>
        <input type="text" name="name" id="name" placeholder="Enter your name" required>

        <label for="age">Age:</label>
        <input type="number" name="age" id="age" placeholder="Enter your age" required>

        <button type="submit">Upload</button>
    </form>

    <!-- Search Form -->
    <form action="search" method="GET">
        <label for="search-code">Search by Code:</label>
        <input type="text" id="search-code" name="code" placeholder="Enter code to search" required>
        <button type="submit">Search</button>
    </form>

</body>
</html>
