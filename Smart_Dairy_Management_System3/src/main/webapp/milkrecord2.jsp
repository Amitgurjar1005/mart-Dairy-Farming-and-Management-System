<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Milk Entry Form</title>
<style>
body { font-family: Arial, sans-serif; margin: 20px; background:#f8f9fa; }
h2 { color:#232f3e; }
table { width: 100%; border-collapse: collapse; margin-top: 20px; background:#fff; }
th, td { border: 1px solid #ccc; padding: 8px; text-align: center; }
th { background: #4CAF50; color: white; }
input { width: 100%; box-sizing: border-box; padding: 5px; }
button { padding: 8px 15px; margin-top: 10px; cursor:pointer; border:none; border-radius:5px; }
.btn { background:#4CAF50; color:white; }
.btn:hover { background:#45a049; }
</style>
<script>
// Add a new row
function addRow() {
    const tbody = document.querySelector('#milkTable tbody');
    const row = tbody.insertRow();
    row.innerHTML = `
        <td><input type="text" name="userid"</td>
        <td><input type="date" name="date" required></td>
        <td><input type="number" step="0.1" name="quantity" class="quantity" required></td>
        <td><input type="number" step="0.1" name="fat" class="fat"></td>
        <td><input type="number" step="0.1" name="snf" class="snf"></td>
        <td><input type="number" step="0.01" name="ph" class="ph"></td>
        <td><input type="number" step="0.1" name="ratePerLiter" class="rate" required></td>
        <td><input type="number" name="totalPrice" class="total" readonly></td>
        <td><button type="button" onclick="deleteRow(this)">Delete</button></td>
    `;
    attachCalculation(row);
}

// Delete a row
function deleteRow(btn) {
    btn.closest('tr').remove();
}

// Auto calculate total price for a row
function attachCalculation(row) {
    const qtyInput = row.querySelector('.quantity');
    const rateInput = row.querySelector('.rate');
    const totalInput = row.querySelector('.total');

    function calculate() {
        const qty = parseFloat(qtyInput.value) || 0;
        const rate = parseFloat(rateInput.value) || 0;
        totalInput.value = (qty * rate).toFixed(2);
    }

    qtyInput.oninput = calculate;
    rateInput.oninput = calculate;
}

document.addEventListener("DOMContentLoaded", () => addRow());
</script>
</head>
<body>

<h2>Milk Entry Form</h2>

<form action="MilkRate" method="post">
    <table id="milkTable">
        <thead>
            <tr>
                <th>UserID</th>
                <th>Date</th>
                <th>Quantity (L)</th>
                <th>Fat %</th>
                <th>SNF %</th>
                <th>pH</th>
                <th>Rate / </th>
                <th>Total Price</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody></tbody>
    </table>

    <button type="button" class="btn" onclick="addRow()">Add Row</button>
    <button type="submit" class="btn">Submit All</button>
</form>

</body>
</html>
