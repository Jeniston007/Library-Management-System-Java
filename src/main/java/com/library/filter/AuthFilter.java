package com.library.filter;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;

import com.library.model.User;

public class AuthFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response,
                         FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;

        HttpSession session = req.getSession(false);

        boolean loggedIn = (session != null && session.getAttribute("user") != null);

        String loginURI = req.getContextPath() + "/login.jsp";

        if (loggedIn) {
            chain.doFilter(request, response); // allow
        } else {
            res.sendRedirect(loginURI); // block
        }
    }
}
