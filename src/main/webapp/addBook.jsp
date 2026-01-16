<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Book</title>
<link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">


</head>
<body>
<h2>Add Book</h2>
<form action="BookServlet" method="post">
    <input type="hidden" name="action" value="add">
    Title: <input type="text" name="title" required><br><br>
    Author: <input type="text" name="author" required><br><br>
    Category: <input type="text" name="category" required><br><br>
    Quantity: <input type="number" name="quantity" required><br><br>
    <input type="submit" value="Save">
</form>
<a href="viewBooks.jsp">Back</a>
</body>
</html>