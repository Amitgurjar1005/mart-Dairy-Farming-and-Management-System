<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Smart Dairy & Management System</title>
    <!-- Using a more modern, clean font -->
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@300;400;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://fonts.googleapis.com/icon?family=Material+Icons">
    
    <style>
        /* --- General Reset & Page Styling --- */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Montserrat', sans-serif;
            /* A clean, modern green gradient background */
            background: linear-gradient(135deg, #e8f5e9 0%, #c8e6c9 100%);
            color: #333;
            line-height: 1.6;
            padding-bottom: 70px; /* Space for the fixed footer */
            overflow-x: hidden; /* Prevent horizontal scroll from animations */
        }

        /* --- Animated Background Shapes --- */
        .background-shapes {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            z-index: -1;
            overflow: hidden;
        }

        .shape {
            position: absolute;
            list-style: none;
            display: block;
            background: rgba(255, 255, 255, 0.2);
            animation: float 20s linear infinite;
            bottom: -150px;
            border-radius: 50%;
        }

        .shape:nth-child(1) { left: 10%; width: 80px; height: 80px; animation-delay: 0s; }
        .shape:nth-child(2) { left: 20%; width: 30px; height: 30px; animation-delay: 2s; animation-duration: 12s; }
        .shape:nth-child(3) { left: 25%; width: 50px; height: 50px; animation-delay: 4s; }
        .shape:nth-child(4) { left: 40%; width: 60px; height: 60px; animation-delay: 0s; animation-duration: 18s; }
        .shape:nth-child(5) { left: 65%; width: 20px; height: 20px; animation-delay: 0s; }
        .shape:nth-child(6) { left: 75%; width: 110px; height: 110px; animation-delay: 3s; }
        .shape:nth-child(7) { left: 90%; width: 150px; height: 150px; animation-delay: 7s; }

        @keyframes float {
            0% { transform: translateY(0) rotate(0deg); opacity: 1; }
            100% { transform: translateY(-1000px) rotate(720deg); opacity: 0; }
        }

        /* --- Header Styling --- */
        header {
            color: white;
            padding: 40px 20px;
            text-align: center;
            /* A professional, deep green for the header */
            background-color: #1E5631;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
            border-bottom: 5px solid #2ECC71;
        }

        header .header-content {
             display: flex;
             flex-direction: column;
             align-items: center;
             justify-content: center;
        }
        
        header h1 {
            font-size: 2.8rem;
            font-weight: 700;
            letter-spacing: 1px;
            margin-bottom: 10px;
        }

        header .material-icons {
            font-size: 3rem;
            margin-bottom: 10px;
            color: #2ECC71;
        }

        header p {
            font-size: 1.1rem;
            font-weight: 300;
            opacity: 0.9;
        }

        /* --- Footer Styling --- */
        footer {
            background-color: #1E5631; /* Match header color */
            color: white;
            padding: 15px 0;
            text-align: center;
            position: fixed;
            width: 100%;
            bottom: 0;
            font-size: 0.9rem;
            box-shadow: 0 -4px 10px rgba(0, 0, 0, 0.15);
        }

        /* --- Form Container --- */
        .form-container {
            background-color: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            padding: 40px;
            margin: 40px auto;
            width: 90%;
            max-width: 450px;
            border-radius: 16px;
            box-shadow: 0 15px 35px rgba(44, 62, 80, 0.2);
            border: 1px solid rgba(255, 255, 255, 0.2);
            text-align: center;
            opacity: 0;
            transform: translateY(20px);
            animation: fadeInUp 0.8s ease-out forwards;
        }

        @keyframes fadeInUp {
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .form-container h2 {
            font-size: 2rem;
            color: #1E5631;
            margin-bottom: 30px;
            font-weight: 600;
        }

        /* --- Form Elements --- */
        .input-group {
            position: relative;
            margin-bottom: 20px;
        }

        .input-group .material-icons {
            position: absolute;
            left: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: #95a5a6;
            transition: color 0.3s;
        }
        
        label {
            display: block;
            text-align: left;
            margin-bottom: 8px;
            font-weight: 600;
            color: #34495e;
            font-size: 0.9rem;
        }
       
        input[type="text"], input[type="password"], select {
            width: 100%;
            padding: 12px 15px 12px 50px; /* Space for icon */
            border: 2px solid #bdc3c7;
            border-radius: 8px;
            font-size: 16px;
            font-family: 'Montserrat', sans-serif;
            background-color: #ecf0f1;
            transition: border-color 0.3s, box-shadow 0.3s;
        }

        .input-group:focus-within .material-icons {
             color: #2ECC71;
        }

        input[type="text"]:focus, input[type="password"]:focus, select:focus {
            border-color: #2ECC71;
            box-shadow: 0 0 0 4px rgba(46, 204, 113, 0.2);
            outline: none;
        }
        
        select {
             padding-left: 15px; /* Select doesn't need icon padding */
        }

        /* Submit Button */
        input[type="submit"] {
            background: linear-gradient(45deg, #2ECC71, #28a745);
            color: white;
            border: none;
            padding: 15px;
            cursor: pointer;
            font-size: 1.1rem;
            font-weight: 600;
            border-radius: 8px;
            margin-top: 20px;
            width: 100%;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
            transition: all 0.3s ease;
        }

        input[type="submit"]:hover {
            transform: translateY(-3px);
            box-shadow: 0 6px 20px rgba(0, 0, 0, 0.3);
        }
        input[type="submit"]:active {
            transform: translateY(-1px);
        }

        /* --- Links & Actions Section --- */
        .links-container {
            margin-top: 30px;
            font-size: 0.9rem;
        }
      
        .links-container a {
            color: #1E5631;
            text-decoration: none;
            font-weight: 600;
            margin: 0 10px;
            position: relative;
            padding-bottom: 3px;
        }
        
        .links-container a::after {
            content: '';
            position: absolute;
            width: 0;
            height: 2px;
            bottom: 0;
            left: 50%;
            background-color: #2ECC71;
            transition: all 0.3s ease;
        }
        
        .links-container a:hover::after {
            width: 100%;
            left: 0;
        }
        
        .checkbox-container {
            margin-top: 15px;
            text-align: left;
            font-size: 0.9rem;
            color: #555;
            display: flex;
            align-items: center;
        }

        #showPassword {
            margin-right: 8px;
        }
    </style>

    <script>
        function togglePassword() {
            var passwordField = document.getElementById("password");
            var checkbox = document.getElementById("showPassword");
            passwordField.type = checkbox.checked ? "text" : "password";
        }
    </script>
</head>
<body>
    
    <!-- Animated shapes in the background -->
    <ul class="background-shapes">
        <li></li><li></li><li></li><li></li><li></li><li></li><li></li>
    </ul>

    <header>
        <div class="header-content">
            <!-- Icon representing data and management -->
            <span class="material-icons">analytics</span> 
            <h1>Smart Dairy Hub</h1>
        </div>
        <p>Intelligent Solutions for Modern Dairy Farming</p>
    </header>

    <div class="form-container">
        <form action="verify" method="POST"> 
            <h2>System Login</h2>
            
            <label for="userId">User ID:</label>
            <div class="input-group">
                <span class="material-icons">person</span>
                <input type="text" name="a1" id="userId" placeholder="Enter your User ID" required>
            </div>

            <label for="password">Password:</label>
            <div class="input-group">
                 <span class="material-icons">lock</span>
                 <input type="password" name="a2" id="password" placeholder="Enter your password" required>
            </div>
            
            <div class="checkbox-container">
                <input type="checkbox" id="showPassword" onclick="togglePassword()">
                <label for="showPassword" style="margin-bottom:0; font-weight:normal;">Show Password</label>
            </div>

            <label for="role" style="margin-top: 20px;">Select Role:</label>
            <select name="a3" id="role" required>
                <option value="" disabled selected>Choose your role</option> 
                <option value="OPERATOR">Dairy Manager</option>
                <option value="USERS">Users</option> 
            </select>

            <input type="submit" value="Login">
        </form>

        <div class="links-container">
          
            <a href="forgotpassword.jsp">Forgot Password?</a>
        </div>
    </div>
    <footer>
        &copy; 2025 Smart Dairy Hub. All rights reserved.
    </footer>
</body>
</html>

