package com.exam.servlet;

import java.io.IOException;

import com.exam.dao.StudentDAO;
import com.exam.model.Student;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		request.setCharacterEncoding("UTF-8");

		String name = request.getParameter("name");
		String email = request.getParameter("email");
		String phone = request.getParameter("phone");
		String password = request.getParameter("password");

		name = name == null ? "" : name.trim();
		email = email == null ? "" : email.trim().toLowerCase();
		phone = phone == null ? "" : phone.trim();

		if (name.isEmpty() || email.isEmpty() || phone.isEmpty() || password == null || password.length() < 8) {

			request.setAttribute("error", "Please enter valid registration details.");

			request.getRequestDispatcher("register.jsp").forward(request, response);

			return;
		}

		try {

			Student student = new Student(name, email, password, phone);

			StudentDAO dao = new StudentDAO();

			boolean status = dao.registerStudent(student);

			if (status) {

				response.sendRedirect(request.getContextPath() + "/login.jsp?registered=success");

			} else {

				request.setAttribute("error", "This email is already registered.");

				request.getRequestDispatcher("register.jsp").forward(request, response);
			}

		} catch (Exception e) {

			log("Student registration failed", e);

			request.setAttribute("error", "Registration failed. Please try again.");

			request.getRequestDispatcher("register.jsp").forward(request, response);
		}
	}
}
