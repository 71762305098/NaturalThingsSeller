<%@ page import="javax.xml.transform.*, javax.xml.transform.stream.*" %>
<%@ page import="java.io.*" %>
<%
    String xmlPath = application.getRealPath("/WEB-INF/feedback.xml");
    String xslPath = application.getRealPath("/WEB-INF/feedback.xslt");

    try {
        TransformerFactory tf = TransformerFactory.newInstance();
        Transformer transformer = tf.newTransformer(new StreamSource(new File(xslPath)));
        transformer.transform(new StreamSource(new File(xmlPath)), new StreamResult(out));
    } catch (Exception e) {
        out.println("<p style='color:red;'>Error displaying feedback: " + e.getMessage() + "</p>");
    }
%>
