<%@ page session="true" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<%
    String message = request.getParameter("message");
    String type = request.getParameter("type"); // e.g., success / danger
    String user = (String) session.getAttribute("user"); // optional user greeting
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Give Feedback</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    
    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <style>
        body {
            background-color: #f8f9fa;
        }
        .feedback-form {
            max-width: 600px;
            margin: 60px auto;
            padding: 30px;
            background: #ffffff;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }
        .feedback-form h2 {
            margin-bottom: 25px;
            color: #2c3e50;
        }
    </style>
</head>
<body>

<div class="container">
    <div class="feedback-form">
        <h2>Feedback Form</h2>

        <% if (user != null) { %>
            <p class="text-muted">Welcome, <%= user %>!</p>
        <% } %>

        <!-- Optional success/error message -->
        <% if (message != null) { %>
            <div class="alert alert-<%= (type != null ? type : "info") %> alert-dismissible fade show" role="alert">
                <%= message %>
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
        <% } %>

        <!-- Feedback form -->
        <form method="post" action="feedback"> <!-- Change to 'submit_feedback.php' for PHP backend -->
            <div class="mb-3">
                <label class="form-label">Name</label>
                <input name="name" class="form-control" required>
            </div>
            <div class="mb-3">
                <label class="form-label">Email</label>
                <input name="email" type="email" class="form-control" required>
            </div>
            <div class="mb-3">
                <label class="form-label">Product</label>
                <input name="product" class="form-control" required>
            </div>
            <div class="mb-3">
                <label class="form-label">Rating (1 to 5)</label>
                <input type="number" name="rating" min="1" max="5" class="form-control" required>
            </div>
            <div class="mb-3">
                <label class="form-label">Comments</label>
                <textarea name="comments" rows="4" class="form-control"></textarea>
            </div>
            <button type="submit" class="btn btn-success w-100">Submit Feedback</button>
        </form>
    </div>
</div>

<!-- Bootstrap JS (for alert close button) -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
