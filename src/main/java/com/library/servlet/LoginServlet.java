package com.library.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.*;

import com.library.dao.UserDAO;
import com.library.model.User;

public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String email = req.getParameter("email");
        String password = req.getParameter("password");

        User user = UserDAO.validateUser(email, password);

        if (user != null) {
            HttpSession session = req.getSession();
            session.setAttribute("user", user);

            if ("ADMIN".equals(user.getRole())) {
                res.sendRedirect("adminDashboard.jsp");
            } else {
                res.sendRedirect("userDashboard.jsp");
            }
        } else {
            res.sendRedirect("login.jsp?error=invalid");
        }
    }
}
