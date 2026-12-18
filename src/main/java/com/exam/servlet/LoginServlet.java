package com.exam.servlet;

import java.io.IOException;

import com.exam.dao.StudentDAO;
import com.exam.model.Student;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		request.setCharacterEncoding("UTF-8");

		String email = request.getParameter("email");
		String password = request.getParameter("password");

		email = email == null ? "" : email.trim().toLowerCase();

		if (email.isEmpty() || password == null || password.isEmpty()) {

			request.setAttribute("error", "Please enter email and password.");

			request.getRequestDispatcher("login.jsp").forward(request, response);

			return;
		}

		try {

			StudentDAO dao = new StudentDAO();

			Student student = dao.loginStudent(email, password);

			if (student != null) {

				HttpSession session = request.getSession();

				// Protect against session fixation.
				request.changeSessionId();

				session.setAttribute("student", student);

				session.setMaxInactiveInterval(30 * 60);

				response.sendRedirect(request.getContextPath() + "/dashboard");

			} else {

				request.setAttribute("error", "Invalid email or password.");

				request.getRequestDispatcher("login.jsp").forward(request, response);
			}

		} catch (Exception e) {

			log("Login failed", e);

			request.setAttribute("error", "Unable to login. Please try again.");

			request.getRequestDispatcher("login.jsp").forward(request, response);
		}
	}
}
