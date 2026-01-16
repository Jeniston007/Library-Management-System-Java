package com.library.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.*;

import com.library.dao.UserDAO;

public class RegisterServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        boolean success = UserDAO.registerUser(name, email, password);

        if (success) {
            res.sendRedirect("login.jsp");
        } else {
            res.sendRedirect("register.jsp?error=exists");
        }
    }
}
