
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<html>
<head>
    <title>Student Mark Sheet Result</title>
</head>
<body>

<h2>Student Mark Sheet Result</h2>

<p>Student Name:
    <b><c:out value="${param.studentName}"/></b>
</p>

<c:set var="total" value="0"/>

<table border="1" cellpadding="10">
    <tr>
        <th>Subject</th>
        <th>Marks</th>
        <th>Status</th>
    </tr>

    <c:forEach var="mark" items="${paramValues.marks}" varStatus="status">

        <c:set var="total" value="${total + mark}"/>

        <tr>
            <td>Subject ${status.count}</td>
            <td><c:out value="${mark}"/></td>
            <td>
                <c:if test="${mark >= 50}">
                    Pass
                </c:if>

                <c:if test="${mark < 50}">
                    Fail
                </c:if>
            </td>
        </tr>

    </c:forEach>
</table>

<c:set var="average" value="${total / 3}"/>

<h3>Total: <c:out value="${total}"/></h3>

<h3>Average: <c:out value="${average}"/></h3>

<h3>Grade:
    <c:choose>
        <c:when test="${average >= 85}">A</c:when>
        <c:when test="${average >= 70}">B</c:when>
        <c:when test="${average >= 50}">C</c:when>
        <c:otherwise>F</c:otherwise>
    </c:choose>
</h3>

<hr>

<footer>
    Register Number: 721225ITDA06
    <br>
    Server Time: <%= java.time.LocalDateTime.now() %>
</footer>

</body>
</html>
