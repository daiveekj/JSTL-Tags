<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<c:set var="name" value="daiveek"></c:set>
<c:out value=${name}></c:out>
<core:if test="${name == 'daiveek'} "></core:if>
<h1> Name is daiveek</h1>
</body> 
</html>