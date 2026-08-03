package com.example.demo;

import java.io.IOException;
import java.sql.*;
import java.util.*;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/members")
public class MemberServlet extends HttpServlet {

    private Connection getConnection() throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/bachat_gat",
            "root",
            ""   // your password
        );
    }

    // ✅ LOAD DATA (ALWAYS CALLED)
    private List<Map<String,Object>> getMembers() throws Exception {

        Connection con = getConnection();
        Statement st = con.createStatement();
        ResultSet rs = st.executeQuery("SELECT * FROM members ORDER BY id DESC");

        List<Map<String,Object>> list = new ArrayList<>();

        while(rs.next()){
            Map<String,Object> row = new HashMap<>();
            row.put("id", rs.getInt("id"));
            row.put("name", rs.getString("name"));
            row.put("phone", rs.getString("phone"));
            row.put("email", rs.getString("email"));
            row.put("date", rs.getDate("date"));
            list.add(row);
        }

        con.close();
        return list;
    }

    // ✅ GET (ALWAYS LOAD TABLE)
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {

            String action = request.getParameter("action");

            // DELETE
            if ("delete".equals(action)) {
                int id = Integer.parseInt(request.getParameter("id"));

                Connection con = getConnection();
                PreparedStatement ps = con.prepareStatement(
                        "DELETE FROM members WHERE id=?");
                ps.setInt(1, id);
                ps.executeUpdate();
                con.close();

                // 🔥 redirect after delete
                response.sendRedirect("members");
                return;
            }

            // LOAD TABLE
            request.setAttribute("list", getMembers());

            request.getRequestDispatcher("manageMembers.jsp")
                   .forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("ERROR: " + e.getMessage());
        }
    }

    // ✅ POST (INSERT / UPDATE)
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("id");
        String name = request.getParameter("name");
        String phone = request.getParameter("phone");
        String email = request.getParameter("email");

        try {

            Connection con = getConnection();

            if (id == null || id.isEmpty()) {

                PreparedStatement ps = con.prepareStatement(
                        "INSERT INTO members(name,phone,email,date) VALUES(?,?,?,CURDATE())"
                );

                ps.setString(1, name);
                ps.setString(2, phone);
                ps.setString(3, email);
                ps.executeUpdate();

            } else {

                PreparedStatement ps = con.prepareStatement(
                        "UPDATE members SET name=?,phone=?,email=? WHERE id=?"
                );

                ps.setString(1, name);
                ps.setString(2, phone);
                ps.setString(3, email);
                ps.setInt(4, Integer.parseInt(id));
                ps.executeUpdate();
            }

            con.close();

            // 🔥🔥 IMPORTANT FIX
            // NO FORWARD → ONLY REDIRECT
            response.sendRedirect("members");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("ERROR: " + e.getMessage());
        }
    }
}