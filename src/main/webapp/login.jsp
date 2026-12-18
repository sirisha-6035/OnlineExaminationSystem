<%@ page contentType="text/html;charset=UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<title>Student Login</title>

<meta name="viewport" content="width=device-width, initial-scale=1">

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<link rel="stylesheet" href="css/style.css">

</head>
<%
    response.setHeader("Cache-Control",
        "no-cache, no-store, must-revalidate");

    response.setHeader("Pragma", "no-cache");

    response.setDateHeader("Expires", 0);
%>
<body class="bg-light">

	<div class="container mt-5">

		<div class="row justify-content-center">

			<div class="col-md-5">

				<div class="card shadow">

					<div class="card-header bg-primary text-white text-center">

						<h3>Student Login</h3>

					</div>

					<div class="card-body">

						<%
						if ("success".equals(request.getParameter("registered"))) {
						%>

						<div class="alert alert-success">Registration successful!
							Please login.</div>

						<%
						}
						%>

						<%
						if (request.getAttribute("error") != null) {
						%>

						<div class="alert alert-danger">
							<%=request.getAttribute("error")%>
						</div>

						<%
						}
						%>

						<form action="login" method="post">

							<div class="mb-3">

								<label class="form-label">Email</label> <input type="email"
									name="email" class="form-control" required>

							</div>

							<div class="mb-3">

								<label class="form-label">Password</label> <input
									type="password" name="password" class="form-control" required>

							</div>

							<button type="submit" class="btn btn-primary w-100">

								Login</button>

						</form>

						<hr>

						<p class="text-center">

							New Student? <a href="register.jsp"> Register Here </a>

						</p>

					</div>

				</div>

			</div>

		</div>

	</div>

</body>
</html>
