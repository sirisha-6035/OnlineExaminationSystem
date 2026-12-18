
<%@ page contentType="text/html;charset=UTF-8"%>
<%@ page import="com.exam.model.Admin"%>

<%
Admin admin = (Admin) session.getAttribute("admin");

if (admin == null) {
	response.sendRedirect(request.getContextPath() + "/admin-login.jsp");
	return;
}
%>
<%@ page import="jakarta.servlet.http.HttpSession" %>

<%
    response.setHeader("Cache-Control",
        "no-cache, no-store, must-revalidate");

    response.setHeader("Pragma", "no-cache");

    response.setDateHeader("Expires", 0);

    HttpSession sessionObj = request.getSession(false);

    if (sessionObj == null ||
        sessionObj.getAttribute("admin") == null) {

        response.sendRedirect(
            request.getContextPath() + "/admin-login.jsp"
        );

        return;
    }
%>
<!DOCTYPE html>
<html>
<head>

<title>Admin Dashboard</title>

<meta name="viewport" content="width=device-width, initial-scale=1">

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<link rel="stylesheet"
	href="<%=request.getContextPath()%>/css/style.css">

</head>

<body class="bg-light">

	<nav class="navbar navbar-dark bg-dark">

		<div class="container">

			<span class="navbar-brand"> Online Examination - Admin </span> <a
				href="<%=request.getContextPath()%>/admin-logout"
				class="btn btn-light btn-sm"> Logout </a>

		</div>

	</nav>

	<div class="container mt-5">

		<h2>
			Welcome,
			<%=admin.getName()%>!
		</h2>

		<p class="text-muted">Manage examination categories and questions.
		</p>

		<div class="row mt-4">

			<div class="col-md-6 mb-3">

				<div class="card shadow h-100">

					<div class="card-body">

						<h4>Manage Categories</h4>

						<p>Add and view examination subjects.</p>

						<a href="<%=request.getContextPath()%>/categories"
							class="btn btn-primary"> Manage Categories </a>

					</div>

				</div>

			</div>

			<div class="col-md-6 mb-3">

				<div class="card shadow h-100">

					<div class="card-body">

						<h4>Manage Questions</h4>

						<p>Add, edit and delete examination questions.</p>

						<a href="<%=request.getContextPath()%>/questions"
							class="btn btn-success"> Manage Questions </a>

					</div>

				</div>

			</div>

		</div>

	</div>

</body>
</html>
