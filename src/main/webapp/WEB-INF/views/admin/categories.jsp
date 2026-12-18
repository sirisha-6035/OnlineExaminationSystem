
<%@ page contentType="text/html;charset=UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.exam.model.Category"%>
<%@ page import="com.exam.model.Admin"%>

<%
Admin admin = (Admin) session.getAttribute("admin");

if (admin == null) {
	response.sendRedirect(request.getContextPath() + "/admin-login.jsp");
	return;
}

List<Category> categories = (List<Category>) request.getAttribute("categories");
%>
<%
    response.setHeader("Cache-Control",
        "no-cache, no-store, must-revalidate");

    response.setHeader("Pragma", "no-cache");

    response.setDateHeader("Expires", 0);

    if (session.getAttribute("admin") == null) {

        response.sendRedirect(
            request.getContextPath() + "/admin-login.jsp"
        );

        return;
    }
%>
<!DOCTYPE html>
<html>
<head>

<title>Manage Categories</title>

<meta name="viewport" content="width=device-width, initial-scale=1">

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

</head>

<body class="bg-light">

	<div class="container mt-5">

		<div class="d-flex justify-content-between mb-4">

			<h2>Manage Categories</h2>

			<a href="<%=request.getContextPath()%>/admin-dashboard"
				class="btn btn-secondary"> Dashboard </a>

		</div>

		<%
		if ("added".equals(request.getParameter("success"))) {
		%>

		<div class="alert alert-success">Category added successfully!</div>

		<%
		}
		%>

		<%
		if ("duplicate".equals(request.getParameter("error"))) {
		%>

		<div class="alert alert-danger">Unable to add category. It may
			already exist.</div>

		<%
		}
		%>

		<%
		if ("invalid".equals(request.getParameter("error"))) {
		%>

		<div class="alert alert-warning">Please enter a valid category
			name.</div>

		<%
		}
		%>

		<div class="card shadow mb-4">

			<div class="card-body">

				<h4>Add New Category</h4>

				<form action="<%=request.getContextPath()%>/categories"
					method="post">

					<div class="mb-3">

						<label class="form-label"> Category Name </label> <input
							type="text" name="categoryName" class="form-control"
							maxlength="100" required>

					</div>

					<button type="submit" class="btn btn-primary">Add Category
					</button>

				</form>

			</div>

		</div>

		<div class="card shadow">

			<div class="card-body">

				<h4>Available Categories</h4>

				<table class="table table-bordered table-striped mt-3">

					<thead class="table-dark">

						<tr>
							<th>Category ID</th>
							<th>Category Name</th>
						</tr>

					</thead>

					<tbody>

						<%
						if (categories != null) {
							for (Category c : categories) {
						%>

						<tr>

							<td><%=c.getCategoryId()%></td>

							<td><%=c.getCategoryName()%></td>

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

</body>
</html>
