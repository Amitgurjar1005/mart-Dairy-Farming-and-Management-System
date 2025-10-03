<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    // --- Data Fetching from Request ---
    String productId = request.getParameter("productid") != null ? request.getParameter("productid") : "N/A";
    String productName = request.getParameter("productname") != null ? request.getParameter("productname") : "Product Name";
    String operatorId = request.getParameter("operatorid") != null ? request.getParameter("operatorid") : "";

    double unitPrice = 0.0;
    try {
        unitPrice = Double.parseDouble(request.getParameter("unitPrice"));
    } catch (Exception e) {
        // Default price if param is invalid
        unitPrice = 0.0;
    }

    int stock = 0;
    try {
        // Assuming quantity might be a double in some cases, parsing safely
        stock = (int)Double.parseDouble(request.getParameter("quantity"));
    } catch (Exception e) {
        // Default stock if param is invalid
        stock = 0;
    }
    String formattedPrice = String.format("%.2f", unitPrice);
    boolean isOutOfStock = stock <= 0;
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Secure Checkout | Samrt Dairy</title>

    <!-- Google Fonts & Icons -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700&family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        :root {
            --color-background: #FDFCFB;
            --color-primary: #0A2E1E;
            --color-accent: #EAB308;
            --color-text: #1a1a1a;
            --color-text-muted: #555;
            --color-success: #28a745;
            --color-danger: #dc3545;
            --shadow-subtle: 0 2px 10px rgba(0, 0, 0, 0.04);
            --shadow-interactive: 0 6px 20px rgba(0, 0, 0, 0.08);
            --font-display: 'Playfair Display', serif;
            --font-sans: 'Inter', sans-serif;
            --border-radius: 12px;
        }

        body {
            font-family: var(--font-sans);
            margin: 0;
            background-color: #f8f9fa;
            color: var(--color-text);
        }

        .main-header {
            background-color: #fff; padding: 10px 5%;
            display: flex; justify-content: space-between; align-items: center;
            box-shadow: var(--shadow-subtle);
        }
        .logo { font-family: var(--font-display); font-weight: 700; font-size: 26px; color: var(--color-primary); text-decoration: none; }
        
        .booking-container {
            max-width: 1100px; margin: 40px auto; padding: 0 20px;
        }
        .booking-grid {
            display: grid;
            grid-template-columns: 1.2fr 1fr;
            gap: 50px;
            align-items: flex-start;
        }

        /* --- Form Section --- */
        .form-section h1 {
            font-family: var(--font-display);
            color: var(--color-primary);
            margin-bottom: 30px;
        }
        .form-section h2 {
            font-family: var(--font-display);
            font-size: 1.5rem;
            border-bottom: 2px solid #eee;
            padding-bottom: 10px; margin-bottom: 20px;
        }
        .form-group {
            margin-bottom: 20px;
            position: relative;
        }
        .form-group label {
            display: block; font-weight: 600;
            margin-bottom: 8px; font-size: 0.9rem;
        }
        .form-group input {
            width: 100%;
            padding: 14px 45px 14px 18px;
            border-radius: 8px;
            border: 1px solid #ced4da;
            box-sizing: border-box;
            transition: 0.3s;
            font-size: 1rem;
        }
        .form-group input:focus {
            border-color: var(--color-primary);
            box-shadow: 0 0 0 4px rgba(10, 46, 30, 0.1);
            outline: none;
        }
        .validation-icon {
            position: absolute;
            top: 42px; right: 15px;
            opacity: 0;
            transform: scale(0.5);
            transition: all 0.3s ease;
        }
        .form-group input.is-valid + .validation-icon { opacity: 1; transform: scale(1); color: var(--color-success); }
        .form-group input.is-invalid { border-color: var(--color-danger); }


        /* --- Order Summary Section --- */
        .summary-section {
            position: sticky; top: 40px;
            background: #fff;
            padding: 30px 30px 0 30px; /* Adjusted padding */
            border-radius: var(--border-radius);
            box-shadow: var(--shadow-interactive);
        }
        .product-summary-visual {
            display: flex; align-items: center; gap: 15px;
            padding-bottom: 15px; margin-bottom: 15px;
            border-bottom: 1px solid #eee;
        }
        .product-summary-visual img {
            width: 60px; height: 60px;
            border-radius: 8px; object-fit: cover;
        }
        .product-summary-visual .product-name { font-weight: 600; font-size: 1.1rem; }
        .summary-item {
            display: flex; justify-content: space-between;
            align-items: center; padding: 15px 0;
            border-bottom: 1px solid #eee;
        }
        .summary-label { font-weight: 500; }
        .summary-value { font-weight: 600; color: var(--color-primary); }
        .stock-info { font-size: 0.9rem; color: var(--color-success); text-align: right; margin-top: 5px; }
        .error-message { color: var(--color-danger); font-size: 0.9rem; margin-top: 5px; display: none; }
        
        /* NEW: Grand Total Section Styling */
        .summary-item.grand-total {
            background-color: #f8f9fa;
            padding: 20px 30px;
            margin: 20px -30px 0 -30px;
            border-top: 2px solid #eee;
            border-bottom-left-radius: var(--border-radius);
            border-bottom-right-radius: var(--border-radius);
        }
        .grand-total .summary-label {
            font-size: 1.1rem;
            font-weight: 700;
        }
        .grand-total .summary-value {
            font-size: 2rem;
            font-weight: 900;
            color: var(--color-primary);
        }
        
        /* --- Interactive Quantity Input --- */
        .quantity-control {
            display: flex; align-items: center;
            border: 1px solid #ced4da; border-radius: 8px;
        }
        .quantity-control button {
            background: #f1f3f5; border: none;
            width: 45px; height: 48px; font-size: 1.5rem;
            cursor: pointer; transition: background 0.2s;
        }
        .quantity-control button:hover { background: #e9ecef; }
        .quantity-control button:first-child { border-radius: 7px 0 0 7px; }
        .quantity-control button:last-child { border-radius: 0 7px 7px 0; }
        .quantity-control input {
            width: 100%; text-align: center; border: none; padding: 14px 5px;
            font-size: 1rem; font-weight: 600; background: none;
        }
        .quantity-control input:focus { box-shadow: none; }
        .quantity-control input::-webkit-outer-spin-button,
        .quantity-control input::-webkit-inner-spin-button { -webkit-appearance: none; margin: 0; }
        .quantity-control input[type=number] { -moz-appearance: textfield; }

        /* --- Price Animation & Out of Stock --- */
        @keyframes price-update {
            0% { transform: scale(1); } 50% { transform: scale(1.05); color: var(--color-success); } 100% { transform: scale(1); }
        }
        .price-updated { animation: price-update 0.4s ease-in-out; }
        .out-of-stock-message {
            text-align: center; padding: 20px; background: #f8d7da;
            color: #721c24; border: 1px solid #f5c6cb; border-radius: var(--border-radius);
        }
        
        .submit-btn {
            width: 100%; padding: 18px; background: var(--color-success);
            border: none; border-radius: 8px; color: white; font-size: 1.1rem;
            font-weight: 700; cursor: pointer; margin-top: 20px; transition: all 0.3s;
        }
        .submit-btn:hover { background: #218838; transform: translateY(-3px); }
        .submit-btn:disabled { background: #6c757d; cursor: not-allowed; transform: none; box-shadow: none;}

        @media (max-width: 900px) {
            .booking-grid { grid-template-columns: 1fr; }
            .summary-section { position: static; margin-top: 40px; }
        }
    </style>
</head>

<body>
    <header class="main-header">
        <a href="#" class="logo">Samrt Dairy</a>
    </header>

    <div class="booking-container">
        <form action="SaveBooking" method="post" id="bookingForm" onsubmit="return finalValidation(event)">
            <div class="booking-grid">
                
                <div class="form-section">
                    <h1>Secure Checkout</h1>
                    
                    <h2><i class="fa-solid fa-truck"></i> Shipping & Contact</h2>
                    <input type="hidden" name="operatorid" value="<%= operatorId %>">
                    
                    <div class="form-group">
                        <label for="customerName">Full Name</label>
                        <input type="text" id="customerName" name="customerName" placeholder="Enter your full name" required>
                        <span class="validation-icon"><i class="fa-solid fa-circle-check"></i></span>
                    </div>
                    <div class="form-group">
                        <label for="customerEmail">Email Address</label>
                        <input type="email" id="customerEmail" name="customerEmail" placeholder="you@example.com" required>
                        <span class="validation-icon"><i class="fa-solid fa-circle-check"></i></span>
                    </div>
                    <div class="form-group">
                        <label for="customerPhone">Phone Number</label>
                        <input type="text" id="customerPhone" name="customerPhone" placeholder="10-digit mobile number" required pattern="[0-9]{10}">
                        <span class="validation-icon"><i class="fa-solid fa-circle-check"></i></span>
                    </div>
                    <div class="form-group">
                        <label for="addressLine1">Full Address</label>
                        <input type="text" id="addressLine1" name="addressLine1" placeholder="House No, Street, Landmark" required>
                        <span class="validation-icon"><i class="fa-solid fa-circle-check"></i></span>
                    </div>
                    <div class="form-group">
                        <label for="city">City</label>
                        <input type="text" id="city" name="city" required>
                        <span class="validation-icon"><i class="fa-solid fa-circle-check"></i></span>
                    </div>
                    <div class="form-group">
                        <label for="postalCode">Postal / ZIP Code</label>
                        <input type="text" id="postalCode" name="postalCode" required pattern="[0-9]{6}">
                        <span class="validation-icon"><i class="fa-solid fa-circle-check"></i></span>
                    </div>
                </div>

                <div class="summary-section">
                    <h2><i class="fa-solid fa-receipt"></i> Order Summary</h2>
                    
                    <div class="product-summary-visual">
                        <img src="https://placehold.co/120x120/0A2E1E/FDFCFB?text=<%= productName.length() > 0 ? productName.substring(0,1) : "P" %>" alt="<%= productName %>">
                        <div class="product-name"><%= productName %></div>
                    </div>
                    <input type="hidden" id="productName" name="productName" value="<%=productName%>">
                    <input type="hidden" id="productId" name="productId" value="<%=productId%>" >
                    
                    <div class="summary-item">
                        <span class="summary-label">Price / unit:</span>
                        <span class="summary-value">₹ <%= formattedPrice %></span>
                    </div>
                    <input type="hidden" id="unitPrice" name="unitPrice" value="<%=unitPrice%>">

                    <% if (isOutOfStock) { %>
                        <div class="out-of-stock-message">
                            <strong>Out of Stock</strong>
                            <p>This product is currently unavailable.</p>
                        </div>
                    <% } else { %>
                        <div class="form-group">
                            <label for="bookedQuantity">Quantity</label>
                            <div class="quantity-control">
                                <button type="button" id="qty-minus">-</button>
                                <input type="number" id="bookedQuantity" name="bookedQuantity" min="1" max="<%=stock%>" value="1" required>
                                <button type="button" id="qty-plus">+</button>
                            </div>
                            <div class="stock-info">Available: <%=stock%> units</div>
                            <div class="error-message" id="quantityError"></div>
                        </div>

                        <input type="hidden" id="totalPrice" name="totalPrice" value="0.00">
                    <% } %>

                    <div id="formError" class="error-message" style="text-align:center; font-weight:600; margin-bottom: 15px;"></div>
                    <button type="submit" class="submit-btn" id="submitBtn" <%= isOutOfStock ? "disabled" : "" %>>
                        <%= isOutOfStock ? "Unavailable" : "Book Now Securely" %>
                    </button>

                    <% if (!isOutOfStock) { %>
                    <div class="summary-item grand-total">
                        <span class="summary-label">Grand Total</span>
                        <span class="summary-value" id="totalPriceDisplay">₹ 0.00</span>
                    </div>
                    <% } %>
                </div>
            </div>
        </form>
    </div>

<script>
    const isOutOfStock = <%=isOutOfStock%>;
    
    if (!isOutOfStock) {
        const unitPrice = parseFloat(document.getElementById('unitPrice').value) || 0;
        const availableStock = parseInt('<%=stock%>') || 0;

        const quantityInput = document.getElementById('bookedQuantity');
        const totalPriceDisplay = document.getElementById('totalPriceDisplay');
        const hiddenTotalPrice = document.getElementById('totalPrice');
        const quantityError = document.getElementById('quantityError');
        const formError = document.getElementById('formError');
        const submitBtn = document.getElementById('submitBtn');
        const form = document.getElementById('bookingForm');
        const allInputs = form.querySelectorAll('input[required]');

        function updateTotal() {
            let quantity = parseInt(quantityInput.value) || 0;
            const total = (unitPrice * quantity).toFixed(2);

            totalPriceDisplay.textContent = `₹ ${total}`;
            hiddenTotalPrice.value = total;

            totalPriceDisplay.classList.add('price-updated');
            setTimeout(() => totalPriceDisplay.classList.remove('price-updated'), 400);

            validateAndEnableSubmit();
        }

        function validateQuantity() {
            const quantity = parseInt(quantityInput.value) || 0;
            let isValid = true;
            if (quantity < 1) {
                quantityError.textContent = 'Quantity must be at least 1.';
                quantityError.style.display = 'block';
                isValid = false;
            } else if (quantity > availableStock) {
                quantityError.textContent = `Only ${availableStock} units available.`;
                quantityError.style.display = 'block';
                isValid = false;
            } else {
                quantityError.style.display = 'none';
            }
            return isValid;
        }

        function validateField(input) {
            if (input.checkValidity()) {
                input.classList.remove('is-invalid');
                input.classList.add('is-valid');
            } else {
                input.classList.remove('is-valid');
                input.classList.add('is-invalid');
            }
        }
        
        function validateAndEnableSubmit() {
            let allFieldsValid = true;
            allInputs.forEach(input => {
                if (!input.checkValidity()) {
                    allFieldsValid = false;
                }
            });

            const isQuantityValid = validateQuantity();
            
            if (allFieldsValid && isQuantityValid) {
                submitBtn.disabled = false;
                formError.style.display = 'none';
            } else {
                submitBtn.disabled = true;
            }
        }

        function finalValidation(event) {
            validateAndEnableSubmit();
            if (!form.checkValidity() || !validateQuantity()) {
                event.preventDefault();
                formError.textContent = 'Please correct the highlighted errors.';
                formError.style.display = 'block';
                allInputs.forEach(validateField); // Show all errors
                return false;
            }
            return true;
        }

        // --- Event Listeners ---
        document.addEventListener('DOMContentLoaded', () => {
            updateTotal(); // Calculate initial total
            validateAndEnableSubmit(); // Check validity on load
        });

        document.getElementById('qty-plus').addEventListener('click', () => {
            let currentQty = parseInt(quantityInput.value) || 0;
            if(currentQty < availableStock) {
                quantityInput.value = currentQty + 1;
                updateTotal();
            }
        });
        
        document.getElementById('qty-minus').addEventListener('click', () => {
            let currentQty = parseInt(quantityInput.value) || 0;
            if(currentQty > 1) {
                quantityInput.value = currentQty - 1;
                updateTotal();
            }
        });

        quantityInput.addEventListener('input', () => {
            let val = parseInt(quantityInput.value);
            if (isNaN(val) || val < 1) {
                 quantityInput.value = 1;
            } else if (val > availableStock) {
                quantityInput.value = availableStock;
            }
            updateTotal();
        });

        allInputs.forEach(input => {
            input.addEventListener('input', () => {
                validateField(input);
                validateAndEnableSubmit();
            });
        });
    }
</script>

</body>
</html>
