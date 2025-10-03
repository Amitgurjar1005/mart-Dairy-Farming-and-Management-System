<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="image2.ModelController" %>
<%@ page import="image2.Operator" %>

<%
    String customer = request.getParameter("username");
    if(customer == null || customer.isEmpty()){
        customer = "Guest";
    }

    ModelController op = new ModelController();
    Operator opdata = op.SearchOperator(customer);
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Smart Dairy Hub - Dashboard</title>
<link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@300;400;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://fonts.googleapis.com/icon?family=Material+Icons">

<style>
/* --- General Styles --- */
body {
    font-family: 'Montserrat', sans-serif;
    background: linear-gradient(135deg, #e8f5e9 0%, #c8e6c9 100%);
    color: #333;
    margin: 0;
    padding-bottom: 70px;
    overflow-x: hidden;
}
.header {
    background: linear-gradient(90deg,#4CAF50,#2e7d32);
    color: #fff;
    padding: 20px 30px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    box-shadow: 0 4px 10px rgba(0,0,0,0.2);
}
.header .logo { font-size: 2em; font-weight: bold; }
.header .nav-links a { 
    color:#fff; 
    text-decoration:none; 
    margin-left:20px;
    font-size:1.1em; 
    position:relative;
}
.header .nav-links a::after {
    content:"";
    position:absolute;
    bottom:-4px; left:0;
    width:0; height:2px;
    background:#ffc107;
    transition:0.3s;
}
.header .nav-links a:hover::after { width:100%; }
.header .nav-links a:hover { color:#ffc107; }

.container { max-width:1200px; margin:30px auto; padding:0 15px; }
h1 { text-align:center; margin-bottom:30px; color:#1b5e20; }

.card { 
    background:#fff; 
    border-radius:12px; 
    box-shadow:0 4px 12px rgba(0,0,0,0.1); 
    padding:25px; 
    margin-bottom:25px;
    transition: transform 0.3s ease, box-shadow 0.3s ease;
}
.card:hover { transform:translateY(-7px) scale(1.02); box-shadow:0 10px 25px rgba(0,0,0,0.2); }
.card h3 { margin-bottom:10px; color:#2e7d32; }
.card a { 
    display:inline-block; 
    margin:8px; 
    padding:10px 22px; 
    background:linear-gradient(90deg,#43a047,#66bb6a); 
    color:#fff; 
    text-decoration:none; 
    border-radius:25px; 
    font-weight:600; 
}
.card a:hover { background:#388e3c; transform:scale(1.05); }

.search-container { display:flex; gap:20px; flex-wrap:wrap; }
.search-input { flex:1; min-width:250px; }
.results { 
    flex:2; min-width:400px; max-height:400px; overflow-y:auto; 
    border:1px solid #ddd; border-radius:10px; background:#fff; padding:10px;
}
.search-input input { 
    width:100%; padding:10px; border:2px solid #4CAF50; border-radius:8px;
}
.search-input button { 
    margin-top:10px; padding:10px 20px; background:#43a047; color:#fff; border:none; border-radius:8px; cursor:pointer; font-weight:600;
}
.search-input button:hover { background:#2e7d32; transform:scale(1.05); }

table { width:100%; border-collapse:collapse; margin-top:10px; }
th, td { padding:12px; text-align:center; border:1px solid #ccc; font-size:0.95em; }
th { background:#4CAF50; color:#fff; position:sticky; top:0; }
tr:nth-child(even){ background:#f9f9f9; }
tr:hover { background:#c8e6c9; transition:0.3s; }

.footer { background:#1b5e20; color:#fff; text-align:center; padding:20px; margin-top:40px; }
.footer a { color:#ffc107; text-decoration:none; }
.footer a:hover { text-decoration:underline; }
</style>
</head>
<body>

<!-- Header -->
<div class="header">
    <div class="logo">Operator Dashboard</div>
    <div class="nav-links">
        <a href="#">Home</a>
        <a href="ratelist.jsp">Rate list</a>
        <a href="Totaluser.jsp?operatorid=<%= customer %>">UserList</a>
        <a href="Home.jsp">Logout</a>
    </div>
</div>

<!-- Main Content -->
<div class="container">
<h1>👋 Welcome, <%= opdata.getOperatorName()%>!</h1>

<div class="card">
    <h3>Milk Collection</h3>
    <p>Enter daily milk collection details.</p>
    <a href="milkrecord2.jsp?userid=<%= customer %>">Collection</a>
    <a href="profile.jsp?username=<%= customer %>">Profile</a>
    <a href="Dairyproduct.jsp?username=<%=customer %>">Product</a>
    <a href="AnimalProduct2.jsp?username=<%=customer %>">Food Product</a>
    <a href="User.jsp?operatorid=<%=customer %>">➕ Add User</a>
</div>

<div class="card">
    <h3>🔍 Search Farmer Milk Records</h3>
    <div class="search-container">
        <div class="search-input">
            <input type="text" id="searchbar" placeholder="Enter Farmer ID"/>
            <button onclick="searchFarmer()">Search</button>
        </div>
        <div class="results" id="results">
            <p>Results will appear here...</p>
        </div>
    </div>
</div>
</div>

<!-- Footer -->
<div class="footer">
    <p>&copy; 2025 Operator Dashboard. All rights reserved. | <a href="#">Privacy Policy</a></p>
</div>

<script>
// Search and display milk records
function searchFarmer() {
    var farmerId = document.getElementById("searchbar").value.trim();
    if(farmerId === "") { alert("Please enter Farmer ID!"); return; }

    fetch("<%=request.getContextPath()%>/Search?farmerId=" + encodeURIComponent(farmerId))
        .then(response => response.json())
        .then(data => {
            if(!data || data.length === 0){ document.getElementById("results").innerHTML = "<p>No records found.</p>"; return; }

            var totalPriceSum = 0;
            var html = "<table><tr>" +
                "<th>ID</th><th>UserID</th><th>Quantity</th><th>Date</th>" +
                "<th>Fat</th><th>SNF</th><th>Rate/Liter</th><th>Total Price</th><th>Action</th>" +
                "</tr>";

            data.forEach(function(record){
                html += "<tr id='row-" + record.id + "'>";
                html += "<td>" + record.id + "</td>";
                html += "<td>" + record.userid + "</td>";
                html += "<td>" + record.quantity + "</td>";
                html += "<td>" + record.date + "</td>";
                html += "<td>" + record.fat + "</td>";
                html += "<td>" + record.snf + "</td>";
                html += "<td>" + record.ratePerLiter + "</td>";
                html += "<td>" + record.totalPrice + "</td>";
                html += "<td><button onclick='deleteRecord(" + record.id + ")' style='background:red;color:white;padding:5px 10px;border:none;border-radius:5px;cursor:pointer;'>Delete</button></td>";
                html += "</tr>";
                totalPriceSum += Number(record.totalPrice);
            });

            html += "<tr style='font-weight:bold; background:#e8f5e9;'>" +
                    "<td colspan='7' style='text-align:right;'>Grand Total</td>" +
                    "<td>" + totalPriceSum.toFixed(2) + "</td><td></td>" +
                    "</tr>";
            html += "</table>";
            document.getElementById("results").innerHTML = html;
        })
        .catch(error => { console.error(error); document.getElementById("results").innerHTML = "<p style='color:red;'>Error fetching data.</p>"; });
}

// Delete record
function deleteRecord(id) {
    if(!confirm("Are you sure you want to delete this record?")) return;

    fetch("<%=request.getContextPath()%>/Delete?id=" + id, { method: 'POST' })
        .then(response => response.json())
        .then(result => {
            if(result) {
                var row = document.getElementById("row-" + id);
                if(row) row.remove();
            } else {
                alert("Failed to delete record!");
            }
        })
        .catch(error => { console.error(error); alert("Error deleting record."); });
}
</script>

</body>
</html>
