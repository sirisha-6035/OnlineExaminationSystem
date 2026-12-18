
package com.exam.servlet;

import java.io.IOException;

import com.exam.dao.CategoryDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/categories")
public class CategoryServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		if (session == null || session.getAttribute("admin") == null) {

			response.sendRedirect(request.getContextPath() + "/admin-login.jsp");

			return;
		}

		try {

			CategoryDAO dao = new CategoryDAO();

			request.setAttribute("categories", dao.getAllCategories());

			request.getRequestDispatcher("/WEB-INF/views/admin/categories.jsp").forward(request, response);

		} catch (Exception e) {

			log("Unable to load categories", e);

			response.sendError(500, "Unable to load categories");
		}
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		if (session == null || session.getAttribute("admin") == null) {

			response.sendError(HttpServletResponse.SC_FORBIDDEN);

			return;
		}

		String name = request.getParameter("categoryName");

		if (name == null || name.trim().isEmpty() || name.trim().length() > 100) {

			response.sendRedirect(request.getContextPath() + "/categories?error=invalid");

			return;
		}

		try {

			CategoryDAO dao = new CategoryDAO();

			dao.addCategory(name.trim());

			response.sendRedirect(request.getContextPath() + "/categories?success=added");

		} catch (Exception e) {

			log("Unable to add category", e);

			response.sendRedirect(request.getContextPath() + "/categories?error=duplicate");
		}
	}
}
