<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.library.dao.BookDAO,com.library.model.Book" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Book</title>
<link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">

</head>
<body>

<%
    int id = Integer.parseInt(request.getParameter("id"));
    Book b = BookDAO.getBookById(id);
%>

<h2>Edit Book</h2>

<form action="BookServlet" method="post">
    <input type="hidden" name="action" value="update">
    <input type="hidden" name="id" value="<%=b.getId()%>">

    Title:
    <input type="text" name="title" value="<%=b.getTitle()%>" required><br><br>

    Author:
    <input type="text" name="author" value="<%=b.getAuthor()%>" required><br><br>

    Category:
    <input type="text" name="category" value="<%=b.getCategory()%>" required><br><br>

    Quantity:
    <input type="number" name="quantity" value="<%=b.getQuantity()%>" required><br><br>

    <input type="submit" value="Update Book">
</form>

<br>
<a href="viewBooks.jsp">Back</a>

</body>
</html>
