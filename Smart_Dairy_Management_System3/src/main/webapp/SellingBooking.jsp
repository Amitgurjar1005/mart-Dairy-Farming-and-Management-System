
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="image2.Control" %>
<%@ page import="image2.ModelController" %>
<%@ page import="image2.SellerFarmer" %>
<%@ page import="image2.Crops" %>
<%@ page import="java.util.List" %>
<%@ page import="image2.bookingdata2" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Booking Data</title>
    <style>
       body{
        background-color:#F0F8FF;
       }
        .container {
            background-color: #ffffff;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            width: 80%;
            max-width: 900px;
        }
        h1 {
            text-align: center;
            color: #333;
        }
        .booking-info {
            margin-bottom: 20px;
            padding: 10px;
            border-bottom: 1px solid #ddd;
        }
        .booking-info p {
            margin: 10px 0;
            color: #555;
            line-height: 1.6;
        }
        .booking-info p strong {
            color: #333;
        }
        .delivery-address p {
            margin: 5px 0;
        }
        hr {
            border: 1px solid #ddd;
            margin: 20px 0;
        }
        .footer {
            text-align: center;
            color: #888;
            font-size: 14px;
            margin-top: 20px;
        }
        #a{
         text-align: center;
          color:#4169E1;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Booking Details</h1>
        <% 
            String farmerid = request.getParameter("farmerid");
            ModelController m = new ModelController();
            List<bookingdata2> g = m.bookingdata2(farmerid);
            int count=1;
            for (bookingdata2 l : g) {
            	int n=l.getPrice();
            	 int k= Integer.parseInt(l.getQuantity());
        %>    
            <div class="booking-info">
            <h3 id="a"> Order NO <%=count %> Details</h3>
            <%count++; %>
                <p><strong>Farmer id:</strong> <%= l.getFarmerid() %></p>
                <p><strong>Customer Name:</strong> <%= l.getCustomername() %></p>
                <p><strong>Customer ID:</strong> <%= l.getCustomerid() %></p>
                <p><strong>Crop Name:</strong> <%= l.getCropname() %></p>
                <p><strong>Crop Variety:</strong> <%= l.getCropvariety() %></p>
                <p><strong>Mobile No:</strong> <%= l.getMobileno() %></p>
                <p><strong>Mode:</strong> <%= l.getMode() %></p>
                <p><strong>Email:</strong> <%= l.getEmail() %></p>
                <p><strong>Quantity:</strong> <%= l.getQuantity()%> kg</p>
             <p><strong>Price:</strong> <%= l.getPrice() %></p> 
             <p><strong>Total Price:</strong> <%=n*k %></p> 
                <h2>Delivery Address</h2>
                <p><strong>State:</strong> <%= l.getState() %></p>
                <p><strong>Zip Code:</strong> <%= l.getZipCode() %></p>
                <p><strong>Street:</strong> <%= l.getStreet() %></p>
                <p><strong>Country:</strong> <%= l.getCountry() %></p>
            </div>
            <hr>
        <% 
            }
        %>
        <div class="footer">
            <p>&copy; 2025 Booking System</p>
        </div>
    </div>
</body>
</html>
