<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
	<%@ include file="language.jspf" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Mahalaxmi Bachat Gat</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<style>
/* SAME CSS — NO CHANGE */
:root {
	--primary-maroon: #800020;
	--secondary-gold: #D4AF37;
	--accent-orange: #ff7e5f;
	--bg: #fffaf5;
}

body {
	font-family: Segoe UI;
	background: var(--bg);
}

.navbar {
	background: white;
	border-bottom: 2px solid var(--primary-maroon);
}

.btn-main {
	background: linear-gradient(135deg, var(--primary-maroon),
		var(--accent-orange));
	color: white;
	border: none;
	border-radius: 50px;
	padding: 8px 18px;
	font-weight: bold;
	font-size: 14px;
}

.brand {
	font-weight: 800;
	color: var(--primary-maroon);
}

.hero {
	padding: 120px 0 60px;
}

.hero h1 {
	font-size: 45px;
	font-weight: 800;
	color: var(--primary-maroon);
}

.highlight {
	color: var(--secondary-gold);
}

.card-ui {
	background: white;
	border-radius: 20px;
	padding: 30px;
	box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
	text-align: center;
	border-bottom: 5px solid var(--secondary-gold);
}

.icon {
	font-size: 30px;
	color: var(--primary-maroon);
	margin-bottom: 15px;
}

footer {
	background: var(--primary-maroon);
	color: white;
	padding: 15px;
	text-align: center;
}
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

			<a href="?lang=en" class="btn btn-main">English</a>
			<a href="?lang=mr" class="btn btn-main">मराठी</a>

		</div>
	</div>
</nav>

<!-- HERO -->
<section class="hero">
	<div class="container">
		<div class="row align-items-center">

			<div class="col-md-6">
				<h1>
					<%=bundle.getString("hero.title1")%><br>
					<span class="highlight"><%=bundle.getString("hero.title2")%></span>
				</h1>

				<p class="mt-3 text-muted">
					<%=bundle.getString("hero.desc")%>
				</p>

				<a href="gallery.jsp" class="btn btn-main mt-3">
					<%=bundle.getString("viewProducts")%>
				</a>
			</div>

			<div class="col-md-6 text-center">
				<img src="images/imghome.jpeg" width="80%" style="border-radius: 20px;">
			</div>

		</div>
	</div>
</section>

<!-- ACTIVITIES -->
<section class="py-5">
	<div class="container">

		<h2 class="text-center mb-5"><%=bundle.getString("activities")%></h2>

		<div class="row g-4">

			<div class="col-md-3">
				<div class="card-ui">
					<i class="fa fa-store icon"></i>
					<h5><%=bundle.getString("business")%></h5>
					<p><%=bundle.getString("business.desc")%></p>
				</div>
			</div>

			<div class="col-md-3">
				<div class="card-ui">
					<i class="fa fa-piggy-bank icon"></i>
					<h5><%=bundle.getString("savings")%></h5>
					<p><%=bundle.getString("savings.desc")%></p>
				</div>
			</div>

			<div class="col-md-3">
				<div class="card-ui">
					<i class="fa fa-money-bill icon"></i>
					<h5><%=bundle.getString("loan")%></h5>
					<p><%=bundle.getString("loan.desc")%></p>
				</div>
			</div>

			<div class="col-md-3">
				<div class="card-ui">
					<i class="fa fa-users icon"></i>
					<h5><%=bundle.getString("unity")%></h5>
					<p><%=bundle.getString("unity.desc")%></p>
				</div>
			</div>

		</div>
	</div>
</section>

<!-- WHY -->
<section class="py-5">
	<div class="container">

		<h2 class="text-center mb-5"><%=bundle.getString("why")%></h2>

		<div class="row g-4">

			<div class="col-md-4">
				<div class="card-ui">
					<i class="fa fa-handshake icon"></i>
					<h5><%=bundle.getString("trust")%></h5>
					<p><%=bundle.getString("trust.desc")%></p>
				</div>
			</div>

			<div class="col-md-4">
				<div class="card-ui">
					<i class="fa fa-briefcase icon"></i>
					<h5><%=bundle.getString("growth")%></h5>
					<p><%=bundle.getString("growth.desc")%></p>
				</div>
			</div>

			<div class="col-md-4">
				<div class="card-ui">
					<i class="fa fa-coins icon"></i>
					<h5><%=bundle.getString("easyloan")%></h5>
					<p><%=bundle.getString("easyloan.desc")%></p>
				</div>
			</div>

		</div>
	</div>
</section>

<!-- FOOTER -->
<footer>
	<p><%=bundle.getString("footer.title")%></p>
	<small><%=bundle.getString("footer.copy")%></small>
</footer>

</body>
</html>