package com.scope.servlet;

import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

public class ValidateUser extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private static String SelectQry="select * from crypto_status where email=? and pass=?";
	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
		String usname=request.getParameter("email");
		String pass= request.getParameter("password");
		
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/stud_database", "root", "Harsh2507");
			PreparedStatement ps=conn.prepareStatement(SelectQry);
			
			ps.setString(1, usname);
			ps.setString(2, pass);

			
			ResultSet rs=ps.executeQuery();
			if(rs.next())
			
				response.sendRedirect("sale.jsp?email="+usname);
			
			else
				response.sendRedirect("logincrypto2.jsp?status=fail");
			
		}catch(Exception ex)
		{
			
		}
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		doGet(request, response);
	}

}
