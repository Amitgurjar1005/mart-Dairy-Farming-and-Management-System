<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="image2.ModelController"%>
<%@ page import="image2.User"%>
<%@ page import="java.sql.Blob"%>
<%@ page import="java.io.InputStream"%>
<%@ page import="java.util.Base64"%>

<%
    String userid = request.getParameter("User");
    ModelController controller = new ModelController();
    User user = controller.SearchUserProfile(userid);

    String base64Image = "";
    if(user != null && user.getFarmerphoto() != null){
        try {
            Blob blob = user.getFarmerphoto();
            InputStream inputStream = blob.getBinaryStream();
            byte[] bytes = new byte[(int) blob.length()];
            inputStream.read(bytes);
            inputStream.close();
            base64Image = Base64.getEncoder().encodeToString(bytes);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>User Profile - Dairy Flow</title>
<link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@300;400;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://fonts.googleapis.com/icon?family=Material+Icons">

<style>
    /* --- General Reset & Page Styling (Green Theme) --- */
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    body {
        font-family: 'Montserrat', sans-serif;
        background: linear-gradient(135deg, #f1f8e9 0%, #e8f5e9 100%);
        color: #384240;
        margin: 0;
        padding-top: 120px; /* More space for header */
        padding-bottom: 120px; /* More space for footer */
    }

    /* --- Animated Background Shapes --- */
    .background-shapes {
        position: fixed; top: 0; left: 0; width: 100%; height: 100%; z-index: -1; overflow: hidden;
    }
    .shape {
        position: absolute; list-style: none; display: block;
        background: rgba(76, 175, 80, 0.15);
        animation: float 25s linear infinite;
        bottom: -150px; border-radius: 50%;
    }
    .shape:nth-child(1) { left: 10%; width: 50px; height: 50px; animation-delay: 1s; }
    .shape:nth-child(2) { left: 30%; width: 70px; height: 70px; animation-delay: 3s; animation-duration: 20s; }
    .shape:nth-child(3) { left: 80%; width: 40px; height: 40px; animation-delay: 0s; animation-duration: 30s; }
    
    @keyframes float {
        0% { transform: translateY(0) rotate(0deg); opacity: 1; }
        100% { transform: translateY(-120vh) rotate(600deg); opacity: 0; }
    }

    /* --- Header (Consistent Green Theme) --- */
    header {
        background-color: #388e3c; color: white; padding: 15px 40px; display: flex;
        justify-content: space-between; align-items: center; box-shadow: 0 4px 15px rgba(0,0,0,0.15);
        position: fixed; top: 0; width: 100%; z-index: 1000;
        animation: slideInDown 0.6s ease-out;
    }
    @keyframes slideInDown { from { transform: translateY(-100%); } to { transform: translateY(0); } }
    header h1 { margin: 0; font-size: 24px; font-weight: 600; display: flex; align-items: center; }
    header h1 .material-icons { margin-right: 10px; }
    header nav a {
        color: white; text-decoration: none; margin-left: 25px; font-weight: 500;
        transition: color 0.3s; position: relative; padding-bottom: 5px;
    }
    header nav a::after {
        content: ''; position: absolute; width: 0; height: 2px; bottom: 0; left: 50%;
        background-color: #a5d6a7; transition: all 0.3s ease;
    }
    header nav a:hover { color: #e8f5e9; }
    header nav a:hover::after { width: 100%; left: 0; }

    /* --- Profile Container --- */
    .profile-container {
        max-width: 800px;
        margin: auto;
        background: #fff;
        border-radius: 20px;
        padding: 40px;
        box-shadow: 0 10px 40px rgba(0,0,0,0.1);
        border: 1px solid #e0e0e0;
        opacity: 0;
        transform: translateY(20px);
        animation: fadeInUp 0.7s ease-out forwards;
        animation-delay: 0.2s; /* Delay to let header animate in first */
    }
    @keyframes fadeInUp { to { opacity: 1; transform: translateY(0); } }

    .profile-grid {
        display: grid;
        grid-template-columns: 200px 1fr;
        gap: 40px;
        align-items: center;
    }

    /* --- Profile Header (Photo) --- */
    .profile-header { text-align: center; }
    .profile-header .photo-wrapper {
        position: relative;
        width: 180px;
        height: 180px;
        margin: auto;
    }
    .profile-header img {
        width: 100%; height: 100%; object-fit: cover; border-radius: 50%;
        border: 6px solid #fff;
        box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        transition: transform 0.4s ease;
    }
    .profile-header .photo-wrapper:hover img {
        transform: scale(1.05);
    }
    .profile-header h3 {
        margin-top: 15px;
        font-size: 22px;
        color: #2e7d32;
    }

    /* --- Update Form --- */
    .update-form h2 {
        font-size: 26px;
        color: #388e3c;
        margin-bottom: 25px;
        border-bottom: 2px solid #e8f5e9;
        padding-bottom: 10px;
    }
    .input-group { position: relative; margin-bottom: 20px; }
    .input-group label {
        display: block; font-weight: 600; color: #333;
        margin-bottom: 8px; font-size: 14px;
    }
    .input-group input {
        width: 100%; padding: 12px 15px; border-radius: 8px;
        border: 1px solid #ccc; font-size: 15px; font-family: 'Montserrat', sans-serif;
        transition: all 0.3s ease;
    }
    .input-group input:focus {
        border-color: #4caf50; outline: none;
        box-shadow: 0 0 0 4px rgba(76, 175, 80, 0.2);
    }
    .input-group input[type="file"] { padding: 8px; background: #fafafa; }
    
    .btn {
        display: block; width: 100%;
        background: linear-gradient(45deg, #4caf50, #388e3c);
        color: #fff; padding: 14px; border-radius: 8px; border: none;
        cursor: pointer; transition: all 0.3s ease; font-size: 16px; font-weight: 600;
        box-shadow: 0 4px 15px rgba(76, 175, 80, 0.3);
    }
    .btn:hover {
        transform: translateY(-3px);
        box-shadow: 0 6px 20px rgba(76, 175, 80, 0.4);
    }

    /* --- Footer --- */
    footer {
        background-color: #2e7d32; color: white; text-align: center;
        padding: 20px 0; position: fixed; bottom: 0; width: 100%;
        font-size: 0.9rem;
    }
    
    /* Responsive */
    @media (max-width: 768px) {
        .profile-grid { grid-template-columns: 1fr; gap: 20px; }
        .profile-header { margin-bottom: 20px; }
        body { padding-top: 80px; padding-bottom: 80px; }
    }
</style>
</head>
<body>

<!-- Animated Background -->
<ul class="background-shapes"><li></li><li></li><li></li></ul>

<!-- Header -->
<header>
    <h1><i class="material-icons">person</i>User Profile</h1>
    <nav>
        <a href="UserDashBoard2.jsp?userid=<%=userid%>">Products</a>
        <a href="UserMilkRecord.jsp?User=<%=userid%>">Milk Records</a>
        <a href="Home.jsp">Logout</a>
    </nav>
</header>

<!-- Profile Content -->
<div class="profile-container">
    <div class="profile-grid">
        <!-- Left Side: Photo and Details -->
        <div class="profile-header">
            <div class="photo-wrapper">
                <img src="<%= (base64Image.isEmpty() ? "https://placehold.co/180x180/e8f5e9/388e3c?text=No+Photo" : "data:image/jpeg;base64," + base64Image) %>" alt="Profile Photo">
            </div>
            <h3><%= user != null ? user.getUserName() : "User Name" %></h3>
            <p style="color: #555; font-size: 14px;"><%= user != null ? user.getEmail() : "user@example.com" %></p>
        </div>

        <!-- Right Side: Update Form -->
        <div class="update-form">
            <h2>Update Your Information</h2>
            <form action="User" method="post" enctype="multipart/form-data">
                <input type="hidden" name="userid" value="<%= user != null ? user.getUserid() : "" %>">
                
                <div class="input-group">
                    <label for="userName">Full Name</label>
                    <input type="text" id="userName" name="userName" value="<%= user != null ? user.getUserName() : "" %>">
                </div>

                <div class="input-group">
                    <label for="email">Email Address</label>
                    <input type="email" id="email" name="email" value="<%= user != null ? user.getEmail() : "" %>">
                </div>

                <div class="input-group">
                    <label for="mobile">Mobile Number</label>
                    <input type="text" id="mobile" name="mobile" value="<%= user != null ? user.getMobile() : "" %>">
                </div>

                <div class="input-group">
                    <label for="password">New Password</label>
                    <input type="password" id="password" name="password" value="<%=user.getPassword() %>" placeholder="Enter new password to change">
                </div>

                <div class="input-group">
                    <label for="photo">Update Profile Photo</label>
                    <input type="file" id="photo" name="f1">
                </div>

                <button type="submit" class="btn">Save Changes</button>
            </form>
        </div>
    </div>
</div>

<!-- Footer -->
<footer>
    &copy; 2025 Dairy Flow. All Rights Reserved.
</footer>

</body>
</html>

