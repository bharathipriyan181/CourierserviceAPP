<%@ page import="in.kce.wad.model.Parcel" %>
<%@ page import="in.kce.wad.dao.ParcelDAO" %>
<%@ page import="java.time.LocalDateTime" %>

<%
    String senderName = request.getParameter("senderName");
    String destination = request.getParameter("destination");

    double weight = Double.parseDouble(request.getParameter("weight"));
    double price = Double.parseDouble(request.getParameter("price"));

    Parcel parcel = new Parcel();

    parcel.setSenderName(senderName);
    parcel.setDestination(destination);
    parcel.setWeight(weight);
    parcel.setPrice(price);

    ParcelDAO dao = new ParcelDAO();
    boolean saved = dao.insertParcel(parcel);
%>

<!DOCTYPE html>
<html>
<head>
    <title>Parcel Status</title>
</head>
<body>

    <h2>
        <%= saved ? "Record Saved Successfully!" : "Record Saving Failed!" %>
    </h2>

    <a href="add.html">Add Another Parcel</a>
    <br><br>

    <a href="list.jsp">View All Parcels</a>

    <hr>

    <p>Register Number: 721225ITDA06</p>
    <p>Server Time: <%= LocalDateTime.now() %></p>

</body>
</html>