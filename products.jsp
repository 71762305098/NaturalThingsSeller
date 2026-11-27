<%@ page import="java.util.List" %>
<%@ page import="com.natural.model.Product" %>  <%-- Your Product class full package --%>

<%@ page session="true" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <title>Products - Natural Things Seller App</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        .product-img {
            width: 80px;
            height: 80px;
            object-fit: cover;
            border-radius: 8px;
        }
    </style>
</head>
<body>
<div class="container mt-5">
    <h2 class="mb-4">Available Natural Products</h2>

    <%
        List<Product> products = (List<Product>) request.getAttribute("products");
        if (products != null && !products.isEmpty()) {
    %>

    <table class="table table-bordered table-striped table-hover align-middle">
        <thead class="table-success">
            <tr>
                <th>Image</th>
                <th>Name</th>
                <th>Price ($)</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
            <% for (Product p : products) { %>
            <tr>
                <td><img src="<%= p.getImageUrl() != null && !p.getImageUrl().isEmpty() ? p.getImageUrl() : "images/default-product.jpg" %>" alt="Product Image" class="product-img"></td>
                <td><%= p.getName() %></td>
                <td><%= String.format("%.2f", p.getPrice()) %></td>
                <td>
                    <a href="cart?add=<%= p.getId() %>" class="btn btn-sm btn-success">Add to Cart</a>
                </td>
            </tr>
            <% } %>
        </tbody>
    </table>

    <% } else { %>
        <div class="alert alert-warning text-center">No products available right now.</div>
    <% } %>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
