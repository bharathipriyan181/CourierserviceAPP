
<%@ page import="java.util.Date" %>

<%!
    double calculateGST(double amount) {
        return amount * 0.05;
    }
%>

<%
    String item = request.getParameter("item");
    String priceText = request.getParameter("price");
    String quantityText = request.getParameter("quantity");

    boolean valid = true;
    String errorMessage = "";

    double price = 0;
    int quantity = 0;
    double amount = 0;
    double gst = 0;
    double discount = 0;
    double total = 0;

    if (item == null || priceText == null ||
        quantityText == null ||
        item.trim().isEmpty() ||
        priceText.trim().isEmpty() ||
        quantityText.trim().isEmpty()) {

        valid = false;
        errorMessage = "Please enter all parcel details.";

    } else {
        try {
            price = Double.parseDouble(priceText);
            quantity = Integer.parseInt(quantityText);

            if (!Double.isFinite(price) ||
                price < 0 || quantity <= 0) {

                valid = false;
                errorMessage = "Enter valid price and quantity.";

            } else {
                amount = price * quantity;
                gst = calculateGST(amount);

                if (amount > 500) {
                    discount = amount * 0.10;
                }

                total = amount + gst - discount;
            }

        } catch (NumberFormatException e) {
            valid = false;
            errorMessage = "Invalid numeric values.";
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Courier Bill Details</title>
</head>
<body>

<h2>Courier Service - Bill Details</h2>

<% if (valid) { %>

<table border="1" cellpadding="10">

    <tr>
        <th>Details</th>
        <th>Value</th>
    </tr>

    <tr>
        <td>Parcel Type</td>
        <td><%= item %></td>
    </tr>

    <tr>
        <td>Charge per Parcel</td>
        <td>Rs. <%= price %></td>
    </tr>

    <tr>
        <td>Quantity</td>
        <td><%= quantity %></td>
    </tr>

    <tr>
        <td>Amount</td>
        <td>Rs. <%= amount %></td>
    </tr>

    <tr>
        <td>GST (5%)</td>
        <td>Rs. <%= gst %></td>
    </tr>

    <tr>
        <td>Discount (10%)</td>
        <td>Rs. <%= discount %></td>
    </tr>

    <tr>
        <td><b>Total</b></td>
        <td><b>Rs. <%= total %></b></td>
    </tr>

</table>

<% } else { %>

<p style="color:red;"><%= errorMessage %></p>

<% } %>

<br>

<footer>
    Register Number: 721225ITDA06
    <br>
    Server Time: <%= new Date() %>
    <br>
    Client IP: <%= request.getRemoteAddr() %>
</footer>

<br>
<a href="bill.html">Book Another Parcel</a>

</body>
</html>
