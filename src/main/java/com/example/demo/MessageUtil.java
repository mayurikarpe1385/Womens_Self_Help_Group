package com.example.demo;

import java.util.*;

import jakarta.servlet.http.HttpSession;

public class MessageUtil {

    public static ResourceBundle getBundle(HttpSession session) {

        String lang = (String) session.getAttribute("lang");

        if (lang == null) {
            lang = "en"; // default language
        }

        Locale locale;

        if (lang.equals("mr")) {
            locale = new Locale("mr", "IN");
        } else {
            locale = new Locale("en", "US");
        }

        return ResourceBundle.getBundle("messages", locale);
    }
}