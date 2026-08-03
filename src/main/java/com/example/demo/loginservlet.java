package com.example.demo;

import java.io.IOException;
import java.sql.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/login")
public class loginservlet extends HttpServlet {

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String email = request.getParameter("email");
		String phone = request.getParameter("phone");

		HttpSession session = request.getSession();

		try {
			Connection con = DBConnection.getConnection();

			// 🔴 CHECK ADMIN EXISTS
			PreparedStatement check = con.prepareStatement("SELECT * FROM users");
			ResultSet rsCheck = check.executeQuery();

			if (!rsCheck.next()) {
				// ❌ No admin
				session.setAttribute("error", "⚠ Please register first!");
				response.sendRedirect("login.jsp"); // stay on login
				return;
			}

			// 🔴 LOGIN CHECK
			PreparedStatement ps = con.prepareStatement(
				"SELECT * FROM users WHERE email=? AND phone=?"
			);

			ps.setString(1, email);
			ps.setString(2, phone);

			ResultSet rs = ps.executeQuery();

			if (rs.next()) {

				session.setAttribute("name", rs.getString("name"));

				session.removeAttribute("error");

				String context = request.getContextPath();
				response.sendRedirect(request.getContextPath() + "/adminDashboard");

			} else {
				session.setAttribute("error", "❌ Invalid Email or Phone");
				response.sendRedirect("login.jsp");
			}

		} catch (Exception e) {
			e.printStackTrace();
			session.setAttribute("error", "Server Error");
			response.sendRedirect("login.jsp");
		}
	}
}