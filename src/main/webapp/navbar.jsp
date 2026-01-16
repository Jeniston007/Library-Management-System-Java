<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
 <%@ page import="com.library.model.User" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">
</head>
<body>
<%
User u = (User) session.getAttribute("user");
%>

<div class="navbar">
    <a href="viewBooks.jsp">Books</a>

<% if (u != null && "USER".equals(u.getRole())) { %>
    <a href="myBooks.jsp">My Books</a>
<% } %>

    <a href="LogoutServlet">Logout</a>
</div>
</body>
</html>