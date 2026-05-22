<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.lab.bean.StudentBean"%>
<%@page import="com.lab.bean.SubjectBean"%>
<%@page import="java.util.List"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>My Subjects</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
          rel="stylesheet">
</head>
<body class="bg-light">

<%
    StudentBean user = (StudentBean) session.getAttribute("loggedUser");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login.html");
        return;
    }
    List<SubjectBean> subjects = (List<SubjectBean>) request.getAttribute("subjects");
%>

<div class="container py-5">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h2 class="fw-bold mb-0">My Registered Subjects</h2>
            <small class="text-muted">
                Logged in as: <strong><%= user.getFullname() %></strong>
                (<%= user.getMatricNo() %>)
            </small>
        </div>
        <div class="d-flex gap-2">
            <a href="SubjectServlet?action=showAdd" class="btn btn-success fw-semibold">
                + Add Subject
            </a>
            <a href="dashboard.jsp" class="btn btn-outline-secondary fw-semibold">
                Back to Dashboard
            </a>
        </div>
    </div>

    <div class="card shadow-sm border-0 rounded-3">
        <div class="card-body p-0">
            <table class="table table-hover mb-0">
                <thead class="table-dark">
                    <tr>
                        <th>#</th>
                        <th>Subject Code</th>
                        <th>Subject Name</th>
                        <th class="text-center">Actions</th>
                    </tr>
                </thead>
                <tbody>
<%
    if (subjects == null || subjects.isEmpty()) {
%>
                    <tr>
                        <td colspan="4" class="text-center text-muted py-4">
                            No subjects registered yet.
                            <a href="SubjectServlet?action=showAdd">Add one now!</a>
                        </td>
                    </tr>
<%
    } else {
        int rowNum = 1;
        for (SubjectBean s : subjects) {
%>
                    <tr>
                        <td><%= rowNum++ %></td>
                        <td><%= s.getSubjectCode() %></td>
                        <td><%= s.getSubjectName() %></td>
                        <td class="text-center">
                            <a href="SubjectServlet?action=showEdit&id=<%= s.getId() %>"
                               class="btn btn-warning btn-sm fw-semibold me-1">Edit</a>
                            <a href="SubjectServlet?action=delete&id=<%= s.getId() %>"
                               onclick="return confirm('Delete <%= s.getSubjectCode() %>?');"
                               class="btn btn-danger btn-sm fw-semibold">Delete</a>
                        </td>
                    </tr>
<%
        }
    }
%>
                </tbody>
            </table>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js">
</script>
</body>
</html>