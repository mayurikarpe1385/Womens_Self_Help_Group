package com.example.demo;

import java.io.IOException;
import java.sql.*;
import java.util.*;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/orders")
public class OrdersServlet extends HttpServlet {

    private Connection getConnection() throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/bachat_gat",
            "root", ""
        );
    }

    // 🔥 LOAD DATA METHOD
    private void loadData(HttpServletRequest request){
        List<Map<String,Object>> list = new ArrayList<>();

        try{
            Connection con = getConnection();

            ResultSet rs = con.createStatement().executeQuery("SELECT * FROM orders");

            while(rs.next()){
                Map<String,Object> row = new HashMap<>();
                row.put("id", rs.getInt("id"));
                row.put("customer_name", rs.getString("customer_name"));
                row.put("item_name", rs.getString("item_name"));
                row.put("quantity", rs.getDouble("quantity"));
                row.put("total", rs.getDouble("total"));
                row.put("status", rs.getString("status"));
                list.add(row);
            }

            con.close();

        }catch(Exception e){
            e.printStackTrace();
        }

        request.setAttribute("list", list);
    }

    // ✅ 👉 ADD HERE
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        try {
            Connection con = getConnection();

            // 🔥 ACTION PART
            if (action != null) {

                int id = Integer.parseInt(request.getParameter("id"));

                if ("complete".equals(action)) {
                    PreparedStatement ps = con.prepareStatement(
                        "UPDATE orders SET status='Completed' WHERE id=?"
                    );
                    ps.setInt(1, id);
                    ps.executeUpdate();
                }

                if ("delete".equals(action)) {
                    PreparedStatement ps = con.prepareStatement(
                        "DELETE FROM orders WHERE id=?"
                    );
                    ps.setInt(1, id);
                    ps.executeUpdate();
                }

                con.close();

                // 🔥 THIS LINE FIXES YOUR PROBLEM
                response.sendRedirect(request.getContextPath() + "/orders");
                return;
            }

            // 🔥 NORMAL LOAD
            loadData(request);
            request.getRequestDispatcher("orders.jsp").forward(request, response);

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // POST (ADD / EDIT)
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try{
            Connection con = getConnection();

            String id = request.getParameter("id");
            String name = request.getParameter("customer_name");
            String item = request.getParameter("item_name");
            String date = request.getParameter("order_date");

            double price = Double.parseDouble(request.getParameter("price"));
            double qty = Double.parseDouble(request.getParameter("quantity"));
            double total = Double.parseDouble(request.getParameter("total"));

            if(id == null || id.isEmpty()){

                PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO orders(customer_name,item_name,price,quantity,total,order_date,status) VALUES(?,?,?,?,?,?,?)"
                );

                ps.setString(1, name);
                ps.setString(2, item);
                ps.setDouble(3, price);
                ps.setDouble(4, qty);
                ps.setDouble(5, total);
                ps.setDate(6, java.sql.Date.valueOf(date));
                ps.setString(7, "Pending");

                ps.executeUpdate();

            } else {

                PreparedStatement ps = con.prepareStatement(
                    "UPDATE orders SET customer_name=?,item_name=?,price=?,quantity=?,total=? WHERE id=?"
                );

                ps.setString(1, name);
                ps.setString(2, item);
                ps.setDouble(3, price);
                ps.setDouble(4, qty);
                ps.setDouble(5, total);
                ps.setInt(6, Integer.parseInt(id));

                ps.executeUpdate();
            }

            con.close();

            // ✅ IMPORTANT FIX
            response.sendRedirect(request.getContextPath() + "/orders");

        }catch(Exception e){
            e.printStackTrace();

            response.setContentType("text/html");
            response.getWriter().println("<h3>Error:</h3>");
            response.getWriter().println("<pre>" + e.getMessage() + "</pre>");
        }
    }
}