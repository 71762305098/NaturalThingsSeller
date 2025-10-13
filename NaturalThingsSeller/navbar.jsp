<%
    String user = (String) session.getAttribute("user");
%>
<% if (user != null) { %>
    <a class="btn btn-outline-light me-2" href="myorders">My Orders</a>
<% } %>
