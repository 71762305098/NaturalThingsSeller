package com.natural.servlet;

import com.natural.model.Product;
import com.natural.dao.ProductDAO;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.List;

@WebServlet("/order")
public class OrderServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession(false);

        if(session == null || session.getAttribute("user_id") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int userId = (Integer) session.getAttribute("user_id");
        List<Integer> cartIds = (List<Integer>) session.getAttribute("cart");

        if(cartIds == null || cartIds.isEmpty()) {
            response.sendRedirect("cart.jsp");
            return;
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/natural_things", "root", "bhoomika@2023"
            );

            String sql = "INSERT INTO orders (user_id, product_id, quantity, price, product_name) VALUES (?, ?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);

            for(Integer productId : cartIds) {
                Product p = ProductDAO.getProductById(productId);
                if(p != null) {
                    ps.setInt(1, userId);
                    ps.setInt(2, p.getId());
                    ps.setInt(3, 1); // default quantity = 1
                    ps.setDouble(4, p.getPrice());
                    ps.setString(5, p.getName());
                    ps.addBatch();
                }
            }

            ps.executeBatch();
            ps.close();
            conn.close();

            // Clear cart
            session.removeAttribute("cart");

            // Redirect to my orders page
            response.sendRedirect("my_orders.jsp");

        } catch(Exception e) {
            e.printStackTrace();
            response.getWriter().println("<p style='color:red;'>Error placing order: " + e.getMessage() + "</p>");
        }
    }
}
