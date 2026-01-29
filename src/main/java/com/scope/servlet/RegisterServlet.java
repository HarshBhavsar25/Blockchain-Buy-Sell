package com.scope.servlet;

import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

public class RegisterServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private static String InsertQuery="INSERT INTO blockchain_tech (username, email, password) VALUES (?, ?, ?);";
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String username= request.getParameter("username");
		String email= request.getParameter("email");
		String pass= request.getParameter("pass");
		
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/stud_database", "root", "Harsh2507");
			PreparedStatement ps=conn.prepareStatement(InsertQuery);
			
			ps.setString(1, username);
			ps.setString(2, email);
			ps.setString(3,pass);
			
			int count=ps.executeUpdate();
			if(count >0)
			
				response.sendRedirect("login.jsp?status=success");
			
			else
				response.sendRedirect("register.jsp?status=fail");
				
		}catch(Exception ex)
		{
			
		}
	}

}
