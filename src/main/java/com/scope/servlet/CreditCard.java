package com.scope.servlet;

import java.io.IOException;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


public class CreditCard extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final String InsertQuery = "INSERT INTO credit_card (cardnum, cvv, expiry, holder) VALUES (?, ?, ?, ?)";

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String cardNumber = request.getParameter("card-number");
        String cvv = request.getParameter("card-ccv");
        String expiry = request.getParameter("card-exp");
        String holder = request.getParameter("card-name");

        try {
           
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/stud_database", "root", "Harsh2507");

         
            PreparedStatement ps = conn.prepareStatement(InsertQuery);
            ps.setString(1, cardNumber);
            ps.setString(2, cvv);
            ps.setString(3, expiry);
            ps.setString(4, holder);

            int rowsInserted = ps.executeUpdate();
            if (rowsInserted > 0) {
                System.out.println("A new credit card record was inserted successfully!");
            }

            // Close resources
            ps.close();
            conn.close();
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }

       response.sendRedirect("success.html");
    }
}
