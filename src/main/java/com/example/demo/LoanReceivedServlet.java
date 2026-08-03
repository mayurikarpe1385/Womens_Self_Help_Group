package com.example.demo;

import java.io.IOException;
import java.sql.*;
import java.sql.Date;
import java.util.*;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/loanReceived")
public class LoanReceivedServlet extends HttpServlet {

    private Connection getConnection() throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/bachat_gat",
            "root", ""
        );
    }

    private void loadData(HttpServletRequest request) {

        List<Map<String,Object>> list = new ArrayList<>();
        List<Map<String,Object>> givenList = new ArrayList<>();

        try {
            Connection con = getConnection();

            // 🔹 DROPDOWN DATA (LOAN GIVEN)
            String givenSql = "SELECT id, person_name, amount FROM loans WHERE loan_type='GIVEN'";
            ResultSet gRs = con.createStatement().executeQuery(givenSql);

            while(gRs.next()){
                Map<String,Object> m = new HashMap<>();
                m.put("id", gRs.getInt("id"));
                m.put("name", gRs.getString("person_name"));
                m.put("amount", gRs.getDouble("amount"));
                givenList.add(m);
            }

            // 🔹 TABLE DATA
            String sql = "SELECT * FROM loans WHERE loan_type='GIVEN'";
            ResultSet rs = con.createStatement().executeQuery(sql);

            while(rs.next()){
                Map<String,Object> row = new HashMap<>();

                double amount = rs.getDouble("amount");
                double interest = rs.getDouble("interest");

                // NULL SAFE
                double paid = rs.getObject("paid_amount") != null
                        ? rs.getDouble("paid_amount") : 0;

                double total = amount + (amount * interest / 100);
                double balance = total - paid;

                row.put("id", rs.getInt("id"));
                row.put("name", rs.getString("person_name"));
                row.put("amount", amount);
                row.put("interest", interest);
                row.put("paid", paid);
                row.put("total", total);
                row.put("balance", balance);
                row.put("date", rs.getDate("date"));
                row.put("received_date", rs.getDate("received_date"));

                list.add(row);
            }

            con.close();

        } catch(Exception e){
            e.printStackTrace();
        }

        request.setAttribute("list", list);
        request.setAttribute("givenList", givenList);
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        loadData(request);
        request.getRequestDispatcher("loanReceived.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {

            int loanId = Integer.parseInt(request.getParameter("loan_id"));
            double paid = Double.parseDouble(request.getParameter("paid"));
            String rDate = request.getParameter("received_date");

            Connection con = getConnection();

            PreparedStatement ps = con.prepareStatement(
                "UPDATE loans SET paid_amount = IFNULL(paid_amount,0) + ?, received_date=? WHERE id=?"
            );

            ps.setDouble(1, paid);
            ps.setDate(2, Date.valueOf(rDate));
            ps.setInt(3, loanId);

            ps.executeUpdate();

            con.close();

            response.sendRedirect(request.getContextPath() + "/loanReceived");

        } catch(Exception e){
            e.printStackTrace();
        }
    }
}