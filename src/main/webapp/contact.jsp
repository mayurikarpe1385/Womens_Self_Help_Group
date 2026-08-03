<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="language.jspf" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title><%=bundle.getString("contact")%> | Mahalaxmi Bachat Gat</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<style>
/* SAME DESIGN - NO CHANGE */
:root{
    --primary-maroon:#800020;
    --secondary-gold:#D4AF37;
    --accent-orange:#ff7e5f;
    --bg:#fffaf5;
}
body{font-family:Segoe UI;background:var(--bg);}
.navbar{background:white;border-bottom:2px solid var(--primary-maroon);}
.brand{font-weight:800;color:var(--primary-maroon);}
.btn-main{
    background:linear-gradient(135deg,var(--primary-maroon),var(--accent-orange));
    color:white;border:none;border-radius:50px;padding:8px 18px;font-weight:bold;font-size:14px;
}
.btn-main:hover{transform:scale(1.05);box-shadow:0 5px 15px rgba(128,0,32,0.3);color:white;}
.hero-text{
    font-size:70px;font-weight:800;color:rgba(128,0,32,0.12);
    text-align:center;margin-top:120px;
}
.hero-text span{display:block;font-size:50px;color:rgba(212,175,55,0.25);}
.contact-box{
    background:white;border-radius:20px;padding:30px;
    box-shadow:0 10px 25px rgba(0,0,0,0.1);
    text-align:center;border-bottom:5px solid var(--secondary-gold);
    height:160px;display:flex;flex-direction:column;justify-content:center;
}
.contact-box:hover{
    border-bottom:5px solid var(--primary-maroon);
    transform:translateY(-5px);transition:0.3s;
}
.icon{font-size:30px;color:var(--primary-maroon);margin-bottom:10px;}
footer{background:var(--primary-maroon);color:white;padding:15px;text-align:center;margin-top:50px;}
</style>
</head>


<body>

<!-- 🔴 NAVBAR -->
<nav class="navbar navbar-expand-lg fixed-top">
<div class="container">

    <span class="brand fs-4">
        <i class="fa fa-hand-holding-heart"></i> Mahalaxmi Bachat Gat
    </span>

    <div class="d-flex gap-2">
        <a href="index.jsp" class="btn btn-main"><%=bundle.getString("home")%></a>
        <a href="gallery.jsp" class="btn btn-main"><%=bundle.getString("gallery")%></a>
        <a href="about.jsp" class="btn btn-main"><%=bundle.getString("about")%></a>
        <a href="contact.jsp" class="btn btn-main"><%=bundle.getString("contact")%></a>
        <a href="login.jsp" class="btn btn-main"><%=bundle.getString("login")%></a>

        
    </div>

</div>
</nav>

<!-- 🔴 HERO -->
<div class="hero-text">
    <%=bundle.getString("contact")%> <span><%=bundle.getString("us")%></span>
</div>

<p class="text-center text-muted mt-2">
    <%=bundle.getString("contact.desc")%>
</p>

<!-- 🔴 CONTACT INFO -->
<div class="container mt-5">
<div class="row g-4 text-center">

    <div class="col-md-4">
        <div class="contact-box">
            <div class="icon"><i class="fa fa-map-marker-alt"></i></div>
            <h5><%=bundle.getString("address")%></h5>
            <p>Kolhapur, Maharashtra</p>
        </div>
    </div>

    <div class="col-md-4">
        <div class="contact-box">
            <div class="icon"><i class="fa fa-phone"></i></div>
            <h5><%=bundle.getString("phoneLabel")%></h5>
            <p>+91 9876543210</p>
        </div>
    </div>

    <div class="col-md-4">
        <div class="contact-box">
            <div class="icon"><i class="fa fa-envelope"></i></div>
            <h5><%=bundle.getString("emailLabel")%></h5>
            <p>mahalaxmibachatgat@gmail.com</p>
        </div>
    </div>

</div>
</div>

<!-- 🔴 ABOUT CONTACT -->
<div class="container mt-5">
    <div class="contact-box">

        <h4 class="mb-3"><%=bundle.getString("helpTitle")%></h4>

        <p class="text-muted">
            <%=bundle.getString("help.desc")%>
        </p>

    </div>
</div>

<!-- 🔴 WORKING HOURS -->
<div class="container mt-4">
    <div class="contact-box">

        <h5><i class="fa fa-clock"></i> <%=bundle.getString("workingHours")%></h5>

        <p class="text-muted mt-2">
            <%=bundle.getString("timing")%>
        </p>

    </div>
</div>

<!-- 🔴 SERVICES -->
<div class="container mt-4">
<div class="row g-4 text-center">

    <div class="col-md-4">
        <div class="contact-box">
            <i class="fa fa-store icon"></i>
            <h5><%=bundle.getString("business")%></h5>
            <p class="text-muted"><%=bundle.getString("business.desc")%></p>
        </div>
    </div>

    <div class="col-md-4">
        <div class="contact-box">
            <i class="fa fa-piggy-bank icon"></i>
            <h5><%=bundle.getString("savings")%></h5>
            <p class="text-muted"><%=bundle.getString("savings.desc")%></p>
        </div>
    </div>

    <div class="col-md-4">
        <div class="contact-box">
            <i class="fa fa-money-bill icon"></i>
            <h5><%=bundle.getString("loan")%></h5>
            <p class="text-muted"><%=bundle.getString("loan.desc")%></p>
        </div>
    </div>

</div>
</div>

<!-- 🔴 SOCIAL -->
<div class="container mt-4 text-center">
    <div class="contact-box">

        <h5><%=bundle.getString("connect")%></h5>

        <div class="mt-3">
            <i class="fa-brands fa-facebook fs-3 mx-2"></i>
            <i class="fa-brands fa-whatsapp fs-3 mx-2"></i>
            <i class="fa-brands fa-instagram fs-3 mx-2"></i>
        </div>

    </div>
</div>

<!-- 🔴 FOOTER -->
<footer>
    <p class="mb-0"><%=bundle.getString("footer.title")%></p>
    <small><%=bundle.getString("footer.copy")%></small>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>