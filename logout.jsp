<%@ page session="true" contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%
    // Invalidate the session to logout the user
    session.invalidate();

    // Redirect to home page (index.jsp)
    response.sendRedirect("index.jsp");
%>
