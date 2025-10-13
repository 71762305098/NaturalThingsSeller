package com.natural.servlet;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
@WebServlet("/cart")
public class CartServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    @SuppressWarnings("unchecked")
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession();

        // Retrieve or initialize cart
        List<Integer> cart = (List<Integer>) session.getAttribute("cart");
        if (cart == null) {
            cart = new ArrayList<>();
        }

        // Add product to cart if parameter exists and not already in cart
        String addId = req.getParameter("add");
        if (addId != null) {
            try {
                int productId = Integer.parseInt(addId);
                if (!cart.contains(productId)) {
                    cart.add(productId);
                }
            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
        }

        // Update session cart attribute
        session.setAttribute("cart", cart);

        // Redirect to cart.jsp
        res.sendRedirect("cart.jsp");
    }
}
