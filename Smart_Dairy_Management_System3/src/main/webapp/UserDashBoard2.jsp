<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="image2.ModelController"%>
<%@ page import="image2.AnimalProduct"%>
<%@ page import="java.util.List"%>
<%@ page import="java.sql.Blob"%>
<%@ page import="java.io.InputStream"%>
<%@ page import="java.util.Base64"%>

<%
    // Fetch the products
    ModelController controller = new ModelController();
    List<AnimalProduct> products = controller.TotalAnimalproduct();
    String userid = request.getParameter("userid");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>User Dashboard - Dairy Flow</title>
<link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@300;400;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://fonts.googleapis.com/icon?family=Material+Icons">

<style>
    /* --- General Reset & Page Styling (New Green Theme) --- */
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    body {
        font-family: 'Montserrat', sans-serif;
        /* A fresh, light green gradient background */
        background: linear-gradient(135deg, #f1f8e9 0%, #e8f5e9 100%);
        color: #384240; /* Dark, earthy green text color */
        margin: 0;
        padding-top: 80px; /* Space for fixed header */
        padding-bottom: 80px; /* Space for fixed footer */
    }

    /* --- Animated Background Shapes (New Green Theme) --- */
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
        /* Light green, translucent shapes */
        background: rgba(76, 175, 80, 0.15);
        animation: float 25s linear infinite;
        bottom: -150px;
        border-radius: 50%;
    }
    .shape:nth-child(1) { left: 15%; width: 40px; height: 40px; animation-delay: 2s; }
    .shape:nth-child(2) { left: 25%; width: 60px; height: 60px; animation-delay: 4s; animation-duration: 20s; }
    .shape:nth-child(3) { left: 75%; width: 80px; height: 80px; animation-delay: 0s; animation-duration: 30s; }
    .shape:nth-child(4) { left: 90%; width: 30px; height: 30px; animation-delay: 6s; }
    
    @keyframes float {
        0% { transform: translateY(0) rotate(0deg); opacity: 1; }
        100% { transform: translateY(-120vh) rotate(600deg); opacity: 0; }
    }

    /* --- Header (New Green Theme) --- */
    header {
        background-color: #388e3c; /* A rich, organic green */
        color: white;
        padding: 15px 40px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        box-shadow: 0 4px 15px rgba(0,0,0,0.15);
        position: fixed;
        top: 0;
        width: 100%;
        z-index: 1000;
        animation: slideInDown 0.6s ease-out;
    }
    
    @keyframes slideInDown {
        from { transform: translateY(-100%); opacity: 0; }
        to { transform: translateY(0); opacity: 1; }
    }

    header h1 {
        margin: 0;
        font-size: 24px;
        font-weight: 600;
        display: flex;
        align-items: center;
    }
    header h1 .material-icons {
        margin-right: 10px;
        animation: spin 4s linear infinite; /* New icon animation */
    }
    
    @keyframes spin {
        from { transform: rotate(0deg); }
        to { transform: rotate(360deg); }
    }

    header nav a {
        color: white;
        text-decoration: none;
        margin-left: 25px;
        font-weight: 500;
        transition: color 0.3s;
        position: relative;
        padding-bottom: 5px;
    }
    header nav a::after {
        content: '';
        position: absolute;
        width: 0;
        height: 2px;
        bottom: 0;
        left: 50%;
        background-color: #a5d6a7; /* Lighter green for underline */
        transition: all 0.3s ease;
    }
    header nav a:hover { color: #e8f5e9; }
    header nav a:hover::after { width: 100%; left: 0; }

    /* --- Dashboard container --- */
    .dashboard-container {
        max-width: 1300px;
        margin: 40px auto;
        padding: 0 20px;
        display: flex;
        flex-wrap: wrap;
        justify-content: center;
        gap: 30px; /* Space between cards */
    }

    /* --- Product card (New Theme and Animation) --- */
    .product-card {
        width: 280px;
        background-color: #fff;
        border-radius: 16px;
        box-shadow: 0 8px 30px rgba(0,0,0,0.08);
        border: 1px solid #e0e0e0;
        overflow: hidden;
        text-align: center;
        transition: transform 0.3s ease, box-shadow 0.3s ease;
        opacity: 0;
        transform: scale(0.9);
        animation: popIn 0.5s ease-out forwards;
    }
    
    <% for(int i=0; i<products.size(); i++) { %>
        .product-card:nth-child(<%= i+1 %>) {
            animation-delay: <%= i * 0.12 %>s;
        }
    <% } %>

    @keyframes popIn {
        to {
            opacity: 1;
            transform: scale(1);
        }
    }

    .product-card:hover { 
        transform: translateY(-8px); 
        box-shadow: 0 12px 40px rgba(56, 142, 60, 0.25);
    }

    .product-image-container {
        width: 100%;
        height: 200px;
        overflow: hidden;
    }
    .product-image {
        width: 100%;
        height: 100%;
        object-fit: cover;
        transition: transform 0.4s ease, filter 0.4s ease;
    }
    .product-card:hover .product-image {
        transform: scale(1.05);
        filter: brightness(1.05); /* Slight brighten on hover */
    }
    .product-info {
        padding: 20px;
    }
    .product-info h3 {
        margin: 0 0 10px 0;
        font-size: 18px;
        font-weight: 600;
        color: #2e7d32; /* Darker green for title */
    }
    .product-info p {
        margin: 5px 0;
        color: #555;
        font-size: 14px;
    }
    .product-info .price {
        font-weight: 700;
        color: #4caf50; /* Vibrant green for price */
        font-size: 20px;
        margin-top: 10px;
    }
    .btn {
        display: inline-block;
        margin-top: 15px;
        padding: 10px 25px;
        /* New green gradient for button */
        background: linear-gradient(45deg, #4caf50, #388e3c);
        color: #fff;
        border: none;
        border-radius: 50px; /* Pill shape */
        cursor: pointer;
        transition: all 0.3s ease;
        font-size: 14px;
        font-weight: 600;
        text-decoration: none;
        box-shadow: 0 4px 15px rgba(76, 175, 80, 0.3);
    }
    .btn:hover { 
        transform: translateY(-3px);
        box-shadow: 0 6px 20px rgba(76, 175, 80, 0.4);
    }

    /* --- Footer (New Green Theme) --- */
    footer {
        background-color: #2e7d32; /* Dark green footer */
        color: white;
        text-align: center;
        padding: 20px 0;
        position: fixed;
        bottom: 0;
        width: 100%;
        font-size: 0.9rem;
    }
</style>
</head>
<body>

<!-- Animated Background -->
<ul class="background-shapes">
    <li></li><li></li><li></li><li></li>
</ul>

<!-- Header -->
<header>
    <h1><i class="material-icons">eco</i>Dashboard</h1>
    <nav>
        <a href="UserDashBoard.jsp">Products</a>
        <a href="UserProfileUpdate.jsp?User=<%=userid%>">Profile</a>
        <a href="UserMilkRecord.jsp?User=<%=userid%>">Milk Records</a>
        <a href="Home.jsp">Logout</a>
    </nav>
</header>

<!-- Main Dashboard -->
<div class="dashboard-container">
<%
    if (products.isEmpty()) {
%>
    <p style="font-size: 1.2rem; color: #777;">No products available at the moment.</p>
<%
    } else {
        for(AnimalProduct p : products) {
            String base64Image = "";
            try {
                if(p.getImage() != null) {
                    Blob blob = p.getImage();
                    InputStream inputStream = blob.getBinaryStream();
                    byte[] bytes = new byte[(int) blob.length()];
                    inputStream.read(bytes);
                    inputStream.close();
                    base64Image = Base64.getEncoder().encodeToString(bytes);
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
%>
    <div class="product-card">
        <div class="product-image-container">
            <img class="product-image" src="<%= (base64Image.isEmpty() ? "https://placehold.co/400x300/e8f5e9/388e3c?text=No+Image" : "data:image/jpeg;base64," + base64Image) %>" alt="<%= p.getProductName() %>">
        </div>
        <div class="product-info">
            <h3><%= p.getProductName() %></h3>
            <p>Brand: <%= p.getBrand() %></p>
            <p>Weight: <%= p.getWeight() %> Kg</p>
            <p class="price">$<%= String.format("%.2f", p.getPrice()) %></p>
            <a href="AnimalProductDetail.jsp?id=<%= p.getProductid() %>&operatorid=<%= p.getOperator() %>" class="btn">View Details</a>
        </div>
    </div>
<%
        }
    }
%>
</div>

<!-- Footer -->
<footer>
    &copy; 2025 Dairy Flow. All Rights Reserved.
</footer>

</body>
</html>

