package com.natural.servlet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.*;
import javax.xml.transform.*;
import javax.xml.transform.stream.*;

@WebServlet("/feedback-search")
public class FeedbackSearchServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String product = request.getParameter("product"); // product to search
        String xmlPath = getServletContext().getRealPath("/WEB-INF/feedback.xml");
        String xslPath = getServletContext().getRealPath("/WEB-INF/feedback.xslt");

        response.setContentType("text/html;charset=UTF-8");

        try {
            TransformerFactory tf = TransformerFactory.newInstance();
            Transformer transformer = tf.newTransformer(new StreamSource(new File(xslPath)));

            // Pass search parameter to XSLT
            if(product != null && !product.isEmpty()) {
                transformer.setParameter("searchProduct", product);
            }

            transformer.transform(new StreamSource(new File(xmlPath)), new StreamResult(response.getWriter()));

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<p style='color:red;'>Error searching feedback: " + e.getMessage() + "</p>");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
