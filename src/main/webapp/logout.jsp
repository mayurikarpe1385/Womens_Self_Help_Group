<%@ page contentType="text/html;charset=UTF-8" %>

<%
    // Remove all session attributes
    session.invalidate();

    // Redirect to login page
    response.sendRedirect("login.jsp");
%>