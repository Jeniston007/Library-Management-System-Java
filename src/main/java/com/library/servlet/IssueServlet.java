package com.library.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.*;

import com.library.dao.IssueDAO;
import com.library.model.User;

public class IssueServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String action = req.getParameter("action");
        HttpSession session = req.getSession(false);
        User user = (User) session.getAttribute("user");

        if ("issue".equals(action)) {
            int bookId = Integer.parseInt(req.getParameter("bookId"));
            IssueDAO.issueBook(user.getId(), bookId);
            res.sendRedirect("viewBooks.jsp");
        }

        if ("return".equals(action)) {
            int issueId = Integer.parseInt(req.getParameter("issueId"));
            int bookId = Integer.parseInt(req.getParameter("bookId"));
            IssueDAO.returnBook(issueId, bookId);
            res.sendRedirect("myBooks.jsp");
        }
    }
}
