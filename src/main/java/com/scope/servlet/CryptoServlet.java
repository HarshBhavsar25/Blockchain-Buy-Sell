package com.scope.servlet;

import java.io.IOException;
import java.net.URLDecoder;
import java.nio.charset.StandardCharsets;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.util.HashMap;
import java.util.Map;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class CryptoServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final String InsertQuery = "INSERT INTO crypto_status (crypto_name, name, email, phone, quantity,pass) VALUES (?, ?, ?, ?,?, ?)";

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String firstname = request.getParameter("firstname");
        String lastname = request.getParameter("lastname");
        String email = request.getParameter("email");
        String paymentMethod = request.getParameter("payment");
        String cryptoData = request.getParameter("cryptoData");
        String userPass = request.getParameter("password");
        System.out.println("First Name: " + firstname);
        System.out.println("Phone No: " + lastname);
        System.out.println("Email: " + email);
        System.out.println("User Password: " + userPass);
        System.out.println("Payment Method: " + paymentMethod);
        
        
        if (cryptoData != null && !cryptoData.isEmpty()) {
            Map<String, String[]> paramMap = parseParams(cryptoData);

            String[] cryptoNames = paramMap.get("cryptoName");
            String[] quantities = paramMap.get("quantity");
           
            
            if (cryptoNames != null && quantities != null) {
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/stud_database", "root", "Harsh2507");
                    PreparedStatement ps = conn.prepareStatement(InsertQuery);

                    for (int i = 0; i < cryptoNames.length; i++) {
                        String cryptoName = cryptoNames[i];
                        String quantity = quantities[i];

                        System.out.println("Crypto Name: " + cryptoName);
                        System.out.println("Quantity: " + quantity);

                        ps.setString(1, cryptoName);
                        ps.setString(2, firstname);
                        ps.setString(3, email);
                        ps.setString(4, lastname);  // Assuming lastname is the phone number
                        ps.setString(5, quantity);
                        ps.setString(6, userPass);
                        ps.executeUpdate();
                    }

                    ps.close();
                    conn.close();
                } catch (Exception ex) {
                    ex.printStackTrace();
                }
            }
        } else {
            System.out.println("No crypto data found.");
        }
       response.sendRedirect("credit_card.html");
    }

    private Map<String, String[]> parseParams(String query) throws IOException {
        Map<String, String[]> paramMap = new HashMap<>();
        String[] pairs = query.split("&");

        for (String pair : pairs) {
            String[] parts = pair.split("=", 2);
            String key = URLDecoder.decode(parts[0], StandardCharsets.UTF_8.name()).replaceAll("\\[\\d+\\]", "");
            String value = parts.length > 1 ? URLDecoder.decode(parts[1], StandardCharsets.UTF_8.name()) : "";

            paramMap.computeIfAbsent(key, k -> new String[0]);
            String[] currentValues = paramMap.get(key);
            String[] newValues = new String[currentValues.length + 1];
            System.arraycopy(currentValues, 0, newValues, 0, currentValues.length);
            newValues[currentValues.length] = value;
            paramMap.put(key, newValues);
        }
        return paramMap;
    }
}
