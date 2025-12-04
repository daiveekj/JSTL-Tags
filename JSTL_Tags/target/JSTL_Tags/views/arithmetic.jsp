
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%
    double num1 = Double.parseDouble(request.getParameter("num1"));
    double num2 = Double.parseDouble(request.getParameter("num2"));
    String operation = request.getParameter("operation");

    double result = 0;
    if ("add".equals(operation)) {
        } else if ("mul".equals(operation)) {
        result = num1 * num2;
    } else if ("div".equals(operation)) {
        result = num1 / num2;
    }

    request.setAttribute("result", result);
%>

