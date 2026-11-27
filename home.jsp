<%@ page session="true" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<%
    String user = (String) session.getAttribute("username");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Dashboard - Natural Things Seller App</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background-color: #f8f9fa;
        }
        .dashboard {
            max-width: 600px;
            margin: 100px auto;
            padding: 40px;
            background: #ffffff;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            text-align: center;
        }
        .dashboard h2 {
            margin-bottom: 30px;
            color: #2c3e50;
        }
        .dashboard .btn {
            margin: 10px;
        }
    </style>
</head>
<body>

<div class="dashboard">
    <h2>Welcome, <%= user %>!</h2>

    <a href="products" class="btn btn-success">Shop Products</a>
    <a href="cart.jsp" class="btn btn-outline-success">View Cart</a>
    <a href="logout.jsp" class="btn btn-danger">Logout</a>
</div>

<!-- Bootstrap JS (optional) -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
