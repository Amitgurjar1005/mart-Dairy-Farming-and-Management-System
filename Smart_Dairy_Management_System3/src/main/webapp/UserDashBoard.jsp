<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="image2.ModelController" %>
<%@ page import="image2.Product" %>
<%@ page import="java.util.List" %>
<%@ page import="java.sql.Blob" %>
<%@ page import="java.io.InputStream" %>
<%@ page import="java.util.Base64" %>

<%
    // This block remains the same - it fetches your product data.
    ModelController controller = new ModelController();
    List<Product> products = controller.TotalProduct();
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Samrt Dairy & Management System | The Peak of Purity & Taste</title>

<!-- Google Fonts for a premium feel -->
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700;900&family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">

<!-- Font Awesome for Icons -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<style>
    /* ==========================================================================
    V3 DESIGN SYSTEM (2025 AESTHETICS)
    ==========================================================================
    - Palette: Sophisticated, natural, and high-contrast.
    - Typography: Classic serif for impact, modern sans-serif for clarity.
    - Effects: Glassmorphism, subtle parallax, and scroll-driven animations.
    */
    :root {
        --color-background: #FDFCFB; /* A cleaner, brighter cream */
        --color-primary: #0A2E1E; /* Deeper, more confident green */
        --color-accent: #EAB308; /* A vibrant, rich gold */
        --color-text: #1a1a1a;
        --color-text-muted: #555;
        --shadow-subtle: 0 2px 10px rgba(0, 0, 0, 0.04);
        --shadow-interactive: 0 6px 20px rgba(0, 0, 0, 0.08);
        --font-display: 'Playfair Display', serif;
        --font-sans: 'Inter', sans-serif;
        --border-radius: 12px;
    }

    /* Base styles */
    *, *::before, *::after { box-sizing: border-box; }
    html { scroll-behavior: smooth; }
    body {
        margin: 0;
        font-family: var(--font-sans);
        background-color: var(--color-background);
        color: var(--color-text);
        line-height: 1.6;
        -webkit-font-smoothing: antialiased;
        overflow-x: hidden; /* Prevent horizontal scroll */
    }

    /* Scroll-Driven Animations: Elements fade-in as they appear */
    @keyframes appear {
        from { opacity: 0; transform: translateY(20px); }
        to { opacity: 1; transform: translateY(0); }
    }
    .reveal {
        animation: appear linear forwards;
        animation-timeline: view();
        animation-range-start: entry 10%;
        animation-range-end: cover 30%;
    }

    /* ==========================================================================
    HEADER (WITH GLASSMORPHISM ON SCROLL)
    ========================================================================== */
    .main-header {
        padding: 15px 5%;
        display: flex;
        justify-content: space-between;
        align-items: center;
        position: fixed; /* Changed to fixed */
        top: 0;
        left: 0;
        width: 100%;
        z-index: 1000;
        transition: all 0.3s ease-in-out;
    }
    .main-header.scrolled {
        background-color: rgba(255, 255, 255, 0.7);
        backdrop-filter: blur(10px);
        -webkit-backdrop-filter: blur(10px);
        box-shadow: var(--shadow-subtle);
        padding: 10px 5%;
    }
    .logo {
        font-family: var(--font-display);
        font-weight: 700;
        font-size: 26px;
        color: var(--color-primary);
        text-decoration: none;
    }
    .main-header.scrolled .logo { color: var(--color-primary); }
    .main-header:not(.scrolled) .logo { color: white; text-shadow: 1px 1px 5px rgba(0,0,0,0.4);}

    .main-nav a {
        text-decoration: none;
        margin-left: 35px;
        font-weight: 600;
        position: relative;
        padding-bottom: 8px;
        transition: color 0.3s ease;
    }
    .main-header:not(.scrolled) .main-nav a { color: white; }
    .main-header.scrolled .main-nav a { color: var(--color-primary); }

    .main-nav a::after {
        content: '';
        position: absolute;
        bottom: 0;
        left: 50%;
        transform: translateX(-50%);
        width: 0;
        height: 2px;
        background-color: var(--color-accent);
        transition: width 0.4s cubic-bezier(0.23, 1, 0.32, 1);
    }
    .main-nav a:hover::after { width: 100%; }
    
    /* ==========================================================================
    HERO SECTION (IMPACTFUL & IMMERSIVE)
    ========================================================================== */
    .hero {
        height: 100vh;
        position: relative;
        display: flex;
        align-items: center;
        justify-content: center;
        text-align: center;
        color: white;
        padding: 0 20px;
        overflow: hidden;
    }
    .hero-background {
        position: absolute;
        top: 0; left: 0; width: 100%; height: 100%;
        background-image: linear-gradient(rgba(10, 46, 30, 0.6), rgba(10, 46, 30, 0.6)), url('https://images.unsplash.com/photo-1620189507195-68309c04c4d5?q=80&w=2070&auto=format&fit=crop');
        background-size: cover;
        background-position: center;
        animation: zoomIn 15s infinite alternate;
    }
    @keyframes zoomIn {
        from { transform: scale(1); }
        to { transform: scale(1.1); }
    }

    .hero-content {
        z-index: 2;
        max-width: 900px;
        animation: fadeIn 1.5s 0.5s ease-out forwards;
        opacity:0;
    }
    @keyframes fadeIn { to { opacity: 1; }}

    .hero h1 {
        font-family: var(--font-display);
        font-size: clamp(3rem, 6vw, 5.5rem);
        margin: 0 0 15px 0;
        text-shadow: 2px 2px 15px rgba(0,0,0,0.5);
        font-weight: 900;
        letter-spacing: 1px;
    }
    .hero p {
        font-size: clamp(1.1rem, 2.5vw, 1.3rem);
        font-weight: 300;
        max-width: 700px;
        margin: 0 auto 40px;
    }
    .cta-button {
        background-color: var(--color-accent);
        color: var(--color-primary);
        padding: 18px 45px;
        border-radius: 50px;
        text-decoration: none;
        font-weight: 700;
        transition: all 0.3s ease;
        box-shadow: 0 4px 25px rgba(234, 179, 8, 0.4);
        font-size: 1.1rem;
    }
    .cta-button:hover {
        transform: translateY(-5px) scale(1.05);
        box-shadow: 0 8px 35px rgba(234, 179, 8, 0.5);
    }

    /* ==========================================================================
    NEW SECTION: BRAND PROMISE
    ========================================================================== */
    .section {
        padding: 100px 5%;
        max-width: 1300px;
        margin: 0 auto;
    }
    .brand-promise {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
        gap: 40px;
        text-align: center;
    }
    .promise-item { background: #fff; padding: 40px; border-radius: var(--border-radius); box-shadow: var(--shadow-subtle); transition: all 0.3s ease; }
    .promise-item:hover { transform: translateY(-10px); box-shadow: var(--shadow-interactive); }
    .promise-item i { font-size: 2.5rem; color: var(--color-accent); margin-bottom: 20px; }
    .promise-item h3 { font-family: var(--font-display); font-size: 1.5rem; margin: 0 0 10px 0; }
    .promise-item p { color: var(--color-text-muted); margin: 0; }
    
    /* ==========================================================================
    PRODUCT SECTION & CARDS
    ========================================================================== */
    .section-heading {
        text-align: center;
        margin-bottom: 60px;
    }
    .section-heading h2 {
        font-family: var(--font-display);
        font-size: clamp(2.2rem, 5vw, 3rem);
        color: var(--color-primary);
        margin: 0;
    }
    .section-heading p {
        font-size: 1.15rem;
        color: var(--color-text-muted);
        max-width: 700px;
        margin: 10px auto 0;
    }

    .product-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(320px, 1fr));
        gap: 50px;
    }
    .product-card {
        background: #fff;
        border-radius: var(--border-radius);
        box-shadow: var(--shadow-subtle);
        overflow: hidden;
        transition: transform 0.4s ease, box-shadow 0.4s ease;
        display: flex; flex-direction: column;
        position: relative;
    }
    .product-card:hover { transform: translateY(-12px); box-shadow: var(--shadow-interactive); }

    .product-image-wrapper {
        height: 250px;
        overflow: hidden;
    }
    .product-image-wrapper img {
        width: 100%; height: 100%; object-fit: cover;
        transition: transform 0.6s cubic-bezier(0.165, 0.84, 0.44, 1);
    }
    .product-card:hover .product-image-wrapper img { transform: scale(1.1); }
    
    .product-info { padding: 30px; text-align: left; flex-grow: 1; display: flex; flex-direction: column; }
    .product-info h3 { font-family: var(--font-display); font-size: 1.6rem; margin: 0 0 5px 0; }
    .product-company { color: var(--color-text-muted); font-weight: 500; margin-bottom: 15px; font-size: 0.9rem;}
    .product-description { color: var(--color-text-muted); margin-bottom: 20px; flex-grow: 1; font-size: 0.95rem; }
    .product-price { font-size: 1.8rem; font-weight: 700; color: var(--color-primary); }
    .product-price span { font-size: 1rem; font-weight: 400; color: #999; }

    .product-card-footer { display: flex; justify-content: space-between; align-items: center; padding: 0 30px 30px; }
    .product-button {
        background-color: var(--color-primary);
        color: #fff; padding: 12px 25px; border-radius: 8px;
        text-decoration: none; font-weight: 600;
        transition: background-color 0.3s ease;
    }
    .product-button:hover { background-color: #000; }
    
    /* ==========================================================================
    NEW SECTION: TESTIMONIALS
    ========================================================================== */
    .testimonials { background: #fff; }
    .testimonial-card {
        padding: 40px;
        text-align: center;
        max-width: 750px;
        margin: 0 auto;
    }
    .testimonial-text {
        font-family: var(--font-display);
        font-size: 1.5rem;
        font-style: italic;
        color: var(--color-text-muted);
        line-height: 1.5;
    }
    .testimonial-author {
        margin-top: 25px;
        font-weight: 600;
        color: var(--color-primary);
    }
    .testimonial-author span {
        display: block;
        font-weight: 400;
        color: #999;
        font-size: 0.9rem;
    }

    /* ==========================================================================
    FOOTER
    ========================================================================== */
    .main-footer {
        background-color: var(--color-primary);
        color: rgba(255, 255, 255, 0.7);
        padding: 80px 5% 30px;
    }
    .footer-grid {
        display: grid;
        grid-template-columns: 2fr 1fr 1fr 2fr;
        gap: 50px;
        margin-bottom: 60px;
        text-align: left;
    }
    .footer-col h4 { font-family: var(--font-display); font-size: 1.3rem; color: #fff; margin-bottom: 20px; }
    .footer-col p, .footer-col a { color: rgba(255, 255, 255, 0.7); text-decoration: none; display:block; margin-bottom:10px; transition: color 0.3s;}
    .footer-col a:hover { color: #fff; }
    
    .newsletter-form input {
        width: 100%;
        padding: 12px;
        background: rgba(255,255,255,0.1);
        border: 1px solid rgba(255,255,255,0.2);
        border-radius: 8px;
        color: white;
        margin-bottom: 10px;
    }
    .newsletter-form button {
        width: 100%; padding: 12px; background: var(--color-accent);
        border: none; border-radius: 8px; color: var(--color-primary);
        font-weight: 700; cursor: pointer;
    }
    .copyright {
        text-align: center;
        padding-top: 30px;
        border-top: 1px solid rgba(255, 255, 255, 0.1);
        font-size: 0.9rem;
    }

    /* ==========================================================================
    RESPONSIVENESS
    ========================================================================== */
    @media (max-width: 900px) {
        .footer-grid { grid-template-columns: 1fr 1fr; }
    }
    @media (max-width: 768px) {
        .main-header { flex-direction: column; padding: 20px; }
        .main-nav { margin-top: 15px; }
        .main-nav a { margin: 0 10px; }
        .hero { height: 80vh; }
        .footer-grid { grid-template-columns: 1fr; }
    }

</style>
</head>
<body>

<header class="main-header" id="mainHeader">
    <a href="#" class="logo">Samrt Dairy</a>
    <nav class="main-nav">
      
        <a href="Operator.jsp">Operator Hub</a>
        <a href="Home.jsp"> Operator/Customer Sign In</a>
        <a href="chatbot.jsp">Chatboat 24*7</a>
    </nav>
</header>

<div class="hero">
    <div class="hero-background"></div>
    <div class="hero-content">
        <h1>The Art of Dairy, Perfected.</h1>
        <p>Discover a world of unparalleled freshness and flavor. Our promise is pure, simple, and delivered to your door.</p>
        <a href="#products" class="cta-button">Explore Our Collection</a>
    </div>
</div>

<!-- BRAND PROMISE SECTION -->
<section class="section">
    <div class="brand-promise">
        <div class="promise-item reveal">
            <i class="fa-solid fa-leaf"></i>
            <h3>100% Farm Fresh</h3>
            <p>Sourced directly from local farms, ensuring peak freshness and quality.</p>
        </div>
        <div class="promise-item reveal">
            <i class="fa-solid fa-award"></i>
            <h3>Artisanal Quality</h3>
            <p>Crafted in small batches with traditional methods for exceptional taste.</p>
        </div>
        <div class="promise-item reveal">
            <i class="fa-solid fa-truck-fast"></i>
            <h3>Ethical & Fast Delivery</h3>
            <p>From our dairy to your doorstep, handled with care and delivered swiftly.</p>
        </div>
    </div>
</section>

<!-- MAIN CONTENT - PRODUCT DISPLAY -->
<main id="products" class="section">
    <div class="section-heading reveal">
        <h2>Our Curated Selection</h2>
        <p>Each product is a celebration of purity and dedication. Experience the richness in every drop, slice, and spoonful.</p>
    </div>

    <div class="product-grid">
    <%
        if (products != null && !products.isEmpty()) {
            for(Product p : products) {
                String productImageBase64 = "";
                try {
                    if(p.getStage1()!= null) {
                        Blob imgBlob = p.getStage1();
                        if(imgBlob.length() > 0) {
                            InputStream in = imgBlob.getBinaryStream();
                            byte[] imgBytes = in.readAllBytes();
                            productImageBase64 = Base64.getEncoder().encodeToString(imgBytes);
                        }
                    }
                } catch(Exception e) {
                    System.err.println("Error processing image for product: " + p.getProductName() + " - " + e.getMessage());
                    productImageBase64 = "";
                }
    %>
        <!-- Product Card -->
        <div class="product-card reveal">
            <div class="product-image-wrapper">
                <img src="<%= !productImageBase64.isEmpty() ? "data:image/jpeg;base64," + productImageBase64 : "https://placehold.co/600x400/FDFCFB/0A2E1E?text=Samrt+Dairy" %>" alt="Image of <%= p.getProductName() %>" />
            </div>
            <div class="product-info">
                <h3><%= p.getProductName() %></h3>
                <p class="product-company">By <%= p.getProductCompany() %></p>
                <p class="product-description">
                    <%= p.getDescription().length() > 80 ? p.getDescription().substring(0, 80) + "..." : p.getDescription() %>
                </p>
            </div>
             <div class="product-card-footer">
                <p class="product-price"><i class="fas fa-rupee-sign"></i> <%= p.getUnitPrice() %></p>
                <a href="productdetail.jsp?productid=<%= p.getProductid() %>&operatorid=<%= p.getUnique()%>" class="product-button">
                    View Details
                </a>
            </div>
        </div>
    <%
            }
        } else {
    %>
        <p class="reveal">Our artisans are hard at work. Please check back soon for our fresh selection!</p>
    <%
        }
    %>
    </div>
</main>

<!-- TESTIMONIAL SECTION -->
<section class="section testimonials">
    <div class="testimonial-card reveal">
        <p class="testimonial-text">"The quality from Samrt Dairy is simply unmatched. You can taste the freshness and care in every single product. My family won't have anything else now!"</p>
        <p class="testimonial-author">Priya Sharma <span>- Loyal Customer, Bhopal</span></p>
    </div>
</section>

<!-- FOOTER -->
<footer class="main-footer">
    <div class="footer-grid">
        <div class="footer-col">
            <h4>About Samrt Dairy</h4>
            <p>We are dedicated to bringing you the finest, freshest, and most flavorful dairy products, sourced responsibly and crafted with passion.</p>
        </div>
        <div class="footer-col">
            <h4>Quick Links</h4>
            <a href="#">Our Story</a>
            <a href="#">Contact Us</a>
            <a href="#">FAQs</a>
        </div>
        <div class="footer-col">
            <h4>Shop</h4>
            <a href="#">Milk & Creams</a>
            <a href="#">Cheeses</a>
            <a href="#">Yogurts</a>
        </div>
        <div class="footer-col">
            <h4>Join Our Newsletter</h4>
            <p>Get exclusive offers and updates on new products.</p>
            <form class="newsletter-form">
                <input type="email" placeholder="your.email@example.com">
                <button type="submit">Subscribe</button>
            </form>
        </div>
    </div>
    <div class="copyright">
        &copy; 2025 Samrt Dairy and Management System | All Rights Reserved.
    </div>
</footer>

<script>
    // JavaScript for Header Scroll Effect
    const header = document.getElementById('mainHeader');
    window.addEventListener('scroll', () => {
        if (window.scrollY > 50) {
            header.classList.add('scrolled');
        } else {
            header.classList.remove('scrolled');
        }
    });
</script>

</body>
</html>

