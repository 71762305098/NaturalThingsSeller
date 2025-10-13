package com.natural.servlet;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.List;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    @SuppressWarnings("unchecked")
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false); // false means don't create if it doesn't exist

        // Step 1: Basic login/cart check
        if (session == null || session.getAttribute("username") == null) {
            res.sendRedirect("login.jsp?message=Please+login+first");
            return;
        }

        List<Integer> cart = (List<Integer>) session.getAttribute("cart");
        String username = (String) session.getAttribute("username");

        if (cart == null || cart.isEmpty()) {
            res.sendRedirect("cart.jsp?error=Cart+is+empty");
            return;
        }

        // Step 2: Proceed to save order
        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false); // Start transaction

            String sql = "INSERT INTO orders (user_name, product_id, order_date) VALUES (?, ?, NOW())";
            try (PreparedStatement ps = conn.prepareStatement(sql)) {

                for (int productId : cart) {
                    ps.setString(1, username);
                    ps.setInt(2, productId);
                    ps.addBatch();
                }

                ps.executeBatch();  // Execute all at once
            }

            conn.commit();  // Commit transaction

            // Step 3: Clear cart and redirect
            session.removeAttribute("cart");
            res.sendRedirect("home.jsp?order=success");

        } catch (Exception e) {
            e.printStackTrace();  // Log for debugging

            // Attempt rollback if transaction failed
            try (Connection conn = DBConnection.getConnection()) {
                if (conn != null) conn.rollback();
            } catch (SQLException se) {
                se.printStackTrace();
            }

            res.sendRedirect("cart.jsp?error=Unable+to+process+your+order");
        }
    }
}
