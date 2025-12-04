
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>Arithmetic Operations</title>
</head>
<body>
    <h2>Select an Operation</h2>
    arithmetic.jsp
        <input type="number" name="num1" placeholder="Enter first number" required>
        <input type="number" name="num2" placeholder="Enter second number" required><br><br>

        <input type="radio" name="operation" value="add" checked> Addition
        <input type="radio" name="operation" value="sub"> Subtraction
        <input type="radio" name="operation" value="mul"> Multiplication
        <input type="radio" name="operation" value="div"> Division<br><br>

        <input type="submit" value="Calculate">
   <html>
