<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
 <%@ page import="java.util.*,com.library.dao.IssueDAO,com.library.model.*,com.library.dao.BookDAO" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">

</head>
<body>

<%
User user = (User) session.getAttribute("user");
List<IssuedBook> list = IssueDAO.getUserIssuedBooks(user.getId());
%>

<h2>My Issued Books</h2>

<table border="1">
<tr><th>Book</th><th>Issue Date</th><th>Action</th></tr>

<%
for(IssuedBook ib : list){
    Book b = BookDAO.getBookById(ib.getBookId());
%>
<tr>
<td><%=b.getTitle()%></td>
<td><%=ib.getIssueDate()%></td>
<td>
<form action="IssueServlet" method="post">
    <input type="hidden" name="action" value="return">
    <input type="hidden" name="issueId" value="<%=ib.getId()%>">
    <input type="hidden" name="bookId" value="<%=b.getId()%>">
    <input type="submit" value="Return">
</form>
</td>
</tr>
<% } %>
</table>
</body>
</html>