<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="image2.ModelController"%>
<%@ page import="image2.MilkRecord"%>
<%@ page import="java.util.List"%>

<%
    String userid = request.getParameter("User");
    ModelController controller = new ModelController();
    List<MilkRecord> milkRecords = controller.MilkRecordUser(userid);

    double grandTotal = 0.0;  // total amount accumulator
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Milk Records</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 30px;
            background: #f4f6f9;
        }
        h2 {
            text-align: center;
            color: #333;
        }
        table {
            width: 90%;
            margin: auto;
            border-collapse: collapse;
            margin-top: 20px;
            background: #fff;
            box-shadow: 0px 2px 6px rgba(0,0,0,0.1);
        }
        th, td {
            border: 1px solid #ddd;
            padding: 10px 12px;
            text-align: center;
        }
        th {
            background: #2c3e50;
            color: #fff;
        }
        tr:nth-child(even) {
            background: #f9f9f9;
        }
        tr:hover {
            background: #f1f7ff;
        }
        .total-row {
            font-weight: bold;
            background: #eaf2ff;
        }
        .no-data {
            text-align: center;
            margin-top: 50px;
            font-size: 18px;
            color: #555;
        }
    </style>
</head>
<body>
    <h2>Milk Records for User: <%= userid %></h2>

    <%
        if (milkRecords != null && !milkRecords.isEmpty()) {
    %>
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Date</th>
                    <th>Quantity (Liters)</th>
                    <th>Fat %</th>
                    <th>SNF %</th>
                    <th>pH</th>
                    <th>Rate/Liter</th>
                    <th>Total Price</th>
                </tr>
            </thead>
            <tbody>
                <%
                    for (MilkRecord record : milkRecords) {
                        grandTotal += record.getTotalPrice(); // add each row price to grand total
                %>
                <tr>
                    <td><%= record.getId() %></td>
                    <td><%= record.getDate() %></td>
                    <td><%= record.getQuantity() %></td>
                    <td><%= record.getFat() %></td>
                    <td><%= record.getSnf() %></td>
                    <td><%= record.getPh() %></td>
                    <td><%= record.getRatePerLiter() %></td>
                    <td><%= record.getTotalPrice() %></td>
                </tr>
                <%
                    }
                %>
                <!-- Grand Total Row -->
                <tr class="total-row">
                    <td colspan="7">Grand Total</td>
                    <td><%= grandTotal %></td>
                </tr>
            </tbody>
        </table>
    <%
        } else {
    %>
        <div class="no-data">No milk records found for this user.</div>
    <%
        }
    %>
</body>
</html>
