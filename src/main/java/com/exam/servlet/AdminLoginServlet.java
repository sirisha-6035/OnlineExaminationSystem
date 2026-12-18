package com.exam.servlet;

import java.io.IOException;

import com.exam.dao.AdminDAO;
import com.exam.model.Admin;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin-login")
public class AdminLoginServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String email = request.getParameter("email");
		String password = request.getParameter("password");

		email = email == null ? "" : email.trim().toLowerCase();

		if (email.isEmpty() || password == null || password.isEmpty()) {

			request.setAttribute("error", "Please enter email and password.");

			request.getRequestDispatcher("admin-login.jsp").forward(request, response);

			return;
		}

		try {

			AdminDAO dao = new AdminDAO();

			Admin admin = dao.loginAdmin(email, password);

			if (admin != null) {

				HttpSession oldSession = request.getSession(false);

				if (oldSession != null) {
					oldSession.invalidate();
				}

				HttpSession session = request.getSession(true);

				session.setAttribute("admin", admin);

				session.setMaxInactiveInterval(30 * 60);

				response.sendRedirect(request.getContextPath() + "/admin-dashboard");

			} else {

				request.setAttribute("error", "Invalid admin email or password.");

				request.getRequestDispatcher("admin-login.jsp").forward(request, response);
			}

		} catch (Exception e) {

			log("Admin login failed", e);

			request.setAttribute("error", "Unable to login. Please try again.");

			request.getRequestDispatcher("admin-login.jsp").forward(request, response);
		}
	}
}
