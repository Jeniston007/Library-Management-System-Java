<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.library.model.User" %>

<%
    // Check session
    User user = (User) session.getAttribute("user");

    if (user == null) {
        // Not logged in
        response.sendRedirect("login.jsp");
    } else {
        // Logged in → redirect based on role
        if ("ADMIN".equals(user.getRole())) {
            response.sendRedirect("adminDashboard.jsp");
        } else {
            response.sendRedirect("userDashboard.jsp");
        }
    }
%>
