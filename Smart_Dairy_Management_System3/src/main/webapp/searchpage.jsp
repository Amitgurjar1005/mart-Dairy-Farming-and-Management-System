<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Search Farmer Milk Records</title>
</head>
<body>

<input type="text" id="searchbar" placeholder="Enter Farmer ID"/>
<button onclick="searchFarmer()">Search</button>

<div id="results"></div>

<script>
function searchFarmer() {
    var farmerId = document.getElementById("searchbar").value;

    fetch("<%=request.getContextPath()%>/Search?farmerId=" + encodeURIComponent(farmerId))
        .then(response => response.json())
        .then(data => {
            if(!data || data.length === 0){
                document.getElementById("results").innerHTML = "<p>No records found.</p>";
                return;
            }
            var html = "<table border='1'><tr>" +
            "<th>ID</th><th>UserID</th><th>Quantity</th><th>Date</th>" +
            "<th>Fat</th><th>SNF</th><th>Rate Per Liter</th><th>Total Price</th>" +
            "</tr>";
            
            data.forEach(function(record){
                html += "<tr>";
                html += "<td>" + record.id + "</td>";
                html += "<td>" + record.userid + "</td>";
                html += "<td>" + record.quantity + "</td>";
                html += "<td>" + record.date + "</td>";
                html += "<td>" + record.fat + "</td>";
                html += "<td>" + record.snf + "</td>";
                html += "<td>" + record.ratePerLiter + "</td>";
                html += "<td>" + record.totalPrice+ "</td>";  
               html += "</tr>";
               
            });
            html += "</table>";
            document.getElementById("results").innerHTML = html;
        })
        .catch(error => console.error(error));
}
</script>

</body>
</html>
