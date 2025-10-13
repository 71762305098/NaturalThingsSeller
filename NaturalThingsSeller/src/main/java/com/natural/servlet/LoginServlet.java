package com.natural.servlet;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.*;
import java.sql.*;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String email = request.getParameter("email");
		String pass = request.getParameter("password");

		try {
			Connection conn = DBConnection.getConnection();
			PreparedStatement ps = conn.prepareStatement(
				"SELECT id, name FROM users WHERE email = ? AND password = ?"
			);
			ps.setString(1, email);
			ps.setString(2, pass); // In production, hash this!

			ResultSet rs = ps.executeQuery();

			if (rs.next()) {
				// ✅ Store both name and id in session
				HttpSession session = request.getSession();
				session.setAttribute("user", rs.getString("name"));  // for display
				session.setAttribute("user_id", rs.getInt("id"));    // for queries

				// ✅ Redirect to index.jsp after login
				response.sendRedirect("index.jsp");
			} else {
				// Invalid login: redirect with error flag
				response.sendRedirect("login.jsp?error=true");
			}

			rs.close();
			ps.close();
			conn.close();

		} catch (Exception e) {
			e.printStackTrace();
			// Optional: redirect to error page or show error message
		}
	}
}
