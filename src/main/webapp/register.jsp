<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register</title>
<link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">
</head>
<body>

<h2>User Registration</h2>

<form action="RegisterServlet" method="post">
    Name: <input type="text" name="name" required><br><br>
    Email: <input type="email" name="email" required><br><br>
    Password: <input type="password" name="password" required><br><br>

    <input type="submit" value="Register">
</form>

<%
    if ("exists".equals(request.getParameter("error"))) {
%>
    <p style="color:red;">Email already registered</p>
<%
    }
%>

<br>
<a href="login.jsp">Back to Login</a>

</body>
</html>
