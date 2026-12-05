
<%@ page contentType="text/html" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>Personal Profile</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background: linear-gradient(135deg, #f3efff, #edf5ff, #fff0f5);
            font-family: Arial, sans-serif;
            min-height: 100vh;
        }

        .navbar {
            background: linear-gradient(90deg, #293b67, #594b91);
        }

        .profile-card {
            max-width: 750px;
            margin: 50px auto;
            border: none;
            border-top: 5px solid #8972d6;
            border-radius: 15px;
        }

        .profile-title {
            color: #35416d;
            font-weight: bold;
        }

        .profile-label {
            font-weight: bold;
            color: #514c78;
            margin-bottom: 8px;
        }

        .profile-value {
            background-color: #fbfaff;
            border: 1px solid #e1dff0;
            padding: 12px 15px;
            border-radius: 8px;
            color: #444;
            min-height: 45px;
        }

        .btn-back {
            background: linear-gradient(90deg, #6655b5, #477fc4);
            color: white;
            border: none;
            padding: 11px 25px;
            border-radius: 7px;
        }

        .btn-back:hover {
            background: #5745a5;
            color: white;
        }
    </style>
</head>

<body>

    <nav class="navbar navbar-dark">
        <div class="container">
            <span class="navbar-brand fw-bold">
                Personal <span style="color:#d9c8ff;">Profile</span> System
            </span>
        </div>
    </nav>

    <div class="container">

        <div class="card shadow-sm profile-card">
            <div class="card-body p-4 p-md-5">

                <h3 class="text-center profile-title mb-2">
                    My Personal Profile
                </h3>

                <p class="text-center text-secondary mb-4">
                    Your profile information
                </p>

                <div class="mb-3">
                    <div class="profile-label">Name</div>
                    <div class="profile-value">
                        <%= request.getAttribute("name") %>
                    </div>
                </div>

                <div class="mb-3">
                    <div class="profile-label">Student ID</div>
                    <div class="profile-value">
                        <%= request.getAttribute("studentId") %>
                    </div>
                </div>

                <div class="mb-3">
                    <div class="profile-label">Programme</div>
                    <div class="profile-value">
                        <%= request.getAttribute("programme") %>
                    </div>
                </div>

                <div class="mb-3">
                    <div class="profile-label">Email</div>
                    <div class="profile-value">
                        <%= request.getAttribute("email") %>
                    </div>
                </div>

                <div class="mb-3">
                    <div class="profile-label">Hobbies</div>
                    <div class="profile-value">
                        <%= request.getAttribute("hobbies") %>
                    </div>
                </div>

                <div class="mb-4">
                    <div class="profile-label">Short Self-Introduction</div>
                    <div class="profile-value">
                        <%= request.getAttribute("introduction") %>
                    </div>
                </div>

                <div class="text-center">
                    <a href="profile.html" class="btn btn-back">
                        Back to Profile Form
                    </a>
                </div>

            </div>
        </div>

    </div>

</body>
</html>
