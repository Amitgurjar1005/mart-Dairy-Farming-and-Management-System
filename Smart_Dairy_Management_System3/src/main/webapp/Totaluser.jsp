<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="image2.ModelController" %>
<%@ page import="image2.User" %>
<%@ page import="java.sql.Blob" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User List</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f4f6f8;
        margin: 0;
        padding: 20px;
    }
    h2 {
        text-align: center;
        color: #333;
        margin-bottom: 20px;
    }
    table {
        width: 90%;
        margin: 0 auto;
        border-collapse: collapse;
        background-color: #fff;
        box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        border-radius: 8px;
        overflow: hidden;
    }
    th, td {
        padding: 12px 15px;
        text-align: center;
        border-bottom: 1px solid #ddd;
    }
    th {
        background-color: #007BFF;
        color: #fff;
    }
    tr:hover {
        background-color: #f1f1f1;
    }
    /* Passport-style photo */
    img {
        width: 80px;   /* width of passport photo */
        height: 100px; /* height of passport photo */
        object-fit: cover; /* maintain aspect ratio without stretching */
        border: 1px solid #ccc; /* optional border for passport effect */
        box-shadow: 0 2px 5px rgba(0,0,0,0.2);
    }
    p {
        text-align: center;
        font-size: 18px;
        color: #555;
    }
</style>
</head>
<body>
<h2>User List</h2>

<%
    String operatorid = request.getParameter("operatorid");
    if(operatorid == null || operatorid.isEmpty()){
        operatorid = "Guest";
    }

    ModelController op = new ModelController();
    List<User> opdata = op.totalUsers(operatorid);

    if(opdata != null && !opdata.isEmpty()){
%>
<table>
    <tr>
        <th>User ID</th>
        <th>User Name</th>
        <th>Email</th>
        <th>Mobile</th>
        <th>Password</th>
        <th>Photo</th>
    </tr>
<%
        for(User u : opdata){
%>
    <tr>
        <td><%= u.getUserid() %></td>
        <td><%= u.getUserName() %></td>
        <td><%= u.getEmail() %></td>
        <td><%= u.getMobile() %></td>
        <td><%= u.getPassword() %></td>
        <td>
            <%
                Blob photo = u.getFarmerphoto();
                if(photo != null){
                    byte[] imageBytes = photo.getBytes(1, (int)photo.length());
                    String base64Image = java.util.Base64.getEncoder().encodeToString(imageBytes);
            %>
                <img src="data:image/jpeg;base64,<%= base64Image %>" />
            <%
                } else {
            %>
                <span>No Image</span>
            <%
                }
            %>
        </td>
    </tr>
<%
        }
%>
</table>
<%
    } else {
%>
<p>No users found.</p>
<%
    }
%>

</body>
</html>
