package com.library.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.library.model.User;

public class UserDAO {
	
	public static User validateUser(String email , String password) {
		
		User user = null;
		
		try {
			
			Connection con = DBConnection.getConnection();
			
			String sql = "SELECT * FROM users WHERE email = ? AND password = ? ";
			
			PreparedStatement ps = con.prepareStatement(sql);
			
			ps.setString(1,email);
			ps.setString(2, password);
			
			ResultSet rs = ps.executeQuery();
			
			
			if(rs.next()) {
				user = new User();
				
				user.setId(rs.getInt("id"));
				user.setName(rs.getString("name"));
				user.setEmail(rs.getString("email"));
				user.setPassword(rs.getString("password"));
				user.setRole(rs.getString("role"));
				
			}
			
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		
		
		return user;
	}
	
	public static boolean registerUser(String name, String email, String password) {

	    boolean success = false;

	    try (Connection con = DBConnection.getConnection()) {

	        // Check if email exists
	        PreparedStatement check = con.prepareStatement(
	            "SELECT id FROM users WHERE email=?");
	        check.setString(1, email);
	        ResultSet rs = check.executeQuery();

	        if (rs.next()) {
	            return false; // already exists
	        }

	        PreparedStatement ps = con.prepareStatement(
	            "INSERT INTO users(name,email,password,role) VALUES(?,?,?, 'USER')");
	        ps.setString(1, name);
	        ps.setString(2, email);
	        ps.setString(3, password);

	        success = ps.executeUpdate() > 0;

	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return success;
	}


}
