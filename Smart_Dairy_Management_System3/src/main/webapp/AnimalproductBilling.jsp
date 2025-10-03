<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false"%>
<%@ page import="java.util.UUID" %>
<%
    // QR Code URL for online payment
    String qrCodeURL = "https://api.qrserver.com/v1/create-qr-code/?size=150x150&data=PAY-" + UUID.randomUUID().toString();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Invoice / Bill</title>
<style>
    body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background:#f8f9fa; padding:20px; }
    .bill-container { max-width:800px; margin:auto; background:#fff; padding:30px; border-radius:15px; box-shadow:0 8px 20px rgba(0,0,0,0.1); }
    h1 { text-align:center; color:#343a40; }
    table { width:100%; border-collapse:collapse; margin-top:20px; }
    th, td { padding:12px; text-align:left; border-bottom:1px solid #ddd; }
    th { background:#6c63ff; color:#fff; }
    .total { font-weight:bold; font-size:18px; color:#28a745; }
    .payment-method { margin-top:20px; }
    .btn-pay { padding:12px 25px; margin-top:10px; font-size:16px; border:none; border-radius:10px; cursor:pointer; }
    .btn-cash { background-color:#ffc107; color:#fff; }
    .btn-online { background-color:#28a745; color:#fff; margin-left:10px; }
    .qr-code, .cash-msg { display:none; margin-top:20px; text-align:center; }
    .qr-code img { width:150px; height:150px; }
</style>
<script>
    function selectPayment(method){
        if(method === 'online'){
            document.getElementById('qrDiv').style.display = 'block';
            document.getElementById('cashDiv').style.display = 'none';
        } else {
            document.getElementById('qrDiv').style.display = 'none';
            document.getElementById('cashDiv').style.display = 'block';
        }
    }
</script>
</head>
<body>

<div class="bill-container">
    <h1>Invoice / Bill</h1>

    <h2>Customer Details</h2>
    <p><strong>Name:</strong> ${d.customerName}</p>
    <p><strong>Email:</strong> ${d.customerEmail}</p>
    <p><strong>Phone:</strong> ${d.customerPhone}</p>
    <p><strong>Address:</strong> ${d.addressLine1}, ${d.addressLine2}, ${d.city}, ${d.state}, ${d.postalCode}, ${d.country}</p>

    <h2>Product Details</h2>
    <table>
        <tr>
            <th>Product</th>
            <th>Unit Price</th>
            <th>Quantity</th>
            <th>Total</th>
        </tr>
        <tr>
            <td>${d.productName}</td>
            <td>$${d.unitPrice}</td>
            <td>${d.bookedQuantity}</td>
            <td>$${d.totalPrice}</td>
        </tr>
    </table>

    <div class="payment-method">
        <h2>Choose Payment Method</h2>
        <button class="btn-pay btn-cash" onclick="selectPayment('cash')">Cash</button>
        <button class="btn-pay btn-online" onclick="selectPayment('online')">Online</button>

        <div class="qr-code" id="qrDiv">
            <h3>Scan to Pay</h3>
            <img src="<%= qrCodeURL %>" alt="QR Code">
        </div>

        <div class="cash-msg" id="cashDiv">
            <h3>Pay at Delivery</h3>
            <p>Please keep cash ready for delivery.</p>
        </div>
    </div>

</div>

</body>
</html>
