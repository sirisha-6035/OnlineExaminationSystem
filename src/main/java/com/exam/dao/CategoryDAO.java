
package com.exam.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.exam.model.Category;
import com.exam.util.DBConnection;

public class CategoryDAO {

	// ADD CATEGORY
	public boolean addCategory(String name) throws Exception {

		String sql = "INSERT INTO categories(category_name) VALUES(?)";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setString(1, name);

			return ps.executeUpdate() == 1;
		}
	}

	// VIEW ALL CATEGORIES
	public List<Category> getAllCategories() throws Exception {

		List<Category> list = new ArrayList<>();

		String sql = "SELECT * FROM categories ORDER BY category_id";

		try (Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql);
				ResultSet rs = ps.executeQuery()) {

			while (rs.next()) {

				Category category = new Category();

				category.setCategoryId(rs.getInt("category_id"));

				category.setCategoryName(rs.getString("category_name"));

				list.add(category);
			}
		}

		return list;
	}
}
