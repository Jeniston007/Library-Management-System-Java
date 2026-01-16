<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.library.model.User,com.library.dao.BookDAO,com.library.model.Book" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Issue Book</title>
<link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">

</head>
<body>

<%
    // Session validation
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // Get book ID from URL
    int bookId = Integer.parseInt(request.getParameter("id"));
    Book book = BookDAO.getBookById(bookId);

    if (book == null || book.getQuantity() == 0) {
%>
        <p style="color:red;">Book not available</p>
        <a href="viewBooks.jsp">Back</a>
<%
        return;
    }
%>

<h2>Issue Book</h2>

<table border="1" cellpadding="8">
<tr><th>Title</th><td><%= book.getTitle() %></td></tr>
<tr><th>Author</th><td><%= book.getAuthor() %></td></tr>
<tr><th>Category</th><td><%= book.getCategory() %></td></tr>
<tr><th>Available Qty</th><td><%= book.getQuantity() %></td></tr>
</table>

<br>

<form action="IssueServlet" method="post">
    <input type="hidden" name="action" value="issue">
    <input type="hidden" name="bookId" value="<%= book.getId() %>">

    <input type="submit" value="Confirm Issue">
</form>

<br>
<a href="viewBooks.jsp">Cancel</a>

</body>
</html>
