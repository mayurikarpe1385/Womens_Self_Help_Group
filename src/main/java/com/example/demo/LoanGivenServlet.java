package com.example.demo;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import java.sql.Date;
import java.util.*;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/loanGiven")
public class LoanGivenServlet extends HttpServlet {

    private Connection getConnection() throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/bachat_gat",
            "root", ""
        );
    }

    // LOAD DATA
    private void loadData(HttpServletRequest request) {

        List<Map<String,Object>> list = new ArrayList<>();

        try {
            Connection con = getConnection();

            String sql = "SELECT id, person_name, amount, interest, date " +
                         "FROM loans WHERE loan_type='GIVEN' ORDER BY date DESC";

            ResultSet rs = con.createStatement().executeQuery(sql);

            while(rs.next()){
                Map<String,Object> row = new HashMap<>();
                row.put("id", rs.getInt("id"));
                row.put("name", rs.getString("person_name"));
                row.put("amount", rs.getDouble("amount"));
                row.put("interest", rs.getDouble("interest"));
                row.put("date", rs.getDate("date"));
                list.add(row);
            }

            con.close();

        } catch(Exception e){
            e.printStackTrace();
        }

        request.setAttribute("list", list);
    }

    // GET
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        loadData(request);
        request.getRequestDispatcher("loanGiven.jsp").forward(request, response);
    }

    // POST (ADD + UPDATE)
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        try {

            String id = request.getParameter("id");
            String name = request.getParameter("person_name");
            String amountStr = request.getParameter("amount");
            String interestStr = request.getParameter("interest");
            String dateStr = request.getParameter("date");

            // ✅ VALIDATION
            if(name == null || name.isEmpty() ||
               amountStr == null || amountStr.isEmpty() ||
               interestStr == null || interestStr.isEmpty() ||
               dateStr == null || dateStr.isEmpty()){

                out.println("<h3 style='color:red'>All fields are required!</h3>");
                return;
            }

            double amount = Double.parseDouble(amountStr);
            double interest = Double.parseDouble(interestStr);

            Connection con = getConnection();

            if(id == null || id.isEmpty()){

                PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO loans(person_name,amount,interest,loan_type,date) VALUES(?,?,?,?,?)"
                );

                ps.setString(1, name);
                ps.setDouble(2, amount);
                ps.setDouble(3, interest);
                ps.setString(4, "GIVEN");
                ps.setDate(5, Date.valueOf(dateStr));

                ps.executeUpdate();

            } else {

                PreparedStatement ps = con.prepareStatement(
                    "UPDATE loans SET person_name=?,amount=?,interest=?,date=? WHERE id=?"
                );

                ps.setString(1, name);
                ps.setDouble(2, amount);
                ps.setDouble(3, interest);
                ps.setDate(4, Date.valueOf(dateStr));
                ps.setInt(5, Integer.parseInt(id));

                ps.executeUpdate();
            }

            con.close();

            // ✅ REDIRECT FIX (MAIN)
            response.sendRedirect(request.getContextPath() + "/loanGiven");

        } catch(Exception e){
            e.printStackTrace();
            out.println("<h2 style='color:red'>ERROR: " + e.getMessage() + "</h2>");
        }
    }
}