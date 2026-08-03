package com.example.demo;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    public static Connection getConnection() {

        Connection con = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/bachat_gat",
                "root",
                ""
            );

            System.out.println("✅ DB CONNECTED");

        } catch (Exception e) {
            System.out.println("❌ DB ERROR");
            e.printStackTrace();
        }

        return con;
    }
}