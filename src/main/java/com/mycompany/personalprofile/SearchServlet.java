/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */


package com.mycompany.personalprofile;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/SearchServlet")
public class SearchServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String searchTerm = request.getParameter("searchTerm");

        String sql = "SELECT * FROM Profile WHERE studentID = ? OR name = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            if (conn == null) {
                throw new SQLException("Database connection failed.");
            }

            ps.setString(1, searchTerm);
            ps.setString(2, searchTerm);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    request.setAttribute("studentID", rs.getString("studentID"));
                    request.setAttribute("name", rs.getString("name"));
                    request.setAttribute("programme", rs.getString("programme"));
                    request.setAttribute("email", rs.getString("email"));
                    request.setAttribute("hobbies", rs.getString("hobbies"));
                    request.setAttribute("introduction", rs.getString("introduction"));
                } else {
                    request.setAttribute("message", "No profile found.");
                }
            }

            request.getRequestDispatcher("searchResult.jsp")
                   .forward(request, response);

        } catch (SQLException e) {
            throw new ServletException("Search failed: " + e.getMessage(), e);
        }
    }
}
