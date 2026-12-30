
<%@ page import="java.util.Date" %>

<!DOCTYPE html>
<html>
<head>
    <title>Courier Service Home</title>
</head>
<body>

    <h2>Courier Service - Customer Home</h2>

    <p><b>Option used: Session</b></p>

    <%
        if (session.getAttribute("username") != null) {
    %>

        <h3>Welcome, ${sessionScope.username}!</h3>

        <p>
            Your preferred delivery type:
            <b>${sessionScope.deliveryType}</b>
            
            
        </p>
        
        <br><br>
			<a href="logout.jsp">Logout</a>

    <%
        } else {
    %>

        <h3>Hello, Guest!</h3>

        <p>Please log in to view your details.</p>

        <a href="login.html">Login Here</a>

    <%
        }
    %>

    <hr>

    <footer>
        Register Number: 721225ITDA06
        <br>
        Server Time: <%= new Date() %>
    </footer>

</body>
</html>
