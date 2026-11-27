<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page session="true" %>
<%
    String user = (String) session.getAttribute("user");
    Integer userId = (Integer) session.getAttribute("user_id");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>Natural Things Seller</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!-- Bootstrap 5 -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap" rel="stylesheet">

    <style>
        body {
            font-family: 'Inter', sans-serif;
            background-color: #f8f9fa;
            color: #333;
        }
        .navbar {
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.05);
        }
        .navbar-brand {
            font-weight: 700;
            font-size: 1.5rem;
        }
        .hero {
            position: relative;
            background: url("images/nature-bg.jpg") center center/cover no-repeat;
            height: 80vh;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            color: white;
        }
        .hero::before {
            content: "";
            position: absolute;
            inset: 0;
            background-color: rgba(0, 0, 0, 0.4);
            z-index: 1;
        }
        .hero-content {
            position: relative;
            z-index: 2;
        }
        .info-section {
            padding: 60px 0;
        }
        .info-box {
            background-color: #ffffff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.05);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        .info-box:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
        }
        .footer {
            background-color: #2e7d32;
            color: white;
            padding: 20px 0;
            text-align: center;
            margin-top: 60px;
        }
        .btn-outline-light:hover {
            background-color: white;
            color: #2e7d32;
        }
    </style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-success">
    <div class="container">
        <a class="navbar-brand" href="index.jsp">🌿 Natural Things</a>
        <div class="ms-auto">
            <% if (user != null) { %>
                <span class="text-white me-3">Welcome, <%= user %>!</span>
                <a class="btn btn-outline-light me-2" href="my_orders.jsp">My Orders</a>
                <a class="btn btn-outline-light me-2" href="feedback.jsp">Feedback</a>
                <a class="btn btn-light" href="logout.jsp">Logout</a>
            <% } else { %>
                <a class="btn btn-outline-light me-2" href="login.jsp">Login</a>
                <a class="btn btn-light" href="register.jsp">Register</a>
            <% } %>
        </div>
    </div>
</nav>

<!-- Hero Section -->
<section class="hero">
    <div class="container hero-content">
        <h1>Live Naturally. Shop Pure.</h1>
        <p>Handmade, organic, and sustainable products made with care.</p>
        <a href="products.jsp" class="btn btn-light">🌿 Explore Products</a>
    </div>
</section>

<!-- Info Section -->
<section class="info-section">
    <div class="container">
        <h3 class="text-center fw-bold mb-5">Why Choose Us?</h3>
        <div class="row g-4">
            <div class="col-md-4">
                <div class="info-box text-center">
                    <h5>🌱 100% Natural</h5>
                    <p>No chemicals, no additives. Just nature’s purest offerings.</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="info-box text-center">
                    <h5>♻️ Eco-Friendly</h5>
                    <p>Sustainable materials, compostable packaging, planet-friendly choices.</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="info-box text-center">
                    <h5>✅ Trusted Sellers</h5>
                    <p>Carefully selected products from certified organic farms and artisans.</p>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- My Orders Section -->
<% if (userId != null) { %>
<section class="container mt-5">
    <h4 class="mb-4">🛒 My Orders</h4>
    <%
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        boolean hasOrders = false;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/YOUR_DB",
                "root",
                "bhoomika@2023"
            );

            ps = conn.prepareStatement("SELECT * FROM orders WHERE user_id = ?");
            ps.setInt(1, userId);
            rs = ps.executeQuery();
    %>
    <table class="table table-bordered">
        <thead class="table-light">
            <tr>
                <th>Order ID</th>
                <th>Product</th>
                <th>Qty</th>
                <th>Date</th>
            </tr>
        </thead>
        <tbody>
            <%
                while (rs.next()) {
                    hasOrders = true;
            %>
            <tr>
                <td><%= rs.getInt("id") %></td>
                <td><%= rs.getString("product_name") %></td>
                <td><%= rs.getInt("quantity") %></td>
                <td><%= rs.getDate("order_date") %></td>
            </tr>
            <%
                }
                if (!hasOrders) {
            %>
            <tr>
                <td colspan="4" class="text-center text-muted">No orders found.</td>
            </tr>
            <% } %>
        </tbody>
    </table>
    <%
        } catch (Exception e) {
            out.println("<p class='text-danger'>⚠️ Error loading orders. Please try again later.</p>");
            e.printStackTrace();
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception ignored) {}
            try { if (ps != null) ps.close(); } catch (Exception ignored) {}
            try { if (conn != null) conn.close(); } catch (Exception ignored) {}
        }
    %>
</section>
<% } %>

<!-- Feedback CTA -->
<section class="container text-center my-5">
    <h3 class="fw-bold">We Value Your Feedback 🌿</h3>
    <p class="text-muted">Help us improve by sharing your experience.</p>
    <a href="feedback.php" class="btn btn-success">Give Feedback</a>
</section>

<!-- Footer -->
<footer class="footer">
    <div class="container">
        <p class="mb-0">&copy; 2025 Natural Things Seller. All rights reserved.</p>
    </div>
</footer>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
