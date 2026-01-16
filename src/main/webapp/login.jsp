<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Library Login</title>
<link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">


</head>
<body>

	<h2> Library Management System - Login</h2>
	<div class="card">
	<form action="LoginServlet" method="post">
		Email: <input type="text" name="email" required><br><br>
		Password: <input type="Password" name="password" required><br><br>
		<input type="submit" value="login">
	</form>
	</div>
	<p>
    New user?
    <a href="register.jsp">Register here</a>
</p>
	
	<%
		if("invalid".equals(request.getParameter("error"))){
	%>
	<p style="color:red;">Invalid Email or Password</p>
	<%
		}
	%>
</body>
</html>