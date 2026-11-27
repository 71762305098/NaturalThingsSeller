<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="com.natural.model.Product" %>
<%@ page import="com.natural.dao.ProductDAO" %>
<%@ page session="true" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Your Cart</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
</head>
<body>
<div class="container mt-5">
    <h2>Your Cart</h2>
    <%
        List<Integer> cartIds = (List<Integer>) session.getAttribute("cart");
        double total = 0.0;
        if (cartIds != null && !cartIds.isEmpty()) {
            List<Product> cartProducts = new ArrayList<>();
            for (Integer id : cartIds) {
                Product p = ProductDAO.getProductById(id); // You need to implement this
                if (p != null) {
                    cartProducts.add(p);
                    total += p.getPrice();
                }
            }
    %>

    <table class="table table-bordered">
        <thead><tr><th>Product</th><th>Price</th></tr></thead>
        <tbody>
        <% for (Product p : cartProducts) { %>
        <tr>
            <td><%= p.getName() %></td>
            <td>$<%= String.format("%.2f", p.getPrice()) %></td>
        </tr>
        <% } %>
        </tbody>
    </table>

    <h4>Total: $<%= String.format("%.2f", total) %></h4>

    <form action="order" method="post">
        <button class="btn btn-primary">Place Order</button>
    </form>

    <% } else { %>
        <div class="alert alert-warning">Your cart is empty.</div>
    <% } %>
</div>
</body>
</html>
