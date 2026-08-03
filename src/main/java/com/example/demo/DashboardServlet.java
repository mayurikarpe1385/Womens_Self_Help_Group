package com.example.demo;

import java.io.IOException;
import java.sql.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/adminDashboard")
public class DashboardServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int members = 0;
        double collection = 0;
        double loans = 0;
        int loanCount = 0;
        int pendingOrders = 0;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/bachat_gat",
                    "root",
                    ""
            );

            // 🔹 Members Count
            ResultSet rs1 = con.createStatement()
                    .executeQuery("SELECT COUNT(*) FROM members");
            if (rs1.next()) members = rs1.getInt(1);

            // 🔹 Total Collection
            ResultSet rs2 = con.createStatement()
                    .executeQuery("SELECT IFNULL(SUM(amount),0) FROM collections");
            if (rs2.next()) collection = rs2.getDouble(1);

            // 🔹 Total Loans Amount
            ResultSet rs3 = con.createStatement()
                    .executeQuery("SELECT IFNULL(SUM(amount),0) FROM loans");
            if (rs3.next()) loans = rs3.getDouble(1);

            // 🔥 FIX HERE (NO status column)
            // Count ONLY GIVEN loans
            ResultSet rs4 = con.createStatement()
                    .executeQuery("SELECT COUNT(*) FROM loans WHERE loan_type='GIVEN'");
            if (rs4.next()) loanCount = rs4.getInt(1);

            // 🔹 Pending Orders
            ResultSet rs5 = con.createStatement()
                    .executeQuery("SELECT COUNT(*) FROM orders WHERE status='pending'");
            if (rs5.next()) pendingOrders = rs5.getInt(1);

            // 🔹 Send to JSP
            request.setAttribute("members", members);
            request.setAttribute("collection", collection);
            request.setAttribute("loans", loans);
            request.setAttribute("loanCount", loanCount);
            request.setAttribute("orders", pendingOrders);

            con.close();

            request.getRequestDispatcher("adminDashboard.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.setContentType("text/html");
            response.getWriter().println("<h3>Error: " + e.getMessage() + "</h3>");
        }
    }
}