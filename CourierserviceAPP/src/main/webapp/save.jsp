
<%@ page import="java.util.Date" %>

<%
    String username = request.getParameter("username");
    String deliveryType = request.getParameter("deliveryType");

    if (username != null && deliveryType != null &&
        !username.trim().isEmpty() &&
        !deliveryType.trim().isEmpty()) {

        session.setAttribute("username", username);
        session.setAttribute("deliveryType", deliveryType);
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Courier Service - Saved</title>
</head>
<body>

    <h2>Courier Service</h2>

    <h3>Details Saved Successfully!</h3>

    <p>Your session information has been saved.</p>

    <a href="home.jsp">Go to Home Page</a>

    <br><br>

    <footer>
        Register Number: 721225ITDA06
        <br>
        Server Time: <%= new Date() %>
    </footer>

</body>
</html>
