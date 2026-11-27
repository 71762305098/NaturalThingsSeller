<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.*, com.natural.model.Order" %>
<%@ page session="true" %>

<%
    String user = (String) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<Order> orders = (List<Order>) request.getAttribute("orders");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Orders - Natural Things</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <style>
        body {
            background-color: #f8f9fa;
            font-family: 'Inter', sans-serif;
        }
        .container {
            margin-top: 50px;
        }
        .table thead {
            background-color: #2e7d32;
            color: white;
        }
        .no-orders {
            margin-top: 50px;
            text-align: center;
            color: #666;
        }
    </style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-success">
    <div class="container">
        <a class="navbar-brand" href="index.jsp">🌿 Natural Things</a>
        <div class="ms-auto">
            <span class="navbar-text text-white me-3">Welcome, <%= user %></span>
            <a href="logout.jsp" class="btn btn-outline-light">Logout</a>
        </div>
    </div>
</nav>

<div class="container">
    <h2 class="mb-4 text-center">🛒 My Orders</h2>

    <%
        if (orders == null || orders.isEmpty()) {
    %>
        <div class="no-orders">
            <h5>You haven't placed any orders yet.</h5>
            <a href="products" class="btn btn-success mt-3">Start Shopping</a>
        </div>
    <%
        } else {
    %>
        <table class="table table-bordered table-hover">
            <thead>
                <tr>
                    <th>#</th>
                    <th>Product</th>
                    <th>Qty</th>
                    <th>Price ($)</th>
                    <th>Total ($)</th>
                    <th>Order Date</th>
                </tr>
            </thead>
            <tbody>
                <%
                    int i = 1;
                    for (Order o : orders) {
                        double total = o.getQuantity() * o.getPrice();
                %>
                <tr>
                    <td><%= i++ %></td>
                    <td><%= o.getProductName() %></td>
                    <td><%= o.getQuantity() %></td>
                    <td><%= String.format("%.2f", o.getPrice()) %></td>
                    <td><%= String.format("%.2f", total) %></td>
                    <td><%= o.getOrderDate() %></td>
                </tr>
                <%
                    }
                %>
            </tbody>
        </table>
    <%
        }
    %>
</div>

</body>
</html>
