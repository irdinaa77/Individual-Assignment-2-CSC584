
package com.mycompany.personalprofile;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class ProfileServlet extends HttpServlet {

    public void doPost(HttpServletRequest request,
                       HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String studentId = request.getParameter("studentId");
        String programme = request.getParameter("programme");
        String email = request.getParameter("email");
        String hobbies = request.getParameter("hobbies");
        String introduction = request.getParameter("introduction");

        ProfileBean profile = new ProfileBean();

        profile.setStudentID(studentId);
        profile.setName(name);
        profile.setProgramme(programme);
        profile.setEmail(email);
        profile.setHobbies(hobbies);
        profile.setIntroduction(introduction);

        String sql = "INSERT INTO Profile "
                + "(studentID, name, programme, email, hobbies, introduction) "
                + "VALUES (?, ?, ?, ?, ?, ?)";

        try {
            Connection conn = DBConnection.getConnection();

            if (conn == null) {
                throw new SQLException("Database connection failed.");
            }

            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, profile.getStudentID());
            ps.setString(2, profile.getName());
            ps.setString(3, profile.getProgramme());
            ps.setString(4, profile.getEmail());
            ps.setString(5, profile.getHobbies());
            ps.setString(6, profile.getIntroduction());

            ps.executeUpdate();

            ps.close();
            conn.close();

            request.setAttribute("name", profile.getName());
            request.setAttribute("studentId", profile.getStudentID());
            request.setAttribute("programme", profile.getProgramme());
            request.setAttribute("email", profile.getEmail());
            request.setAttribute("hobbies", profile.getHobbies());
            request.setAttribute("introduction", profile.getIntroduction());

            RequestDispatcher dispatcher =
                    request.getRequestDispatcher("profile.jsp");

            dispatcher.forward(request, response);

        } catch (SQLException e) {
            throw new ServletException("Database error: " + e.getMessage(), e);
        }
    }
}
