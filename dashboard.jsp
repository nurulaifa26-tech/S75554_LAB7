
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.lab.bean.StudentBean"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Student Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
          rel="stylesheet">
    <style>
        body { background: #eef2f7; }
        .profile-img {
            width: 160px;
            height: 160px;
            object-fit: cover;
            border: 5px solid #198754;
        }
        .card {
            border-radius: 1.25rem;
        }
    </style>
</head>
<body class="d-flex align-items-center justify-content-center min-vh-100">

<%
    StudentBean user = (StudentBean) session.getAttribute("loggedUser");
    if (user == null) {
        response.sendRedirect("login.html");
        return;   
    }
%>

<div class="container d-flex justify-content-center align-items-center" style="min-height:100vh;">
    <div class="card shadow-lg border-0 p-4 p-md-5 text-center" style="max-width:580px;width:100%;">
        <div class="card-body">

            <img src="data:image/jpeg;base64,<%= user.getBase64Image() %>"
                 alt="Profile Picture"
                 class="profile-img rounded-circle shadow-sm mb-4"/>

            <h2 class="fw-bold text-dark mb-1">
                Welcome, <%= user.getFullname() %>!
            </h2>
            <p class="text-muted fs-5 mb-1">
                Matric Number: <strong class="text-secondary"><%= user.getMatricNo() %></strong>
            </p>

            <hr class="my-4">

            <a href="SubjectServlet?action=view"
               class="btn btn-success px-4 py-2 fw-semibold mb-3 w-100">
                📚 Manage My Subjects
            </a>

            <div class="d-flex justify-content-center gap-3 flex-wrap mt-2">
                <a href="UserServlet?action=logout"
                   class="btn btn-dark px-4 py-2 fw-semibold">
                    Logout
                </a>

                <a href="UserServlet?action=delete"
                   onclick="return confirm('WARNING: Are you sure you want to delete your account permanently?');"
                   class="btn btn-danger px-4 py-2 fw-semibold">
                    Delete Account
                </a>
            </div>

        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js">
</script>
</body>
</html>