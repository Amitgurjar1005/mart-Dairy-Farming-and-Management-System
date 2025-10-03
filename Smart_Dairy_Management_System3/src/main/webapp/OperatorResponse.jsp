<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Smart Dairy Hub - Registration Success</title>
    <!-- Using a more modern, clean font -->
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@300;400;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://fonts.googleapis.com/icon?family=Material+Icons">
    
    <style>
        /* --- General Reset & Page Styling (Consistent with other pages) --- */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Montserrat', sans-serif;
            background: linear-gradient(135deg, #e8f5e9 0%, #c8e6c9 100%);
            color: #333;
            line-height: 1.6;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            min-height: 100vh;
            padding: 20px;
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
            background: rgba(255, 255, 255, 0.4);
            animation: float 25s linear infinite;
            bottom: -180px;
            border-radius: 50%;
        }
        .shape:nth-child(1) { left: 10%; width: 80px; height: 80px; animation-delay: 0s; }
        .shape:nth-child(2) { left: 20%; width: 30px; height: 30px; animation-delay: 2s; animation-duration: 17s; }
        .shape:nth-child(3) { left: 25%; width: 50px; height: 50px; animation-delay: 4s; }
        .shape:nth-child(4) { left: 40%; width: 60px; height: 60px; animation-delay: 0s; animation-duration: 22s; }
        .shape:nth-child(5) { left: 65%; width: 20px; height: 20px; animation-delay: 1s; }
        .shape:nth-child(6) { left: 75%; width: 110px; height: 110px; animation-delay: 3s; }
        .shape:nth-child(7) { left: 90%; width: 150px; height: 150px; animation-delay: 7s; }

        @keyframes float {
            0% { transform: translateY(0) rotate(0deg); opacity: 1; }
            100% { transform: translateY(-1200px) rotate(720deg); opacity: 0; }
        }

        /* --- Success Card --- */
        .success-card {
            background-color: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            padding: 40px;
            width: 90%;
            max-width: 600px;
            border-radius: 20px;
            box-shadow: 0 20px 40px rgba(21, 52, 26, 0.2);
            border-top: 5px solid #2ECC71;
            text-align: center;
            opacity: 0;
            transform: scale(0.9);
            animation: popIn 0.8s ease-out 0.3s forwards;
        }

        @keyframes popIn {
            to {
                opacity: 1;
                transform: scale(1);
            }
        }

        /* --- Success Icon Animation --- */
        .success-icon {
            width: 100px;
            height: 100px;
            margin: 0 auto 25px auto;
            border-radius: 50%;
            background-color: #2ECC71;
            display: flex;
            align-items: center;
            justify-content: center;
            transform: scale(0);
            animation: iconPop 0.5s ease-out 0.8s forwards;
        }

        .success-icon .material-icons {
            color: white;
            font-size: 60px;
        }
        
        @keyframes iconPop {
            0% { transform: scale(0); }
            80% { transform: scale(1.1); }
            100% { transform: scale(1); }
        }

        .success-card h1 {
            font-size: 2.2rem;
            color: #1E5631;
            margin-bottom: 15px;
            font-weight: 700;
        }

        .success-card p {
            font-size: 1.1rem;
            color: #555;
            margin-bottom: 30px;
        }

        /* --- Details Section --- */
        .details-container {
            text-align: left;
            margin-top: 30px;
            border-top: 1px solid #e0e0e0;
            padding-top: 20px;
        }

        .details-container h3 {
            color: #1E5631;
            margin-bottom: 15px;
            font-size: 1.3rem;
            text-align: center;
        }

        .detail-item {
            display: flex;
            justify-content: space-between;
            padding: 12px 15px;
            background-color: #f9f9f9;
            border-radius: 8px;
            margin-bottom: 10px;
            font-size: 1rem;
        }

        .detail-item strong {
            color: #333;
            font-weight: 600;
        }

        .detail-item span {
            color: #28a745;
            font-weight: 600;
        }

        /* --- Action Button --- */
        .action-button {
            display: inline-block;
            background: linear-gradient(45deg, #2ECC71, #28a745);
            color: white;
            text-decoration: none;
            padding: 15px 30px;
            cursor: pointer;
            font-size: 1.1rem;
            font-weight: 600;
            border-radius: 8px;
            margin-top: 30px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
            transition: all 0.3s ease;
        }

        .action-button:hover {
            transform: translateY(-3px) scale(1.05);
            box-shadow: 0 8px 25px rgba(46, 204, 113, 0.4);
        }
    </style>
</head>
<body>
    
    <ul class="background-shapes">
        <li></li><li></li><li></li><li></li><li></li><li></li><li></li>
    </ul>

    <div class="success-card">
        <div class="success-icon">
            <span class="material-icons">check</span>
        </div>
        <h1>Registration Successful!</h1>
        <p>Welcome to the Smart Dairy Hub family. Your manager account has been created.</p>

        <div class="details-container">
            <h3>Your Account Details</h3>
            <div class="detail-item">
                <strong>Manager ID:</strong> <span>${d.operatorId}</span>
            </div>
            <div class="detail-item">
                <strong>Full Name:</strong> <span>${d.operatorName}</span>
            </div>
            <div class="detail-item">
                <strong>Email Address:</strong> <span>${d.email}</span>
            </div>
            <div class="detail-item">
                <strong>Phone Number:</strong> <span>${d.phoneNo}</span>
            </div>
            <div class="detail-item">
                <strong>Registration Date:</strong> <span>${d.registrationDate}</span>
            </div>
        </div>

        <a href="Home.jsp" class="action-button">Proceed to Login</a>
    </div>

</body>
</html>
