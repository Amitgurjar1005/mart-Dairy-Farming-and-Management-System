<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="image2.ModelController"%>
<%@ page import="image2.AnimalProduct"%>
<%@ page import="java.sql.Blob"%>
<%@ page import="java.io.InputStream"%>
<%@ page import="java.util.Base64"%>

<%
    String operatorid = "";
    AnimalProduct product = null;
    String base64Image = "";

    try {
        int productid = Integer.parseInt(request.getParameter("id"));
        operatorid = request.getParameter("operatorid");
        ModelController controller = new ModelController();
        product = controller.AnimalProductDetail(productid);

        if (product != null && product.getImage() != null) {
            Blob blob = product.getImage();
            InputStream inputStream = blob.getBinaryStream();
            byte[] bytes = new byte[(int) blob.length()];
            inputStream.read(bytes);
            inputStream.close();
            base64Image = Base64.getEncoder().encodeToString(bytes);
        }
    } catch (Exception e) {
        // Handle potential errors like missing parameters or database issues
        e.printStackTrace();
        product = null; // Ensure product is null on error
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Product Details - Dairy Flow</title>
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@300;400;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://fonts.googleapis.com/icon?family=Material+Icons">

    <style>
        /* --- General Styling (Green Theme) --- */
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Montserrat', sans-serif;
            background: linear-gradient(135deg, #f1f8e9 0%, #e8f5e9 100%);
            color: #384240;
            padding: 40px;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }

        /* --- Main Container --- */
        .container {
            display: flex;
            max-width: 1100px;
            width: 100%;
            margin: 20px auto;
            background-color: #fff;
            border-radius: 20px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.1);
            overflow: hidden;
            border: 1px solid #e0e0e0;
            opacity: 0;
            transform: translateY(20px);
            animation: fadeInUp 0.7s ease-out forwards;
        }
        @keyframes fadeInUp { to { opacity: 1; transform: translateY(0); } }

        /* --- Left & Right Panels --- */
        .panel { padding: 40px; flex: 1; }

        /* --- Left Panel: Product Details --- */
        .product-details {
            border-right: 1px solid #e0e0e0;
            text-align: center;
        }
        .product-details img {
            max-width: 100%;
            border-radius: 15px;
            margin-bottom: 25px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
            transition: transform 0.4s ease, box-shadow 0.4s ease;
        }
        .product-details img:hover {
            transform: scale(1.03);
            box-shadow: 0 8px 30px rgba(0,0,0,0.15);
        }
        .product-details h2 { 
            font-size: 28px;
            font-weight: 700;
            color: #2e7d32;
            margin-bottom: 15px;
        }
        .product-details p { 
            font-size: 16px; 
            margin: 8px 0; 
            color: #555; 
        }
        .product-details .price { 
            font-size: 26px; 
            font-weight: 700; 
            color: #4caf50; 
            margin: 20px 0; 
        }
        .back-link {
            display: inline-block;
            margin-top: 20px;
            color: #388e3c;
            text-decoration: none;
            font-weight: 600;
        }

        /* --- Right Panel: Purchase Form --- */
        .purchase-form h3 {
            font-size: 24px;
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
        .input-group input, .input-group select {
            width: 100%; padding: 12px 15px; border-radius: 8px;
            border: 1px solid #ccc; font-size: 15px; font-family: 'Montserrat', sans-serif;
            transition: all 0.3s ease;
        }
        .input-group input:focus, .input-group select:focus {
            border-color: #4caf50; outline: none;
            box-shadow: 0 0 0 4px rgba(76, 175, 80, 0.2);
        }
        .input-group input[readonly] { background-color: #f1f8e9; cursor: not-allowed; }
        
        /* Validation Styles */
        .input-group .error-message {
            color: #d32f2f;
            font-size: 12px;
            padding-top: 4px;
            display: none; /* Hidden by default */
        }
        .input-group input.error {
            border-color: #d32f2f;
            animation: shake 0.4s;
        }
        @keyframes shake {
            0%, 100% { transform: translateX(0); }
            25% { transform: translateX(-5px); }
            75% { transform: translateX(5px); }
        }
        
        .form-row { display: flex; gap: 20px; }
        .form-row .input-group { flex: 1; }
        
        .btn-submit {
            display: block; width: 100%;
            background: linear-gradient(45deg, #4caf50, #388e3c);
            color: #fff; padding: 14px; border-radius: 8px; border: none;
            cursor: pointer; transition: all 0.3s ease; font-size: 16px; font-weight: 600;
            box-shadow: 0 4px 15px rgba(76, 175, 80, 0.3);
            margin-top: 10px;
            position: relative;
        }
        .btn-submit:hover {
            transform: translateY(-3px);
            box-shadow: 0 6px 20px rgba(76, 175, 80, 0.4);
        }
        .btn-submit.loading::after {
            content: '';
            position: absolute;
            width: 20px; height: 20px;
            top: 50%; left: 50%;
            margin-top: -10px; margin-left: -10px;
            border: 2px solid rgba(255, 255, 255, 0.5);
            border-top-color: #fff;
            border-radius: 50%;
            animation: spin 0.6s linear infinite;
        }
        @keyframes spin { to { transform: rotate(360deg); } }


        /* Responsive Design */
        @media (max-width: 900px) {
            .container { flex-direction: column; }
            .product-details { border-right: none; }
        }
         @media (max-width: 600px) {
            .form-row { flex-direction: column; gap: 0; }
        }
    </style>
    <script>
        function updateTotalPrice(){
            const unitPrice = parseFloat(document.getElementById("unitPrice").value) || 0;
            const quantity = parseInt(document.getElementById("bookedQuantity").value) || 0;
            const total = unitPrice * quantity;
            document.getElementById("totalPrice").value = total.toFixed(2);
        }

        // --- Form Validation ---
        function validateForm() {
            let isValid = true;
            
            // Clear previous errors
            document.querySelectorAll('.error-message').forEach(el => el.style.display = 'none');
            document.querySelectorAll('.input-group input.error').forEach(el => el.classList.remove('error'));

            // Helper function to show error
            const showError = (inputId, message) => {
                const input = document.getElementById(inputId);
                const errorEl = document.getElementById(inputId + 'Error');
                input.classList.add('error');
                errorEl.textContent = message;
                errorEl.style.display = 'block';
                isValid = false;
            };

            // Fields to check: [id, name, validation_type]
            const fieldsToValidate = [
                ['customerName', 'Full Name', 'text'],
                ['customerEmail', 'Email', 'email'],
                ['customerPhone', 'Phone Number', 'phone'],
                ['addressLine1', 'Address', 'text'],
                ['city', 'City', 'text'],
                ['postalCode', 'Postal Code', 'text'],
                ['state', 'State', 'text'],
                ['country', 'Country', 'text'],
                ['bookedQuantity', 'Quantity', 'number']
            ];

            fieldsToValidate.forEach(([id, name, type]) => {
                const value = document.getElementById(id).value.trim();
                if (!value) {
                    showError(id, `${name} is required.`);
                } else if (type === 'email' && !/^\S+@\S+\.\S+$/.test(value)) {
                    showError(id, 'Please enter a valid email address.');
                } else if (type === 'phone' && !/^\d{10}$/.test(value)) {
                    showError(id, 'Please enter a valid 10-digit phone number.');
                } else if (type === 'number' && parseInt(value, 10) < 1) {
                    showError(id, 'Quantity must be at least 1.');
                }
            });
            
            if (isValid) {
                document.querySelector('.btn-submit').classList.add('loading');
            }

            return isValid;
        }

        window.onload = function() {
            updateTotalPrice();
        };
    </script>
</head>
<body>

<div class="container">
    <% if (product != null) { %>
    <!-- Left Panel: Product Details -->
    <div class="panel product-details">
        <img src="<%= (base64Image.isEmpty() ? "https://placehold.co/400x350/e8f5e9/388e3c?text=No+Image" : "data:image/jpeg;base64," + base64Image) %>" alt="<%= product.getProductName() %>">
        <h2><%= product.getProductName() %></h2>
        <p><strong>Brand:</strong> <%= product.getBrand() %></p>
        <p><strong>Weight:</strong> <%= product.getWeight() %> Kg</p>
        <p class="price">$<%= String.format("%.2f", product.getPrice()) %></p>
        <a href="UserDashBoard2.jsp" class="back-link">← Back to Products</a>
    </div>

    <!-- Right Panel: Purchase Form -->
    <div class="panel purchase-form">
        <h3>Complete Your Purchase</h3>
        <form action="SaveAnimalproductAddress" method="post" onsubmit="return validateForm()">
            <!-- Hidden Product Info -->
            <input type="hidden" id="unitPrice" name="unitPrice" value="<%= product.getPrice() %>">
            <input type="hidden" name="productName" value="<%= product.getProductName() %>">
            <input type="hidden" name="operatorid" value="<%= operatorid %>">
            
            <!-- Customer Info -->
            <div class="input-group">
                <label for="customerName">Full Name</label>
                <input type="text" id="customerName" name="customerName" placeholder="Enter your full name">
                <span class="error-message" id="customerNameError"></span>
            </div>
            <div class="form-row">
	            <div class="input-group">
	                <label for="customerEmail">Email Address</label>
	                <input type="text" id="customerEmail" name="customerEmail" placeholder="you@example.com">
                    <span class="error-message" id="customerEmailError"></span>
	            </div>
	            <div class="input-group">
	                <label for="customerPhone">Phone Number</label>
	                <input type="text" id="customerPhone" name="customerPhone" placeholder="10-digit number">
                    <span class="error-message" id="customerPhoneError"></span>
	            </div>
            </div>
            
            <!-- Delivery Address -->
            <div class="input-group">
                <label for="addressLine1">Address Line 1</label>
                <input type="text" id="addressLine1" name="addressLine1" placeholder="Street Address, P.O. box, etc.">
                <span class="error-message" id="addressLine1Error"></span>
            </div>
             <div class="input-group">
                <label for="addressLine2">Address Line 2 (Optional)</label>
                <input type="text" id="addressLine2" name="addressLine2" placeholder="Apartment, suite, unit, etc.">
            </div>
            <div class="form-row">
                 <div class="input-group">
                    <label for="city">City</label>
                    <input type="text" id="city" name="city">
                    <span class="error-message" id="cityError"></span>
                </div>
                 <div class="input-group">
                    <label for="postalCode">Postal Code</label>
                    <input type="text" id="postalCode" name="postalCode">
                    <span class="error-message" id="postalCodeError"></span>
                </div>
            </div>
             <div class="form-row">
                 <div class="input-group">
                    <label for="state">State</label>
                    <input type="text" id="state" name="state">
                    <span class="error-message" id="stateError"></span>
                </div>
                 <div class="input-group">
                    <label for="country">Country</label>
                    <input type="text" id="country" name="country">
                    <span class="error-message" id="countryError"></span>
                </div>
            </div>
            
            <!-- Purchase Quantity and Total -->
            <div class="form-row">
                <div class="input-group">
                    <label for="bookedQuantity">Quantity</label>
                    <input type="number" id="bookedQuantity" name="bookedQuantity" min="1" value="1" oninput="updateTotalPrice()">
                    <span class="error-message" id="bookedQuantityError"></span>
                </div>
                <div class="input-group">
                    <label for="totalPrice">Total Price ($)</label>
                    <input type="text" id="totalPrice" name="totalPrice" readonly>
                </div>
            </div>

            <button type="submit" class="btn-submit">Confirm Purchase</button>
        </form>
    </div>
    <% } else { %>
        <div class="panel" style="text-align:center; width:100%;">
            <h2><i class="material-icons" style="font-size:48px; color:#ef5350;">error</i></h2>
            <h2 style="color:#d32f2f;">Product Not Found</h2>
            <p>We're sorry, but the product you are looking for does not exist.</p>
            <a href="UserDashBoard2.jsp" class="back-link">← Go Back to Products</a>
        </div>
    <% } %>
</div>

</body>
</html>

