package com.exam.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.exam.model.Student;
import com.exam.util.DBConnection;
import com.exam.util.PasswordUtil;

public class StudentDAO {

	public boolean registerStudent(Student student) throws Exception {

		String sql = "INSERT INTO students " + "(name, email, password, phone) " + "VALUES (?, ?, ?, ?)";

		String hashedPassword = PasswordUtil.hashPassword(student.getPassword());

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setString(1, student.getName());
			ps.setString(2, student.getEmail());
			ps.setString(3, hashedPassword);
			ps.setString(4, student.getPhone());

			return ps.executeUpdate() == 1;

		} catch (SQLException e) {

			if ("23000".equals(e.getSQLState())) {
				return false;
			}

			throw e;
		}
	}

	public Student loginStudent(String email, String password) throws Exception {

		String sql = "SELECT * FROM students WHERE email = ?";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setString(1, email);

			try (ResultSet rs = ps.executeQuery()) {

				if (rs.next()) {

					String storedPassword = rs.getString("password");

					boolean valid = PasswordUtil.verifyPassword(password, storedPassword);

					if (valid) {

						Student student = new Student();

						student.setStudentId(rs.getInt("student_id"));

						student.setName(rs.getString("name"));

						student.setEmail(rs.getString("email"));

						student.setPhone(rs.getString("phone"));

						return student;
					}
				}
			}
		}

		return null;
	}
}
