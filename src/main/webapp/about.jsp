<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="language.jspf" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title><%=bundle.getString("about")%> | Mahalaxmi Bachat Gat</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<style>
/* SAME CSS — NO CHANGE */
:root{
    --primary-maroon:#800020;
    --secondary-gold:#D4AF37;
    --accent-orange:#ff7e5f;
    --bg:#fffaf5;
}
body{font-family:Segoe UI;background:var(--bg);}
.navbar{background:white;border-bottom:2px solid var(--primary-maroon);}
.brand{font-weight:800;color:var(--primary-maroon);}
.btn-main{background:linear-gradient(135deg,var(--primary-maroon),var(--accent-orange));color:white;border:none;border-radius:50px;padding:8px 18px;font-weight:bold;font-size:14px;}
.btn-main:hover{transform:scale(1.05);box-shadow:0 5px 15px rgba(128,0,32,0.3);color:white;}
.hero-text{font-size:55px;font-weight:800;color:var(--primary-maroon);text-align:center;}
.hero-text span{color:var(--secondary-gold);}
.section{padding:120px 0 60px;}
.card-ui{background:white;border-radius:20px;padding:30px;box-shadow:0 10px 25px rgba(0,0,0,0.1);margin-top:20px;height:100%;display:flex;flex-direction:column;justify-content:center;border-bottom:5px solid var(--secondary-gold);}
.card-ui:hover{border-bottom:5px solid var(--primary-maroon);transform:translateY(-5px);transition:0.3s;}
.about-img{width:80%;border-radius:20px;}
footer{background:var(--primary-maroon);color:white;padding:15px;text-align:center;}
</style>

</head>


<body>

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg fixed-top">
<div class="container">

    <span class="brand fs-4">
	<i class="fa fa-hand-holding-heart"></i>
	<%=bundle.getString("brand.name")%>
</span>
    <div class="d-flex gap-2 flex-wrap">
        <a href="index.jsp" class="btn btn-main"><%=bundle.getString("home")%></a>
        <a href="gallery.jsp" class="btn btn-main"><%=bundle.getString("gallery")%></a>
        <a href="about.jsp" class="btn btn-main"><%=bundle.getString("about")%></a>
        <a href="contact.jsp" class="btn btn-main"><%=bundle.getString("contact")%></a>
        <a href="login.jsp" class="btn btn-main"><%=bundle.getString("login")%></a>

        
    </div>

</div>
</nav>

<!-- ABOUT SECTION -->
<section class="section">
<div class="container text-center">

    <div class="hero-text">
        <%=bundle.getString("about")%> <span><%=bundle.getString("us")%></span>
    </div>

    <p class="text-muted mb-4"><%=bundle.getString("footer.title")%></p>

    <div class="row align-items-center">

        <div class="col-md-6 text-center mb-4">
            <img src="images/about.jpeg" class="about-img">
        </div>

        <div class="col-md-6">
            <div class="card-ui">

                <p><%=bundle.getString("about.p1")%></p>
                <p><%=bundle.getString("about.p2")%></p>
                <p><%=bundle.getString("about.p3")%></p>
                <p><%=bundle.getString("about.p4")%></p>

                <p class="fw-bold mt-3" style="color:var(--primary-maroon);">
                    <%=bundle.getString("about.tagline")%>
                </p>

            </div>
        </div>

    </div>

</div>
</section>

<!-- MISSION -->
<section class="pb-5">
<div class="container">

    <div class="hero-text mb-4">
        <%=bundle.getString("mission")%>
    </div>

    <div class="row g-4 text-center">

        <div class="col-md-4 d-flex">
            <div class="card-ui w-100">
                <i class="fa fa-hand-holding-heart fa-2x mb-2 text-danger"></i>
                <h5><%=bundle.getString("mission.support")%></h5>
                <p><%=bundle.getString("mission.support.desc")%></p>
            </div>
        </div>

        <div class="col-md-4 d-flex">
            <div class="card-ui w-100">
                <i class="fa fa-coins fa-2x mb-2 text-warning"></i>
                <h5><%=bundle.getString("mission.finance")%></h5>
                <p><%=bundle.getString("mission.finance.desc")%></p>
            </div>
        </div>

        <div class="col-md-4 d-flex">
            <div class="card-ui w-100">
                <i class="fa fa-users fa-2x mb-2 text-primary"></i>
                <h5><%=bundle.getString("mission.unity")%></h5>
                <p><%=bundle.getString("mission.unity.desc")%></p>
            </div>
        </div>

    </div>

</div>
</section>

<!-- FOOTER -->
<footer>
    <p class="mb-0"><%=bundle.getString("footer.title")%></p>
    <small><%=bundle.getString("footer.copy")%></small>
</footer>

</body>
</html>