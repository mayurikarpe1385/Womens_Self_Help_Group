package com.example.demo;

import java.io.IOException;
import java.sql.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String name = request.getParameter("name");
		String email = request.getParameter("email");
		String phone = request.getParameter("phone");

		try {
			Connection con = DBConnection.getConnection();

			String sql = "INSERT INTO users(name,email,phone,role) VALUES(?,?,?,?)";

			PreparedStatement ps = con.prepareStatement(sql);

			ps.setString(1, name);
			ps.setString(2, email);
			ps.setString(3, phone);
			ps.setString(4, "admin");

			ps.executeUpdate();

			response.sendRedirect("login.jsp");

		} catch (Exception e) {
			e.printStackTrace();
			response.getWriter().println("Error");
		}
	}
}