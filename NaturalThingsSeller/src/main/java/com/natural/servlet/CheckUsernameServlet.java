package com.natural.servlet;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import com.natural.dao.UserDAO;

@WebServlet("/CheckUsernameServlet")
public class CheckUsernameServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");

        UserDAO userDAO = new UserDAO();
        boolean isAvailable = userDAO.isUsernameAvailable(username);

        response.setContentType("text/plain");
        response.getWriter().write(isAvailable ? "available" : "taken");
    }
}
