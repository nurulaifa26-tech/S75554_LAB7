<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.lab.bean.StudentBean"%>
<%@page import="com.lab.bean.SubjectBean"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Update Subject</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
          rel="stylesheet">
</head>
<body class="bg-light d-flex align-items-center justify-content-center min-vh-100">

<%
    StudentBean user = (StudentBean) session.getAttribute("loggedUser");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login.html");
        return;
    }

    SubjectBean subject = (SubjectBean) request.getAttribute("subject");
    if (subject == null) {
        response.sendRedirect("SubjectServlet?action=view");
        return;
    }
%>

<div class="card shadow p-4" style="width:100%; max-width:480px;">
    <h4 class="fw-bold mb-4">Update Subject</h4>

    <form action="SubjectServlet" method="POST">
        <input type="hidden" name="action" value="update">
        <input type="hidden" name="id" value="<%= subject.getId() %>">

        <div class="mb-3">
            <label class="form-label fw-semibold">Subject Code</label>
            <input type="text" name="subjectCode" class="form-control"
                   value="<%= subject.getSubjectCode() %>" required>
        </div>

        <div class="mb-4">
            <label class="form-label fw-semibold">Subject Name</label>
            <input type="text" name="subjectName" class="form-control"
                   value="<%= subject.getSubjectName() %>" required>
        </div>

        <div class="d-flex gap-2">
            <button type="submit" class="btn btn-warning fw-bold flex-fill">
                Save Changes
            </button>
            <a href="SubjectServlet?action=view"
               class="btn btn-secondary fw-bold flex-fill">
                Cancel
            </a>
        </div>
    </form>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js">
</script>
</body>
</html>