package com.library.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.*;

import com.library.dao.BookDAO;
import com.library.model.Book;

public class BookServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String action = req.getParameter("action");

        if ("add".equals(action)) {
            Book b = new Book();
            b.setTitle(req.getParameter("title"));
            b.setAuthor(req.getParameter("author"));
            b.setCategory(req.getParameter("category"));
            b.setQuantity(Integer.parseInt(req.getParameter("quantity")));
            BookDAO.addBook(b);
            res.sendRedirect("viewBooks.jsp");
        }

        if ("update".equals(action)) {
            Book b = new Book();
            b.setId(Integer.parseInt(req.getParameter("id")));
            b.setTitle(req.getParameter("title"));
            b.setAuthor(req.getParameter("author"));
            b.setCategory(req.getParameter("category"));
            b.setQuantity(Integer.parseInt(req.getParameter("quantity")));
            BookDAO.updateBook(b);
            res.sendRedirect("viewBooks.jsp");
        }

        if ("delete".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            BookDAO.deleteBook(id);
            res.sendRedirect("viewBooks.jsp");
        }
    }
}
