
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Arithmetic Result</title>
</head>
<body>
    <h2>Calculation Result</h2>
    <c:if test="${not empty param.num1 and not empty param.num2}">
        <c:set var="num1" value="${param.num1}" />
        <c:set var="num2" value="${param.num2}" />
        <c:choose>
            <c:when test="${param.operation == 'add'}">
                Result: ${num1 + num2}
            </c:when>
            <c:when test="${param.operation == 'sub'}">
                Result: ${num1 - num2}
            </c:when>
            <c:when test="${param.operation == 'mul'}">
                Result: ${num1 * num2}
            </c:when>
            <c:when test="${param.operation == 'div'}">
                Result: ${num1 / num2}
            </c:when>
        </c:choose>
    </c:if>
</body>
</html>
