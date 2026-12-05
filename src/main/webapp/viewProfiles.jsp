<%-- 
    Document   : viewProfiles
    Created on : 5 Dec 2026, 10:29:52 pm
    Author     : Irdina
--%>



<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="com.mycompany.personalprofile.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
    <title>All Student Profiles</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #f3efff, #edf5ff, #fff0f5);
            margin: 0;
            color: #263445;
        }

        .navbar {
            background: linear-gradient(90deg, #293b67, #594b91);
            padding: 18px 8%;
            color: white;
            font-size: 20px;
            font-weight: bold;
        }

        .navbar span {
            color: #d9c8ff;
        }

        .main-container {
            max-width: 1200px;
            margin: 45px auto;
            padding: 0 20px;
        }

        .profile-card {
            background: white;
            padding: 35px;
            border-radius: 16px;
            border-top: 5px solid #8972d6;
            box-shadow: 0 10px 30px rgba(79, 70, 130, 0.12);
        }

        h2 {
            text-align: center;
            color: #35416d;
            font-size: 27px;
            margin-top: 0;
            margin-bottom: 8px;
        }

        .subtitle {
            text-align: center;
            color: #9296ad;
            font-size: 14px;
            margin-bottom: 30px;
        }

        .table-container {
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 750px;
        }

        th {
            background: #6655b5;
            color: white;
            padding: 15px 12px;
            text-align: left;
            font-size: 14px;
        }

        td {
            padding: 14px 12px;
            border-bottom: 1px solid #eeeaf8;
            font-size: 14px;
            overflow-wrap: anywhere;
        }

        tr:nth-child(even) {
            background: #f8f6ff;
        }

        tr:hover {
            background: #f0edff;
        }

        .navigation-links {
            display: flex;
            gap: 15px;
            margin-top: 25px;
        }

        .navigation-links a {
            flex: 1;
            text-align: center;
            text-decoration: none;
            padding: 14px;
            border-radius: 8px;
            background: #f0edff;
            color: #6252ad;
            font-size: 14px;
            font-weight: bold;
        }

        .navigation-links a:hover {
            background: #6252ad;
            color: white;
        }

        @media (max-width: 600px) {
            .profile-card {
                padding: 25px 18px;
            }

            .navigation-links {
                flex-direction: column;
            }
        }
    </style>
</head>

<body>

    <div class="navbar">
        Personal <span>Profile</span> System
    </div>

    <div class="main-container">

        <div class="profile-card">

            <h2>All Student Profiles</h2>

            <p class="subtitle">
                View all registered student information.
            </p>

            <div class="table-container">

                <table>
                    <tr>
                        <th>Student ID</th>
                        <th>Name</th>
                        <th>Programme</th>
                        <th>Email</th>
                        <th>Hobbies</th>
                        <th>Introduction</th>
                    </tr>

                    <%
                        Connection conn = null;
                        Statement stmt = null;
                        ResultSet rs = null;

                        try {
                            conn = DBConnection.getConnection();
                            stmt = conn.createStatement();

                            String sql = "SELECT * FROM Profile";
                            rs = stmt.executeQuery(sql);

                            while (rs.next()) {
                    %>

                    <tr>
                        <td><%= rs.getString("studentID") %></td>
                        <td><%= rs.getString("name") %></td>
                        <td><%= rs.getString("programme") %></td>
                        <td><%= rs.getString("email") %></td>
                        <td><%= rs.getString("hobbies") %></td>
                        <td><%= rs.getString("introduction") %></td>
                    </tr>

                    <%
                            }
                        } catch (Exception e) {
                            out.println("Error: " + e.getMessage());
                        } finally {
                            if (rs != null) rs.close();
                            if (stmt != null) stmt.close();
                            if (conn != null) conn.close();
                        }
                    %>

                </table>

            </div>

            <div class="navigation-links">
                <a href="searchProfile.jsp">Search Student Profile</a>
                <a href="profile.html">Back to Profile Form</a>
            </div>

        </div>

    </div>

</body>
</html>
