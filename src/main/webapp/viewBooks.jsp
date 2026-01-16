<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.*,com.library.dao.BookDAO,
                 com.library.model.Book,com.library.model.User" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Books</title>
<link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">
</head>

<body>
<jsp:include page="navbar.jsp" />


<%
    // Get logged-in user from session
    User u = (User) session.getAttribute("user");

    // Session protection
    if (u == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    boolean isAdmin = "ADMIN".equalsIgnoreCase(u.getRole());
%>

<h2>Books</h2>

<!-- Add Book only for ADMIN -->
<% if (isAdmin) { %>
    <a href="addBook.jsp">Add Book</a>
<% } %>

<br><br>

<table border="1" cellpadding="8">
<tr>
    <th>ID</th>
    <th>Title</th>
    <th>Author</th>
    <th>Category</th>
    <th>Qty</th>
    <th>Action</th>
</tr>

<%
    List<Book> list = BookDAO.getAllBooks();

    if (list == null || list.isEmpty()) {
%>
        <tr>
            <td colspan="6" align="center">No books available</td>
        </tr>
<%
    } else {
        for (Book b : list) {
%>
<tr>
    <td><%= b.getId() %></td>
    <td><%= b.getTitle() %></td>
    <td><%= b.getAuthor() %></td>
    <td><%= b.getCategory() %></td>
    <td><%= b.getQuantity() %></td>

    <td>
    <% if (isAdmin) { %>

        <!-- ADMIN ACTIONS -->
        <a href="editBook.jsp?id=<%= b.getId() %>">Edit</a>

        <form action="BookServlet" method="post" style="display:inline;">
            <input type="hidden" name="action" value="delete">
            <input type="hidden" name="id" value="<%= b.getId() %>">
            <input type="submit" value="Delete"
                   onclick="return confirm('Delete this book?');">
        </form>

    <% } else { %>

        <!-- USER ACTION -->
        <form action="IssueServlet" method="post" style="display:inline;">
            <input type="hidden" name="action" value="issue">
            <input type="hidden" name="bookId" value="<%= b.getId() %>">
            <input type="submit" value="Issue"
                   <%= b.getQuantity() == 0 ? "disabled" : "" %>>
        </form>

    <% } %>
    </td>
</tr>
<%
        }
    }
%>

</table>

<br>
<a href="LogoutServlet">Logout</a>

</body>
</html>
