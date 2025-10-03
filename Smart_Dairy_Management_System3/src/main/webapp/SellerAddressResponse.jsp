<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page isELIgnored="false" %> <!-- Removed extra '>' here -->
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Agriexchange Seller Address Information</title>
    <style>
        /* General Styles */
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f7fc;
            margin: 0;
            padding: 0;
        }

        /* Header Styles */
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

        /* Footer Styles */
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

        /* Content Styles */
        .content {
            margin: 20px;
            padding: 20px;
            background-color: white;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        h2 {
            font-size: 28px;
            color: #333;
            margin-bottom: 20px;
        }

        p {
            font-size: 16px;
            color: #555;
            margin: 8px 0;
        }

        strong {
            color: #333;
        }

    </style>
</head>
<body>

<!-- Header Section -->
<header>
    <h1>Agriexchange Seller Address Information</h1>
    <p>Here are the details of the seller's address</p>
</header>

<!-- Content Section -->
<div class="content">
    <h2>Seller Address Details</h2>
    <p><strong>Seller ID:</strong> ${d.sellerid}</p>
    <p><strong>Street Address:</strong> ${d.streetAddress}</p>
    <p><strong>City:</strong> ${d.city}</p>
    <p><strong>State/Province/Region:</strong> ${d.state}</p>
    <p><strong>Postal Code/ZIP Code:</strong> ${d.postalCode}</p>
    <p><strong>Country:</strong> ${d.country}</p>
</div>

<!-- Footer Section -->
<footer>
    <p>&copy; 2025 Agriexchange. All Rights Reserved.</p>
</footer>

</body>
</html>
