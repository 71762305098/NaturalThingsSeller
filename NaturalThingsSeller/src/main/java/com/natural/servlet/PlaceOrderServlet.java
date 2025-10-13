package com.natural.servlet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.List;

@WebServlet("/placeorder")
public class PlaceOrderServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @SuppressWarnings("unchecked")
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // Assuming you store user object in session, or change this to user_id accordingly
        Integer userId = (Integer) session.getAttribute("user_id");
        if (userId == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        Object cartObj = session.getAttribute("cart");
        if (!(cartObj instanceof List<?>)) {
            response.sendRedirect("cart.jsp?error=empty");
            return;
        }

        List<Integer> cart = (List<Integer>) cartObj;
        if (cart.isEmpty()) {
            response.sendRedirect("cart.jsp?error=empty");
            return;
        }

        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false);  // Start transaction

            String selectProductSQL = "SELECT name, price FROM products WHERE id = ?";
            String insertOrderSQL = "INSERT INTO orders (user_id, product_name, quantity, price, order_date) VALUES (?, ?, ?, ?, NOW())";

            try (PreparedStatement psSelect = conn.prepareStatement(selectProductSQL);
                 PreparedStatement psInsert = conn.prepareStatement(insertOrderSQL)) {

                for (Integer productId : cart) {
                    psSelect.setInt(1, productId);
                    try (ResultSet rs = psSelect.executeQuery()) {
                        if (rs.next()) {
                            String productName = rs.getString("name");
                            double price = rs.getDouble("price");

                            psInsert.setInt(1, userId);
                            psInsert.setString(2, productName);
                            psInsert.setInt(3, 1); // Assuming quantity is 1
                            psInsert.setDouble(4, price);
                            psInsert.addBatch();
                        }
                    }
                }

                psInsert.executeBatch();
                conn.commit(); // Commit transaction

                // Clear cart after successful order placement
                session.removeAttribute("cart");
            } catch (Exception e) {
                conn.rollback(); // Rollback on error
                throw e; // Re-throw to be caught by outer catch
            }

        } catch (Exception e) {
            e.printStackTrace();
            // Optionally: set error message and redirect to error page
            response.sendRedirect("cart.jsp?error=server");
            return;
        }

        response.sendRedirect("myorders.jsp");
    }
}
