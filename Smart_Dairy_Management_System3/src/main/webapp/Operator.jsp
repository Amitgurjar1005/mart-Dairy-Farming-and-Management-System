<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Smart Dairy Hub - Manager Registration</title>
    <!-- Modern Font -->
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@300;400;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://fonts.googleapis.com/icon?family=Material+Icons">
    
    <style>
        /* Reset & General */
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: 'Montserrat', sans-serif;
            background: linear-gradient(135deg, #e8f5e9 0%, #c8e6c9 100%);
            color: #333;
            padding-bottom: 70px;
            overflow-x: hidden;
        }

        /* Background animation */
        .background-shapes { position: fixed; top: 0; left: 0; width: 100%; height: 100%; z-index: -1; overflow: hidden; }
        .shape { position: absolute; list-style: none; background: rgba(255, 255, 255, 0.2); animation: float 20s linear infinite; bottom: -150px; border-radius: 50%; }
        .shape:nth-child(1){ left: 10%; width: 80px; height: 80px; }
        .shape:nth-child(2){ left: 20%; width: 30px; height: 30px; animation-delay: 2s; animation-duration: 12s; }
        .shape:nth-child(3){ left: 25%; width: 50px; height: 50px; animation-delay: 4s; }
        .shape:nth-child(4){ left: 40%; width: 60px; height: 60px; animation-duration: 18s; }
        .shape:nth-child(5){ left: 65%; width: 20px; height: 20px; }
        .shape:nth-child(6){ left: 75%; width: 110px; height: 110px; animation-delay: 3s; }
        .shape:nth-child(7){ left: 90%; width: 150px; height: 150px; animation-delay: 7s; }

        @keyframes float {
            0% { transform: translateY(0) rotate(0deg); opacity: 1; }
            100% { transform: translateY(-1000px) rotate(720deg); opacity: 0; }
        }

        /* Header */
        header {
            color: white;
            padding: 40px 20px;
            text-align: center;
            background-color: #1E5631;
            border-bottom: 5px solid #2ECC71;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
        }
        header .material-icons { font-size: 3rem; margin-bottom: 10px; color: #2ECC71; }
        header h1 { font-size: 2.8rem; font-weight: 700; margin-bottom: 10px; }
        header p { font-size: 1.1rem; font-weight: 300; opacity: 0.9; }

        /* Footer */
        footer {
            background-color: #1E5631;
            color: white;
            padding: 15px 0;
            text-align: center;
            position: fixed;
            width: 100%; bottom: 0;
            font-size: 0.9rem;
            box-shadow: 0 -4px 10px rgba(0, 0, 0, 0.15);
        }

        /* Form Container */
        .form-container {
            background-color: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            padding: 40px;
            margin: 40px auto;
            width: 90%; max-width: 500px;
            border-radius: 16px;
            box-shadow: 0 20px 40px rgba(21, 52, 26, 0.2);
            border-top: 4px solid #2ECC71;
            text-align: center;
            opacity: 0; transform: translateY(20px);
            animation: fadeInUp 0.8s ease-out forwards;
        }
        @keyframes fadeInUp { to { opacity: 1; transform: translateY(0); } }

        .form-container h2 { font-size: 2rem; color: #1E5631; margin-bottom: 30px; font-weight: 600; }

        /* Input fields */
        .input-group { position: relative; margin-bottom: 25px; }
        .input-group .material-icons { position: absolute; left: 15px; top: 50%; transform: translateY(-50%); color: #95a5a6; transition: color 0.3s; }
        .input-group input {
            width: 100%; padding: 14px 15px 14px 50px;
            border: none; border-bottom: 2px solid #bdc3c7;
            font-size: 16px; background: transparent;
            transition: border-color 0.3s;
        }
        .input-group label {
            position: absolute; top: 50%; left: 50px;
            transform: translateY(-50%);
            font-weight: 600; color: #95a5a6;
            transition: all 0.2s ease-in-out;
            pointer-events: none;
        }
        .input-group input:focus + label,
        .input-group input:not(:placeholder-shown) + label {
            top: 0; font-size: 12px; color: #1E5631; background: #fff;
        }
        .input-group input:focus { border-bottom-color: #2ECC71; outline: none; }
        .input-group input:focus ~ .material-icons { color: #2ECC71; }
        input[readonly] { background-color: #f0f0f0; cursor: not-allowed; }

        /* Checkbox */
        .show-pass {
            text-align: left;
            margin-top: -15px;
            margin-bottom: 20px;
            font-size: 0.9rem;
        }

        /* Button */
        button[type="submit"] {
            background: linear-gradient(45deg, #2ECC71, #28a745);
            color: white; border: none; padding: 15px;
            font-size: 1.1rem; font-weight: 600;
            border-radius: 8px; margin-top: 20px;
            width: 100%; cursor: pointer;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
            transition: all 0.3s ease;
            position: relative; overflow: hidden;
        }
        button[type="submit"]:hover {
            transform: translateY(-3px) scale(1.02);
            box-shadow: 0 8px 25px rgba(46, 204, 113, 0.4);
        }

        /* Links */
        .links-container { margin-top: 30px; font-size: 0.9rem; }
        .links-container a { color: #1E5631; text-decoration: none; font-weight: 600; position: relative; padding-bottom: 3px; }
        .links-container a::after { content: ''; position: absolute; width: 0; height: 2px; bottom: 0; left: 50%; background-color: #2ECC71; transition: all 0.3s ease; }
        .links-container a:hover::after { width: 100%; left: 0; }

        #error-message {
            color: #c0392b; background-color: #f2dede;
            border: 1px solid #ebccd1;
            padding: 10px; border-radius: 8px;
            margin-bottom: 20px; font-weight: 600; display: none;
        }
    </style>

    <script>
        document.addEventListener("DOMContentLoaded", function () {
            const managerIdField = document.getElementById("managerId");
            const randomNum = Math.floor(1000 + Math.random() * 9000); 
            managerIdField.value = "@" + randomNum;  
        });

        function validateForm() {
            const phone = document.getElementById("phoneNo").value;
            const password = document.getElementById("password").value;
            const confirmPassword = document.getElementById("confirmPassword").value;
            const errorMessageDiv = document.getElementById("error-message");

            errorMessageDiv.style.display = 'none';
            errorMessageDiv.textContent = '';

            if (phone.length !== 10 || isNaN(phone)) {
                errorMessageDiv.textContent = "Phone number must be exactly 10 digits.";
                errorMessageDiv.style.display = 'block';
                return false;
            }

            if (password.length < 4) {
                errorMessageDiv.textContent = "Password must be at least 4 characters long.";
                errorMessageDiv.style.display = 'block';
                return false;
            }

            if (password !== confirmPassword) {
                errorMessageDiv.textContent = "Passwords do not match. Please try again.";
                errorMessageDiv.style.display = 'block';
                return false;
            }

            return true;
        }

        function togglePassword() {
            const pass = document.getElementById("password");
            const confirmPass = document.getElementById("confirmPassword");
            if (pass.type === "password") {
                pass.type = "text";
                confirmPass.type = "text";
            } else {
                pass.type = "password";
                confirmPass.type = "password";
            }
        }
    </script>
</head>
<body>
    
    <ul class="background-shapes">
        <li class="shape"></li><li class="shape"></li><li class="shape"></li>
        <li class="shape"></li><li class="shape"></li><li class="shape"></li>
        <li class="shape"></li>
    </ul>

    <header>
        <span class="material-icons">person_add</span> 
        <h1>Smart Dairy Hub</h1>
        <p>Manager Registration Portal</p>
    </header>

    <div class="form-container">
        <form action="Operator" method="post" onsubmit="return validateForm()"> 
            <h2>Create Manager Account</h2>
            
            <div id="error-message"></div>

            <div class="input-group">
                <span class="material-icons">vpn_key</span>
                <input type="text" name="operatorId" id="managerId" readonly required placeholder=" ">
                <label for="managerId">Manager ID</label>
            </div>
            
            <div class="input-group">
                <span class="material-icons">person</span>
                <input type="text" name="operatorName" id="managerName" required placeholder=" ">
                <label for="managerName">Full Name</label>
            </div>

            <div class="input-group">
                <span class="material-icons">email</span>
                <input type="email" name="email" id="email" required placeholder=" ">
                <label for="email">Email Address</label>
            </div>

            <div class="input-group">
                <span class="material-icons">phone</span>
                <input type="tel" name="phoneNo" id="phoneNo" required placeholder=" ">
                <label for="phoneNo">Phone Number</label>
            </div>

            <div class="input-group">
                <span class="material-icons">lock</span>
                <input type="password" name="password" id="password" required placeholder=" ">
                <label for="password">Password</label>
            </div>
            
            <div class="input-group">
                <span class="material-icons">lock_outline</span>
                <input type="password" id="confirmPassword" required placeholder=" ">
                <label for="confirmPassword">Confirm Password</label>
            </div>

            <!-- Show Password Checkbox -->
            <div class="show-pass">
                <input type="checkbox" id="showPass" onclick="togglePassword()"> 
                <label for="showPass">Show Password</label>
            </div>

            <div class="input-group">
                <span class="material-icons">event</span>
                <input type="date" name="registrationDate" id="registrationDate" required placeholder=" ">
                <label for="registrationDate">Registration Date</label>
            </div>

            <button type="submit">Register Account</button>
        </form>

        <div class="links-container">
            <a href="UserDashBoard.jsp">Back to Login</a>
        </div>
    </div>
    
    <footer>
        &copy; 2025 Smart Dairy Hub. All rights reserved.
    </footer>

</body>
</html>
