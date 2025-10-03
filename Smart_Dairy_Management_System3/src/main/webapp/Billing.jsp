<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Product Billing</title>
    <style>
        /* --- Corporate/Minimalist Theme Styles --- */
        body {
            font-family: 'Open Sans', 'Helvetica Neue', sans-serif; /* Clean, professional font */
            background: #f4f7f9; /* Light, subtle background */
            margin: 0;
            padding: 30px;
            color: #333; /* Dark text for high readability */
        }
        h2 {
            text-align: center;
            color: #3f51b5; /* Deep Indigo Blue Accent */
            margin-bottom: 30px;
            text-transform: uppercase;
            letter-spacing: 3px;
            font-weight: 300; /* Light weight for elegance */
        }
        .bill-container {
            max-width: 700px;
            margin: auto;
            background: #ffffff; /* Pure white container for bill look */
            padding: 40px;
            border-radius: 6px;
            /* Subtle, clean shadow */
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08), 0 0 0 1px rgba(0, 0, 0, 0.05);
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 30px;
            font-size: 1.0em;
        }
        th, td {
            padding: 12px 0;
            text-align: left;
            border-bottom: 1px solid #e0e0e0; /* Very light separator */
        }
        th {
            background-color: transparent; /* Transparent header background */
            color: #3f51b5; /* Indigo text for headers */
            font-weight: 600;
            text-transform: uppercase;
            padding-top: 0;
            border-bottom: 2px solid #3f51b5; /* Stronger line under the heading */
        }
        td:first-child {
            color: #757575; /* Gray out label text */
            width: 35%;
        }
        tr:last-child td {
            border-bottom: none;
        }
        
        .total {
            font-weight: bold;
            background-color: #f0f4ff; /* Very light blue background for total */
            color: #333;
            font-size: 1.2em;
            border-top: 1px solid #3f51b5; /* Accent line above total */
        }

        /* Adjusting table structure for cleaner look */
        .bill-container table:first-of-type tr:first-child th {
             padding-bottom: 15px;
        }
        
        .btn {
            display: inline-block;
            padding: 10px 25px;
            margin: 15px 10px;
            font-weight: 600;
            color: white; 
            border: none;
            border-radius: 4px; /* Subtle corners */
            cursor: pointer;
            transition: background-color 0.2s;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
        }
        .cash-btn { background-color: #ff9800; } /* Orange for action/warning */
        .cash-btn:hover { background-color: #f57c00; }
        .online-btn { background-color: #4CAF50; } /* Green for 'Go' action */
        .online-btn:hover { background-color: #388E3C; }
        
        .message {
            text-align: center;
            font-weight: 600;
            margin-top: 25px;
            color: #E53935; /* Subtle danger red for attention */
            font-size: 1.0em;
        }
        .qr-container {
            text-align: center;
            margin-top: 30px;
            padding: 20px;
            border: 1px solid #e0e0e0;
            border-radius: 4px;
        }
        .qr-container p {
            color: #3f51b5;
            font-weight: 600;
            margin-bottom: 15px;
            text-transform: none;
        }
        .qr-container img {
            width: 150px;
            height: 150px;
            border: 2px solid #3f51b5; 
            border-radius: 4px;
            padding: 5px;
        }
        .print-btn {
            display: block;
            width: 180px;
            margin: 40px auto 0;
            padding: 12px 0;
            background: #90A4AE; /* Subtle gray for utility action */
            color: white;
            font-weight: bold;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            transition: 0.3s;
            text-transform: uppercase;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
        }
        .print-btn:hover { 
            background: #607D8B; 
        }

        /* Print-specific style adjustments for optimal paper output */
        @media print {
            body { background: white; padding: 0; }
            .bill-container { box-shadow: none; border: 1px solid #ccc; padding: 20px; }
            .btn, .message, .qr-container { display: none !important; }
            .print-btn { display: none !important; }
            th { border-bottom: 2px solid #333; color: #333; }
            .total { background-color: #eee; border-top: 1px dashed #333; }
        }
    </style>
</head>
<body>

<div class="bill-container">
    <h2>Invoice / Order Confirmation</h2>

    <table>
        <tr>
            <th colspan="2">Customer & Shipping Details</th>
        </tr>
        <tr>
            <td>Name</td>
            <td>${d.customerName}</td>
        </tr>
        <tr>
            <td>Email</td>
            <td>${d.customerEmail}</td>
        </tr>
        <tr>
            <td>Phone</td>
            <td>${d.customerPhone}</td>
        </tr>
        <tr>
            <td>Shipping Address</td>
            <td>
                ${d.addressLine1}<br>
                ${d.addressLine2 != null && d.addressLine2 != '' ? d.addressLine2 + '<br>' : ''}  
                ${d.city}, ${d.state} - ${d.postalCode}, ${d.country}
            </td>
        </tr>
    </table>

    <table>
        <tr>
            <th colspan="2">Billing Summary</th>
        </tr>
        <tr>
            <td>Product</td>
            <td>${d.productName}</td>
        </tr>
        <tr>
            <td>Unit Price</td>
            <td>$${d.unitPrice}</td>
        </tr>
        <tr>
            <td>Quantity</td>
            <td>${d.bookedQuantity}</td>
        </tr>
        <tr class="total">
            <td>Total Amount Due</td>
            <td>$${d.unitPrice * d.bookedQuantity}</td>
        </tr>
    </table>

    <div style="text-align: center;">
        <button class="btn cash-btn" onclick="payCash()">Pay on Delivery</button>
        <button class="btn online-btn" onclick="payOnline()">Secure Online Payment</button>
    </div>

    <div id="paymentMessage" class="message"></div>

    <div id="qrContainer" class="qr-container" style="display:none;">
        <p>Complete your payment by scanning this secure code:</p>
        <img src="https://api.qrserver.com/v1/create-qr-code/?size=150x150&data=PayHere" alt="Payment QR Code">
    </div>

    <button class="print-btn" onclick="window.print()">Print Receipt</button>
</div>

<script>
    function payCash() {
        document.getElementById('paymentMessage').innerText = "Payment method confirmed: Cash on Delivery. Expect shipment details soon.";
        document.getElementById('qrContainer').style.display = "none";
    }

    function payOnline() {
        document.getElementById('paymentMessage').innerText = "Scan the code above to finalize your payment securely.";
        document.getElementById('qrContainer').style.display = "block";
    }
</script>

</body>
</html>