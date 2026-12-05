
<%@ page contentType="text/html" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>Search Result</title>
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
            max-width: 800px;
            margin: 55px auto;
            padding: 0 20px;
        }

        .result-card {
            background: white;
            padding: 40px;
            border-radius: 16px;
            border-top: 5px solid #8972d6;
            box-shadow: 0 10px 30px rgba(79, 70, 130, 0.12);
        }

        h2 {
            text-align: center;
            color: #35416d;
            margin-top: 0;
            font-size: 27px;
        }

        .subtitle {
            text-align: center;
            color: #9296ad;
            font-size: 14px;
            margin-bottom: 30px;
        }

        .profile-table {
            width: 100%;
            border-collapse: collapse;
        }

        .profile-table th,
        .profile-table td {
            padding: 16px;
            border-bottom: 1px solid #eeeaf8;
            text-align: left;
            font-size: 14px;
            overflow-wrap: anywhere;
        }

        .profile-table th {
            width: 35%;
            color: #514c78;
            background: #f5f2ff;
        }

        .profile-table td {
            color: #444;
            background: white;
        }

        .message {
            text-align: center;
            padding: 20px;
            background: #f5f2ff;
            color: #6252ad;
            border-radius: 8px;
            font-weight: bold;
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
            font-size: 13px;
            font-weight: bold;
        }

        .navigation-links a:hover {
            background: #6252ad;
            color: white;
        }

        @media (max-width: 600px) {
            .result-card {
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

        <div class="result-card">

            <h2>Search Result</h2>

            <p class="subtitle">
                Student profile information
            </p>

            <%
                String message = (String) request.getAttribute("message");

                if (message != null) {
            %>

                <div class="message">
                    <%= message %>
                </div>

            <%
                } else {
            %>

                <table class="profile-table">

                    <tr>
                        <th>Student ID</th>
                        <td><%= request.getAttribute("studentID") %></td>
                    </tr>

                    <tr>
                        <th>Name</th>
                        <td><%= request.getAttribute("name") %></td>
                    </tr>

                    <tr>
                        <th>Programme</th>
                        <td><%= request.getAttribute("programme") %></td>
                    </tr>

                    <tr>
                        <th>Email</th>
                        <td><%= request.getAttribute("email") %></td>
                    </tr>

                    <tr>
                        <th>Hobbies</th>
                        <td><%= request.getAttribute("hobbies") %></td>
                    </tr>

                    <tr>
                        <th>Introduction</th>
                        <td><%= request.getAttribute("introduction") %></td>
                    </tr>

                </table>

            <%
                }
            %>

            <div class="navigation-links">
                <a href="searchProfile.jsp">Search Again</a>
                <a href="viewProfiles.jsp">View All Profiles</a>
                <a href="profile.html">Back to Home</a>
            </div>

        </div>

    </div>

</body>
</html>
