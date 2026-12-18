<%@ page contentType="text/html;charset=UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<title>Student Registration</title>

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

			<div class="col-md-6">

				<div class="card shadow">

					<div class="card-header bg-primary text-white text-center">

						<h3>Student Registration</h3>

					</div>

					<div class="card-body">

						<%
						if (request.getAttribute("error") != null) {
						%>

						<div class="alert alert-danger">
							<%=request.getAttribute("error")%>
						</div>

						<%
						}
						%>

						<form action="register" method="post">

							<div class="mb-3">

								<label class="form-label">Full Name</label> <input type="text"
									name="name" class="form-control" required maxlength="100">

							</div>

							<div class="mb-3">

								<label class="form-label">Email</label> <input type="email"
									name="email" class="form-control" required maxlength="100">

							</div>

							<div class="mb-3">

								<label class="form-label">Phone Number</label> <input type="tel"
									name="phone" class="form-control" pattern="[0-9]{10}"
									maxlength="10" required>

							</div>

							<div class="mb-3">

								<label class="form-label">Password</label> <input
									type="password" name="password" class="form-control"
									minlength="8" required>

							</div>

							<button type="submit" class="btn btn-primary w-100">

								Register</button>

						</form>

						<hr>

						<p class="text-center">

							Already registered? <a href="login.jsp">Login Here</a>

						</p>

					</div>

				</div>

			</div>

		</div>

	</div>

</body>
</html>
