<%@ page import="java.util.List" %>
<%@ page import="in.kce.wad.model.Parcel" %>
<%@ page import="in.kce.wad.dao.ParcelDAO" %>
<%@ page import="java.time.LocalDateTime" %>

<%
    ParcelDAO dao = new ParcelDAO();
    List<Parcel> parcels = dao.getAllParcels();
%>

<!DOCTYPE html>
<html>
<head>
    <title>All Parcels</title>
</head>
<body>

    <h2>Courier Service - Parcel Records</h2>

    <table border="1" cellpadding="10">
        <tr>
            <th>ID</th>
            <th>Sender Name</th>
            <th>Destination</th>
            <th>Weight (kg)</th>
            <th>Price (₹)</th>
        </tr>

        <% for (Parcel p : parcels) { %>
        <tr>
            <td><%= p.getId() %></td>
            <td><%= p.getSenderName() %></td>
            <td><%= p.getDestination() %></td>
            <td><%= p.getWeight() %></td>
            <td><%= p.getPrice() %></td>
        </tr>
        <% } %>

    </table>

    <br>
    <a href="add.html">Add New Parcel</a>

    <hr>

    <p>Register Number: 721225ITDA06</p>
    <p>Server Time: <%= LocalDateTime.now() %></p>

</body>
</html>