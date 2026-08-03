package com.example.demo;

import java.io.IOException;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/language")
public class LanguageServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        String lang = request.getParameter("lang");

        HttpSession session = request.getSession();
        session.setAttribute("lang", lang);

        // redirect back to same page
        response.sendRedirect(request.getHeader("referer"));
    }
}