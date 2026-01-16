package com.library.dao;

import java.sql.*;
import java.util.*;
import com.library.model.IssuedBook;

public class IssueDAO {

    // Issue book
    public static void issueBook(int userId, int bookId) {
        try (Connection con = DBConnection.getConnection()) {

            // Insert issue record
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO issued_books(user_id,book_id,issue_date,status) VALUES(?,?,CURDATE(),'ISSUED')");
            ps.setInt(1, userId);
            ps.setInt(2, bookId);
            ps.executeUpdate();

            // Reduce quantity
            PreparedStatement ps2 = con.prepareStatement(
                "UPDATE books SET quantity = quantity - 1 WHERE id=?");
            ps2.setInt(1, bookId);
            ps2.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // Get issued books of a user
    public static List<IssuedBook> getUserIssuedBooks(int userId) {
        List<IssuedBook> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection()) {

            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM issued_books WHERE user_id=? AND status='ISSUED'");
            ps.setInt(1, userId);

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                IssuedBook ib = new IssuedBook();
                ib.setId(rs.getInt("id"));
                ib.setBookId(rs.getInt("book_id"));
                ib.setIssueDate(rs.getDate("issue_date"));
                ib.setStatus(rs.getString("status"));
                list.add(ib);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // Return book
    public static void returnBook(int issueId, int bookId) {
        try (Connection con = DBConnection.getConnection()) {

            PreparedStatement ps = con.prepareStatement(
                "UPDATE issued_books SET status='RETURNED', return_date=CURDATE() WHERE id=?");
            ps.setInt(1, issueId);
            ps.executeUpdate();

            PreparedStatement ps2 = con.prepareStatement(
                "UPDATE books SET quantity = quantity + 1 WHERE id=?");
            ps2.setInt(1, bookId);
            ps2.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
