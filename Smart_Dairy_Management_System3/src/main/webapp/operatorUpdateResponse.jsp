
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Smart Dairy Management - Operator Details</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 0;
        }
        header {
            background-color: #2196F3;
            color: white;
            text-align: center;
            padding: 20px 0;
            font-size: 24px;
            font-weight: bold;
        }
        footer {
            background-color: #2196F3;
            color: white;
            text-align: center;
            padding: 10px 0;
            position: fixed;
            bottom: 0;
            width: 100%;
        }
        .container {
            width: 80%;
            margin: 40px auto;
            padding: 20px;
            background-color: white;
            border-radius: 8px;
            box-shadow: 0px 0px 15px rgba(0, 0, 0, 0.1);
        }
        .operator-details {
            margin: 20px 0;
        }
        .operator-details h3 {
            color: #333;
            font-size: 22px;
        }
        .operator-details p {
            font-size: 18px;
            color: #555;
            margin: 8px 0;
        }
        .btn {
            display: inline-block;
            padding: 10px 15px;
            background-color: #2196F3;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            margin-top: 15px;
        }
        .btn:hover {
            background-color: #1769aa;
        }
    </style>
</head>
<body>
    <header>
        <h1>My Smart Dairy Management</h1>
        <p>Operator Details Update</p>
    </header>

    <div class="container">
        <div class="operator-details">
            <h3>Operator Details Updated Successfully!</h3>
            <p><strong>Operator ID:</strong> ${d.operatorId}</p>
            <p><strong>Operator Name:</strong> ${d.operatorName}</p>
            <p><strong>Email:</strong> ${d.email}</p>
            <p><strong>Phone Number:</strong> ${d.phoneNo}</p>
            <p><strong>Registration Date:</strong> ${d.registrationDate}</p>
            <a class="btn" href="OperatorDashBoard.jsp?username=${d.operatorId}">Go to Dashboard</a>
        </div>
    </div>

    <footer>
        &copy; 2025 My Smart Dairy Management. All Rights Reserved.
    </footer>
</body>
</html>
