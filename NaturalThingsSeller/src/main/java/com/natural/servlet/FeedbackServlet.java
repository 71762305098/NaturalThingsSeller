package com.natural.servlet;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.*;
import javax.xml.parsers.*;
import javax.xml.transform.*;
import javax.xml.transform.dom.DOMSource;
import javax.xml.transform.stream.StreamResult;
import org.w3c.dom.*;

@WebServlet("/feedback")
public class FeedbackServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        request.setCharacterEncoding("UTF-8");

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String product = request.getParameter("product");
        String rating = request.getParameter("rating");
        String comments = request.getParameter("comments");

        String xmlPath = getServletContext().getRealPath("/WEB-INF/feedback.xml");

        try {
            File xmlFile = new File(xmlPath);

            DocumentBuilderFactory factory = DocumentBuilderFactory.newInstance();
            DocumentBuilder builder = factory.newDocumentBuilder();
            Document doc;

            if (!xmlFile.exists()) {
                // Create new XML
                doc = builder.newDocument();
                Element root = doc.createElement("feedbacks");
                doc.appendChild(root);
            } else {
                doc = builder.parse(xmlFile);
            }

            // Append new feedback
            Element root = doc.getDocumentElement();
            Element feedback = doc.createElement("feedback");

            Element elName = doc.createElement("name");
            elName.setTextContent(name);
            feedback.appendChild(elName);

            Element elEmail = doc.createElement("email");
            elEmail.setTextContent(email);
            feedback.appendChild(elEmail);

            Element elProduct = doc.createElement("product");
            elProduct.setTextContent(product);
            feedback.appendChild(elProduct);

            Element elRating = doc.createElement("rating");
            elRating.setTextContent(rating);
            feedback.appendChild(elRating);

            Element elComments = doc.createElement("comments");
            elComments.setTextContent(comments != null ? comments : "");
            feedback.appendChild(elComments);

            root.appendChild(feedback);

            // Save XML
            TransformerFactory tf = TransformerFactory.newInstance();
            Transformer transformer = tf.newTransformer();
            transformer.setOutputProperty(OutputKeys.INDENT, "yes");
            transformer.transform(new DOMSource(doc), new StreamResult(xmlFile));

            response.sendRedirect("feedback_summary.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<p style='color:red;'>Error saving feedback: " + e.getMessage() + "</p>");
        }
    }
}
