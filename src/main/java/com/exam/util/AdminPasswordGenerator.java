package com.exam.util;

public class AdminPasswordGenerator {

	public static void main(String[] args) throws Exception {

		String password = "Admin@123";

		String hashedPassword = PasswordUtil.hashPassword(password);

		System.out.println("Admin password hash:");
		System.out.println(hashedPassword);
	}
}