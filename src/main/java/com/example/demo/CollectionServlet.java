package com.example.demo;

import java.io.IOException;
import java.sql.*;
import java.sql.Date;
import java.time.LocalDate;
import java.util.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/collections")
public class CollectionServlet extends HttpServlet {

    private Connection getConnection() throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection("jdbc:mysql://localhost:3306/bachat_gat", "root", "");
    }

    private void loadData(HttpServletRequest request, int month) throws Exception {
        Connection con = getConnection();

        // 1. Fetch Collections for selected month
        String sql = "SELECT c.id, m.name, m.id as mid, c.amount, c.date " +
                     "FROM collections c " +
                     "JOIN members m ON c.member_id = m.id " +
                     "WHERE MONTH(c.date)=? ORDER BY c.date DESC";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setInt(1, month);
        ResultSet rs = ps.executeQuery();

        List<Map<String,Object>> list = new ArrayList<>();
        while (rs.next()) {
            Map<String,Object> row = new HashMap<>();
            row.put("id", rs.getInt("id"));
            row.put("mid", rs.getInt("mid"));
            row.put("name", rs.getString("name"));
            row.put("amount", rs.getDouble("amount"));
            row.put("date", rs.getDate("date"));
            list.add(row);
        }
        request.setAttribute("list", list);

        // 2. Fetch All Members for the Dropdown
        Statement st = con.createStatement();
        ResultSet rs2 = st.executeQuery("SELECT id, name FROM members");
        List<Map<String,Object>> members = new ArrayList<>();
        while (rs2.next()) {
            Map<String,Object> m = new HashMap<>();
            m.put("id", rs2.getInt("id"));
            m.put("name", rs2.getString("name"));
            members.add(m);
        }
        request.setAttribute("members", members);
        con.close();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {

            String m = request.getParameter("month");

            int month = (m == null || m.isEmpty())
                    ? LocalDate.now().getMonthValue()
                    : Integer.parseInt(m);

            // DELETE ACTION
            String action = request.getParameter("action");
            if ("delete".equals(action)) {

                int id = Integer.parseInt(request.getParameter("id"));

                Connection con = getConnection();
                PreparedStatement ps = con.prepareStatement(
                        "DELETE FROM collections WHERE id=?"
                );
                ps.setInt(1, id);
                ps.executeUpdate();
                con.close();

                // 🔥 stay on same month after delete
                response.sendRedirect("collections?month=" + month);
                return;
            }

            // 🔥 IMPORTANT: THIS PREVENTS "NEW PAGE FEEL"
            loadData(request, month);
            request.setAttribute("selectedMonth", month);

            request.getRequestDispatcher("collections.jsp").forward(request, response);
            return;

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String id = request.getParameter("id");
            int memberId = Integer.parseInt(request.getParameter("member_id"));
            double amount = Double.parseDouble(request.getParameter("amount"));
            String dateStr = request.getParameter("date");
            
            // Extract month from date to stay on the same page after save
            int currentMonth = Integer.parseInt(dateStr.split("-")[1]);

            Connection con = getConnection();
            if (id == null || id.isEmpty()) {
                PreparedStatement ps = con.prepareStatement("INSERT INTO collections(member_id,amount,date) VALUES(?,?,?)");
                ps.setInt(1, memberId);
                ps.setDouble(2, amount);
                ps.setDate(3, Date.valueOf(dateStr));
                ps.executeUpdate();
            } else {
                PreparedStatement ps = con.prepareStatement("UPDATE collections SET member_id=?,amount=?,date=? WHERE id=?");
                ps.setInt(1, memberId);
                ps.setDouble(2, amount);
                ps.setDate(3, Date.valueOf(dateStr));
                ps.setInt(4, Integer.parseInt(id));
                ps.executeUpdate();
            }
            con.close();
            response.sendRedirect("collections?month=" + currentMonth);
        } catch (Exception e) { e.printStackTrace(); }
    }
}
