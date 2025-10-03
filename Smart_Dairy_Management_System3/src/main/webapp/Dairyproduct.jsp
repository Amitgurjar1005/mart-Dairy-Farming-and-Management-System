<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Product Entry | AgriXchange</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f9;
            margin: 0;
            padding: 0;
        }

        header {
            background-color: #4CAF50;
            color: white;
            padding: 20px;
            text-align: center;
            font-size: 24px;
        }

        footer {
            background-color: #4CAF50;
            color: white;
            padding: 10px;
            text-align: center;
            position: fixed;
            width: 100%;
            bottom: 0;
        }

        .container {
            max-width: 800px;
            margin: 50px auto;
            padding: 20px;
            background-color: white;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            border-radius: 8px;
        }

        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 20px;
        }

        .form-group {
            margin-bottom: 15px;
        }

        .form-group label {
            display: block;
            font-weight: bold;
            margin-bottom: 5px;
        }

        .form-group input[type="text"],
        .form-group input[type="number"],
        .form-group input[type="file"],
        .form-group select,
        .form-group textarea {
            width: 100%;
            padding: 10px;
            border-radius: 4px;
            border: 1px solid #ddd;
            font-size: 14px;
        }

        .form-group textarea {
            resize: vertical;
        }

        .form-group input[type="submit"] {
            background-color: #4CAF50;
            color: white;
            border: none;
            padding: 12px;
            width: 100%;
            border-radius: 4px;
            font-size: 16px;
            cursor: pointer;
        }

        .form-group input[type="submit"]:hover {
            background-color: #45a049;
        }

        @media (max-width: 768px) {
            .container {
                padding: 15px;
            }
        }
    </style>
</head>
<body>

<header>
    <h1>AgriXchange</h1>
    <p>Product Entry Portal</p>
</header>
<%
    String operatorId = request.getParameter("username");
    if(operatorId == null) operatorId = "";
%>


<div class="container">
    <h2>Register a New Product</h2>
    <form action="SaveProduct" method="POST" enctype="multipart/form-data">
        <div class="form-group">
            <label for="operatorId">Operator ID</label>
            <input type="text" id="operatorId" name="uniqueid" value="<%= operatorId %>">
        </div>

        <div class="form-group">
            <label for="productName">Product Name</label>
            <input type="text" id="productName" name="productName" required>
        </div>
        <div class="form-group">
            <label for="product">Comapny Name/Dairy Name</label>
            <input type="text" id="productCompany" name="productCompany" required>
        </div>
        

        <div class="form-group">
            <label for="quantity">Quantity</label>
            <input type="number" id="quantity" name="quantity" step="0.01" required>
        </div>

        <div class="form-group">
            <label for="unitPrice">Unit Price (₹)</label>
            <input type="number" id="unitPrice" name="unitPrice" step="0.01" required>
        </div>

        <div class="form-group">
            <label for="description">Product Description</label>
            <textarea id="description" name="description" rows="4" placeholder="Enter product details"></textarea>
        </div>

        <div class="form-group">
            <label for="image1">Stage 1 Image</label>
            <input type="file" id="image1" name="image1">
        </div>

        <div class="form-group">
            <label for="image2">Stage 2 Image</label>
            <input type="file" id="image2" name="image2">
        </div>

        <div class="form-group">
            <label for="image3">Stage 3 Image</label>
            <input type="file" id="image3" name="image3">
        </div>

        <div class="form-group">
            <label for="video">Upload Video</label>
            <input type="file" id="video" name="a4" accept="video/*">
        </div>

        <div class="form-group">
            <input type="submit" value="Submit Product">
        </div>
    </form>
</div>

<footer>
    &copy; 2025 AgriXchange. All Rights Reserved.
</footer>

</body>
</html>
