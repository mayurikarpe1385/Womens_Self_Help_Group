<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ include file="language.jspf" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title><%=bundle.getString("register")%></title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
:root{
    --primary-maroon:#800020;
    --secondary-gold:#D4AF37;
    --accent-orange:#ff7e5f;
    --bg:#fffaf5;
}
body{background:var(--bg);font-family:Segoe UI;}
.topbar{
    background:white;padding:15px 30px;
    border-bottom:3px solid var(--primary-maroon);
    position:fixed;top:0;width:100%;
}
.brand{font-weight:800;color:var(--primary-maroon);}
.card-box{
    max-width:450px;margin:auto;background:white;
    padding:35px;border-radius:20px;
    box-shadow:0 15px 40px rgba(0,0,0,0.1);
}
.btn-main{
    background:linear-gradient(135deg,var(--primary-maroon),var(--accent-orange));
    color:white;border:none;border-radius:50px;padding:12px;font-weight:bold;
}
footer{
    background:var(--primary-maroon);
    color:white;text-align:center;padding:12px;margin-top:60px;
}
</style>
</head>

[]
<body>

<!-- TOP BAR -->
<div class="topbar d-flex justify-content-between align-items-center">
    <div class="brand">
        Mahalaxmi Bachat Gat
    </div>

    <!-- LANGUAGE SWITCH -->
    <div>
        <a href="?lang=en">English</a> |
        <a href="?lang=mr">मराठी</a>
    </div>
</div>

<!-- MAIN -->
<div class="container" style="margin-top:120px;">
<div class="row align-items-center">

<!-- LEFT -->
<div class="col-md-6">
    <h1>Mahalaxmi <br> Bachat Gat</h1>
    <p class="text-muted mt-3">
        <%=bundle.getString("manage_text")%>
    </p>
</div>

<!-- RIGHT FORM -->
<div class="col-md-6">

<div class="card-box">

<h4 class="text-center mb-3">
<%=bundle.getString("create_account")%>
</h4>

<form action="register" method="post">

<input type="text" name="name"
class="form-control mb-2"
placeholder="<%=bundle.getString("name")%>" required>

<input type="email" name="email"
class="form-control mb-2"
placeholder="<%=bundle.getString("email")%>" required>

<input type="text" name="phone"
class="form-control mb-2"
placeholder="<%=bundle.getString("phone")%>" required>

<button class="btn btn-main w-100">
<%=bundle.getString("register")%>
</button>

<p class="text-center mt-3">
<%=bundle.getString("already_account")%>
<a href="login.jsp"><%=bundle.getString("login")%></a>
</p>

</form>

</div>

</div>
</div>
</div>

<!-- FOOTER -->
<footer>
<p>Mahalaxmi Bachat Gat</p>
<small>© 2026</small>
</footer>

</body>
</html>