<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<%String uname = request.getParameter("uname");
      String pwd = request.getParameter("pwd");

%>
	<core:if test="${uname == 'daiveek' && pwd == 'daiveek'}">
	<h1>Authentication successful</h1>
	<%response.sendRedirect("success.jsp?uname" +uname); %>
	</core:if>
		<core:if test="${uname != 'daiveek' && pwd != 'daiveek'}">
		<h1> Invalid credential</h1></core:if>
</body>
</html>