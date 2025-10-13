package com.natural.servlet;

import com.natural.model.Product;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/products")
public class ProductsServlet extends HttpServlet {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Product> products = new ArrayList<>();

        try (Connection conn = com.natural.servlet.DBConnection.getConnection()) {
            String sql = "SELECT id, name, price, image_url FROM products";
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                int id = rs.getInt("id");
                String name = rs.getString("name");
                double price = rs.getDouble("price");
                String imageUrl = rs.getString("image_url");
                if (imageUrl == null || imageUrl.isEmpty()) {
                    imageUrl = "images/default-product.jpg";
                }
                products.add(new Product(id, name, price, imageUrl));
            }

        } catch (SQLException e) {
            e.printStackTrace();
            // Optionally set error message attribute
        }

        request.setAttribute("products", products);
        request.getRequestDispatcher("products.jsp").forward(request, response);
    }
}
