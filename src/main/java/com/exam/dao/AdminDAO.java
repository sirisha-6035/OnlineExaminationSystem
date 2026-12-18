package com.exam.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.exam.model.Admin;
import com.exam.util.DBConnection;
import com.exam.util.PasswordUtil;

public class AdminDAO {

	public Admin loginAdmin(String email, String password) throws Exception {

		String sql = "SELECT * FROM admins WHERE email = ?";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setString(1, email);

			try (ResultSet rs = ps.executeQuery()) {

				if (rs.next()) {

					String storedPassword = rs.getString("password");

					boolean valid = PasswordUtil.verifyPassword(password, storedPassword);

					if (valid) {

						Admin admin = new Admin();

						admin.setAdminId(rs.getInt("admin_id"));

						admin.setName(rs.getString("name"));

						admin.setEmail(rs.getString("email"));

						return admin;
					}
				}
			}
		}

		return null;
	}
}
