<%-- 
    Document   : searchProfile
    Created on : 5 Dec 2026, 10:44:59 pm
    Author     : Irdina
--%>



<%@ page contentType="text/html" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>Search Student Profile</title>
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
            max-width: 750px;
            margin: 65px auto;
            padding: 0 20px;
        }

        .search-card {
            background: white;
            padding: 45px;
            border-radius: 16px;
            border-top: 5px solid #8972d6;
            box-shadow: 0 10px 30px rgba(79, 70, 130, 0.12);
        }

        h2 {
            text-align: center;
            color: #35416d;
            margin: 0 0 10px;
            font-size: 27px;
        }

        .subtitle {
            text-align: center;
            color: #9296ad;
            margin-bottom: 35px;
            font-size: 14px;
        }

        label {
            display: block;
            font-weight: bold;
            color: #514c78;
            margin-bottom: 10px;
            font-size: 14px;
        }

        input {
            width: 100%;
            padding: 14px;
            border: 1px solid #e1dff0;
            border-radius: 8px;
            background: #fbfaff;
            font-size: 14px;
            margin-bottom: 20px;
        }

        input:focus {
            outline: none;
            border-color: #9277df;
            box-shadow: 0 0 0 3px rgba(146, 119, 223, 0.13);
        }

        .search-btn {
            width: 100%;
            padding: 15px;
            border: none;
            border-radius: 8px;
            background: linear-gradient(90deg, #6655b5, #477fc4);
            color: white;
            font-size: 15px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.2s;
        }

        .search-btn:hover {
            background: linear-gradient(90deg, #5745a5, #356eaf);
            transform: translateY(-2px);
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
            padding: 13px;
            border-radius: 8px;
            background: #f0edff;
            color: #6252ad;
            font-weight: bold;
            font-size: 13px;
        }

        .navigation-links a:hover {
            background: #6252ad;
            color: white;
        }

        @media (max-width: 600px) {
            .search-card {
                padding: 30px 22px;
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

        <div class="search-card">

            <h2>Search Student Profile</h2>

            <p class="subtitle">
                Enter a Student ID to find a profile.
            </p>

            <form action="SearchServlet" method="post">

                <label>Student ID or Name</label>

                   <input type="text"
                   accept=""name="searchTerm"
                   accesskey=""placeholder="Enter student ID or full name"
                   alt=""required>

                <button type="submit" class="search-btn">
                    Search Profile
                </button>

            </form>

            <div class="navigation-links">
                <a href="viewProfiles.jsp">View All Profiles</a>
                <a href="profile.html">Back to Profile Form</a>
            </div>

        </div>

    </div>

</body>
</html>
