
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="image2.SellerFarmer" %>
<%@ page import="image2.SellerAddress" %>
<%@ page import="image2.Control" %>
<%@page import="image2.ModelController" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Agriexchange Seller Address Form</title>
    <style>
       
        body {
            font-family: 'Arial', sans-serif;
            background-color: #f4f7fc;
            margin: 0;
            padding: 0;
        }

        header {
            background-color: #28a745;
            color: white;
            text-align: center;
            padding: 20px 0;
        }

        header h1 {
            margin: 0;
            font-size: 36px;
        }

        header p {
            font-size: 18px;
            margin: 5px 0;
        }

        .form-container {
            background-color: #ffffff;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            width: 60%;
            margin: 30px auto;
            padding: 30px;
            border-radius: 10px;
        }

        .form-container h2 {
            font-size: 28px;
            color: #333;
            margin-bottom: 15px;
            text-align: center;
        }

        .form-container label {
            display: block;
            margin: 10px 0 5px;
            font-weight: bold;
            color: #555;
        }

        .form-container input {
            width: 100%;
            padding: 12px;
            margin: 10px 0;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 16px;
            background-color: #f9f9f9;
        }

        .form-container input:focus {
            border-color: #28a745;
            background-color: #e9f9e3;
            outline: none;
        }

        .form-container input[type="submit"] {
            background-color: #28a745;
            color: white;
            border: none;
            font-size: 18px;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        .form-container input[type="submit"]:hover {
            background-color: #218838;
        }

        /* Footer */
        footer {
            background-color: #28a745;
            color: white;
            text-align: center;
            padding: 15px 0;
            position: fixed;
            bottom: 0;
            width: 100%;
            font-size: 14px;
        }

        footer p {
            margin: 0;
        }
    </style>
</head>

<body>
<% String farmerid=request.getParameter("farmerid"); 
if(farmerid==null){
out.println("No Update will be done ");
}
ModelController d = new ModelController();
SellerAddress m = d.SearchSellerAddress(farmerid);
%>
    <header>
        <h1>Agriexchange Seller Address Form</h1>
        <p>Enter your details below to update your address information.</p>
    </header>
    <div class="form-container">
        <h2>Seller Address</h2>
        <form action="saveAddress" method="POST">
            <label for="sellerid">Seller ID:</label>
            <input type="text" id="sellerid" name="sellerid" value="<%=farmerid %>" required readonly>

            <label for="streetAddress">Street Address:</label>
            <input type="text" id="streetAddress"  value ="<%=m.getStreetAddress() %>"  name="streetAddress" required>

            <label for="city">City:</label>
            <input type="text" id="city" name="city"  value="<%=m.getCity() %>" required>

            <label for="state">State/Province/Region:</label>
            <input type="text" id="state" name="state" value="<%=m.getState() %>" required>

            <label for="postalCode">Postal Code/ZIP Code:</label>
            <input type="text" id="postalCode" name="postalCode" value="<%=m.getPostalCode() %>>" required>

            <label for="country">Country:</label>
            <input type="text" id="country" name="country" value="<%=m.getCountry() %>" required>

            <input type="submit" value="Submit">
        </form>
    </div>

    <footer>
        <p>&copy; 2025 Agriexchange. All Rights Reserved.</p>
    </footer>

</body>

</html>
