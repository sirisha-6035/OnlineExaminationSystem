<%@ page contentType="text/html;charset=UTF-8"%>
<%@ page import="com.exam.model.Student"%>

<%
Student student = (Student) session.getAttribute("student");

if (student == null) {
	response.sendRedirect(request.getContextPath() + "/login.jsp");
	return;
}
%>
<%
    response.setHeader("Cache-Control",
        "no-cache, no-store, must-revalidate");

    response.setHeader("Pragma", "no-cache");

    response.setDateHeader("Expires", 0);

    if (session.getAttribute("student") == null) {

        response.sendRedirect(
            request.getContextPath() + "/login.jsp"
        );

        return;
    }
%>
<!DOCTYPE html>
<html>
<head>

<title>Student Dashboard</title>

<meta name="viewport" content="width=device-width, initial-scale=1">

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<link rel="stylesheet"
	href="<%=request.getContextPath()%>/css/style.css">

</head>

<body class="bg-light">

	<nav class="navbar navbar-dark bg-primary">

		<div class="container">

			<a class="navbar-brand" href="#"> Online Examination System </a> <a
				href="<%=request.getContextPath()%>/logout"
				class="btn btn-light btn-sm"> Logout </a>

		</div>

	</nav>

	<div class="container mt-5">

		<div class="card shadow">

			<div class="card-body p-4">

				<h2>
					Welcome,
					<%=student.getName()%>!
				</h2>

				<p class="text-muted">You have successfully logged into your
					account.</p>

				<hr>

				<h4>Student Details</h4>

				<p>
					<strong>Student ID:</strong>
					<%=student.getStudentId()%>
				</p>

				<p>
					<strong>Name:</strong>
					<%=student.getName()%>
				</p>

				<p>
					<strong>Email:</strong>
					<%=student.getEmail()%>
				</p>

				<p>
					<strong>Phone:</strong>
					<%=student.getPhone()%>
				</p>

				<hr>

				<h4>Examination Modules</h4>

				<div class="row mt-3">

					<div class="col-md-4 mb-3">

						<div class="card h-100">

							<div class="card-body">

								<h5>Java Practice</h5>

								<p>Practice Java programming questions.</p>

								<button class="btn btn-primary" disabled>Coming Soon</button>

							</div>

						</div>

					</div>

					<div class="col-md-4 mb-3">

						<div class="card h-100">

							<div class="card-body">

								<h5>SQL Practice</h5>

								<p>Improve your database knowledge.</p>

								<button class="btn btn-primary" disabled>Coming Soon</button>

							</div>

						</div>

					</div>

					<div class="col-md-4 mb-3">

						<div class="card h-100">

							<div class="card-body">

								<h5>Aptitude Practice</h5>

								<p>Prepare for placement examinations.</p>

								<button class="btn btn-primary" disabled>Coming Soon</button>

							</div>

						</div>

					</div>

				</div>

			</div>

		</div>

	</div>

</body>
</html>
