<%@ page import="java.sql.*" %>
<%@ page import="javax.servlet.http.*" %>
<%@ page session="true" %>
<%@ page contentType="text/html;charset=UTF-8" %>

<html>
<head>
    <title>My Orders</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
</head>
<body>
<div class="container mt-5">
    <h2>My Orders</h2>
    <%
        Integer userId = (Integer) session.getAttribute("user_id");
        if(userId == null) {
            response.sendRedirect("login.jsp");
        } else {
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection conn = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/natural_things", "root", "bhoomika@2023"
                );
                PreparedStatement ps = conn.prepareStatement(
                    "SELECT * FROM orders WHERE user_id=? ORDER BY order_date DESC"
                );
                ps.setInt(1, userId);
                ResultSet rs = ps.executeQuery();
    %>
    <table class="table table-bordered mt-3">
        <thead>
            <tr>
                <th>Order ID</th>
                <th>Product</th>
                <th>Price</th>
                <th>Quantity</th>
                <th>Order Date</th>
            </tr>
        </thead>
        <tbody>
        <%
            boolean hasOrders = false;
            while(rs.next()) {
                hasOrders = true;
        %>
            <tr>
                <td><%= rs.getInt("id") %></td>
                <td><%= rs.getString("product_name") %></td>
                <td>$<%= rs.getDouble("price") %></td>
                <td><%= rs.getInt("quantity") %></td>
                <td><%= rs.getTimestamp("order_date") %></td>
            </tr>
        <%
            }
            if(!hasOrders) {
        %>
            <tr><td colspan="5" class="text-center text-muted">No orders found.</td></tr>
        <%
            }
            rs.close(); ps.close(); conn.close();
        } catch(Exception e) {
            out.println("<p style='color:red;'>Error loading orders: "+ e.getMessage() +"</p>");
        }
        }
    %>
        </tbody>
    </table>
    <a href="products" class="btn btn-primary mt-3">Continue Shopping</a>
</div>
</body>
</html>
