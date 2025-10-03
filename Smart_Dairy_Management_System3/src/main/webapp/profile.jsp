<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="image2.ModelController" %>
<%@ page import="image2.Operator" %>

<%
    // Get operatorId passed in URL (example: updateOperator.jsp?username=1234)
    String operatorId = request.getParameter("username");

    ModelController mc = new ModelController();
    Operator opdata = mc.SearchOperator(operatorId); // fetch operator by ID
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Update Operator</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #4CAF50, #2e7d32);
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }

        .card {
            width: 420px;
            background: #fff;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.2);
            animation: fadeIn 0.6s ease-in-out;
        }

        h2 {
            text-align: center;
            color: #2e7d32;
            margin-bottom: 20px;
        }

        .form-group {
            margin-bottom: 18px;
        }

        .form-group label {
            font-weight: bold;
            color: #333;
            margin-bottom: 6px;
            display: block;
        }

        .form-group input {
            width: 100%;
            padding: 10px;
            font-size: 15px;
            border: 1px solid #ccc;
            border-radius: 6px;
            box-sizing: border-box;
        }

        .btn {
            width: 100%;
            padding: 12px;
            font-size: 16px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            transition: background 0.3s;
        }

        .btn-primary {
            background-color: #4CAF50;
            color: #fff;
        }

        .btn-primary:hover {
            background-color: #388e3c;
        }

        .footer {
            text-align: center;
            margin-top: 15px;
            font-size: 13px;
            color: #666;
        }

        .show-pass {
            margin-top: 5px;
        }
    </style>
    <script>
        // Toggle password visibility
        function togglePassword(id) {
            var field = document.getElementById(id);
            field.type = field.type === "password" ? "text" : "password";
        }
    </script>
</head>
<body>
    <div class="card">
        <h2>Update Operator</h2>

        <%
            if (opdata != null) {
        %>
            <form action="OperatorUpdate" method="post">
                <div class="form-group">
                    <label for="operatorId">Operator ID</label>
                    <input type="text" name="operatorId" id="operatorId" 
                           value="<%= opdata.getOperatorId() %>" readonly>
                </div>

                <div class="form-group">
                    <label for="operatorName">Operator Name</label>
                    <input type="text" name="operatorName" id="operatorName" 
                           value="<%= opdata.getOperatorName() %>" required>
                </div>

                <div class="form-group">
                    <label for="email">Email</label>
                    <input type="email" name="email" id="email" 
                           value="<%= opdata.getEmail() %>" required>
                </div>

                <div class="form-group">
                    <label for="phoneNo">Phone Number</label>
                    <input type="tel" name="phoneNo" id="phoneNo" 
                           value="<%= opdata.getPhoneNo() %>" required>
                </div>

                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" name="password" id="password" 
                           value="<%= opdata.getPassword() %>" required>
                    <div class="show-pass">
                        <input type="checkbox" onclick="togglePassword('password')"> Show Password
                    </div>
                </div>

                <div class="form-group">
                    <button type="submit" class="btn btn-primary">Update</button>
                </div>
            </form>
        <%
            } else {
        %>
            <p style="color:red;">No operator found for ID: <%= operatorId %></p>
        <%
            }
        %>

        <div class="footer">
            &copy; 2025 AgriExchange. All Rights Reserved.
        </div>
    </div>
</body>
</html>
