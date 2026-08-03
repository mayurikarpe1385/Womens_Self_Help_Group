<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page isELIgnored="false" %>
<%@ include file="language.jspf" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title><%=bundle.getString("dashboard")%> | Mahalaxmi Bachat Gat</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"/>

<style>
/* ✅ SAME CSS (NO CHANGE) */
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

/* ✅ FIXED DROPDOWN */
.dropdown-menu{
    border-radius:10px;
    border:1px solid #eee;
    box-shadow:0 8px 20px rgba(0,0,0,0.15);
    padding:5px;
}

/* dropdown items */
.dropdown-item{
    border-radius:8px;
    padding:8px 12px;
}

.dropdown-item:hover{
    background:linear-gradient(135deg,var(--primary-maroon),var(--accent-orange));
    color:white;
}

.hero-title{margin-top:120px;text-align:center;font-size:55px;font-weight:800;color:rgba(128,0,32,0.15);}
.hero-title span{display:block;font-size:35px;color:rgba(212,175,55,0.3);}
.dash-card{background:white;border-radius:20px;padding:25px;text-align:center;box-shadow:0 10px 25px rgba(0,0,0,0.1);transition:0.3s;height:100%;border-bottom:4px solid var(--secondary-gold);}
.dash-card:hover{transform:translateY(-8px);border-bottom:4px solid var(--primary-maroon);}
.dash-icon{font-size:30px;color:var(--primary-maroon);margin-bottom:10px;}
footer{background:var(--primary-maroon);color:white;text-align:center;padding:15px;margin-top:50px;}
</style>

</head>


<body>

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg fixed-top">
<div class="container">

<a class="navbar-brand brand fs-4" href="#">

	<i class="fa fa-hand-holding-heart"></i>
	<%=bundle.getString("brand.name")%>
</a>

<button class="navbar-toggler" type="button"
data-bs-toggle="collapse" data-bs-target="#navbarNav">
<span class="navbar-toggler-icon"></span>
</button>

<div class="collapse navbar-collapse justify-content-end" id="navbarNav">
<div class="d-flex gap-2 flex-lg-row flex-column mt-3 mt-lg-0">

<a href="adminDashboard" class="btn btn-main"><%=bundle.getString("dashboard")%></a>
<a href="members" class="btn btn-main"><%=bundle.getString("members")%></a>
<a href="collections" class="btn btn-main"><%=bundle.getString("money")%></a>

<div class="dropdown">
<button class="btn btn-main dropdown-toggle" data-bs-toggle="dropdown">
<%=bundle.getString("loans")%>
</button>

<ul class="dropdown-menu">
<li><a class="dropdown-item" href="loanGiven"><%=bundle.getString("loan.given")%></a></li>
<li><a class="dropdown-item" href="loanReceived"><%=bundle.getString("loan.received")%></a></li>
</ul>
</div>

<a href="${pageContext.request.contextPath}/orders" class="btn btn-main">
<%=bundle.getString("orders")%>
</a>

<a href="logout.jsp" class="btn btn-main"><%=bundle.getString("logout")%></a>

<!-- 🌐 LANGUAGE -->
<a href="adminDashboard?lang=en" class="btn btn-main">English</a>
<a href="adminDashboard?lang=mr" class="btn btn-main">मराठी</a>

</div>
</div>

</div>
</nav>

<div style="margin-top:120px;"></div>

<div class="container">

<div class="hero-title">
<%=bundle.getString("admin")%> <span><%=bundle.getString("dashboard")%></span>
</div>

<div class="row g-4 mt-3">

<div class="col-lg-3 col-md-6 col-sm-12">
<div class="dash-card">
<i class="fa fa-users dash-icon"></i>
<h5><%=bundle.getString("total.members")%></h5>
<h3>${members != null ? members : 0}</h3>
</div>
</div>

<div class="col-lg-3 col-md-6 col-sm-12">
<div class="dash-card">
<i class="fa fa-coins dash-icon"></i>
<h5><%=bundle.getString("monthly.collection")%></h5>
<h3>₹${collection != null ? collection : 0}</h3>
</div>
</div>

<div class="col-lg-3 col-md-6 col-sm-12">
<div class="dash-card">
<i class="fa fa-hand-holding-dollar dash-icon"></i>
<h5><%=bundle.getString("total.loans")%></h5>
<h3>₹${loans != null ? loans : 0}</h3>
</div>
</div>

<div class="col-lg-3 col-md-6 col-sm-12">
<div class="dash-card">
<i class="fa fa-check-circle dash-icon"></i>
<h5><%=bundle.getString("loans.given")%></h5>
<h3>${loanCount != null ? loanCount : 0}</h3>
</div>
</div>

<div class="col-lg-3 col-md-6 col-sm-12 mx-auto">
<div class="dash-card">
<i class="fa fa-shopping-cart dash-icon"></i>
<h5><%=bundle.getString("pending.orders")%></h5>
<h3>${orders != null ? orders : 0}</h3>
</div>
</div>

</div>

<div class="row mt-5 g-4">

<div class="col-lg-4 col-md-6">
<div class="dash-card">
<i class="fa fa-user-plus dash-icon"></i>
<h5><%=bundle.getString("manage.members")%></h5>
<p><%=bundle.getString("manage.members.desc")%></p>
<a href="members" class="btn btn-main"><%=bundle.getString("open")%></a>
</div>
</div>

<div class="col-lg-4 col-md-6">
<div class="dash-card">
<i class="fa fa-wallet dash-icon"></i>
<h5><%=bundle.getString("monthly.collection")%></h5>
<p><%=bundle.getString("collection.desc")%></p>
<a href="collections" class="btn btn-main"><%=bundle.getString("open")%></a>
</div>
</div>

<div class="col-lg-4 col-md-6 mx-auto">
<div class="dash-card">
<i class="fa fa-box dash-icon"></i>
<h5><%=bundle.getString("orders.system")%></h5>
<p><%=bundle.getString("orders.desc")%></p>
<a href="<%=request.getContextPath()%>/orders" class="btn btn-main"><%=bundle.getString("open")%></a>
</div>
</div>

</div>

</div>

<footer>
<p class="mb-0"><%=bundle.getString("footer.title")%></p>
<small><%=bundle.getString("footer.copy")%></small>
</footer>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>