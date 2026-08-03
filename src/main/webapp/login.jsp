<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ include file="language.jspf" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">

<title><%=bundle.getString("login.title")%></title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<style>
:root {
	--primary-maroon: #800020;
	--secondary-gold: #D4AF37;
	--accent-orange: #ff7e5f;
	--bg: #fffaf5;
}

html, body { height: 100%; }
body {
	display: flex;
	flex-direction: column;
	background: var(--bg);
	font-family: Segoe UI;
}

.navbar{
	background:white;
	border-bottom:2px solid var(--primary-maroon);
}

.btn-main{
	background:linear-gradient(135deg,var(--primary-maroon),var(--accent-orange));
	color:white;
	border:none;
	border-radius:50px;
	padding:12px 30px;
	font-weight:bold;
}

.brand{
	font-weight:800;
	color:var(--primary-maroon);
}

.main-content{
	flex:1;
}

.card-box{
	max-width:450px;
	margin:auto;
	background:white;
	padding:35px;
	border-radius:20px;
	box-shadow:0 15px 40px rgba(0,0,0,0.1);
	border-bottom:5px solid var(--secondary-gold);
}

.title{
	text-align:center;
	font-weight:800;
	color:var(--primary-maroon);
	margin-bottom:20px;
}

.input-group-text{
	background:var(--primary-maroon);
	color:white;
	border:none;
}

.btn-login{
	background:linear-gradient(135deg,var(--primary-maroon),var(--accent-orange));
	color:white;
	border:none;
	border-radius:50px;
	padding:12px;
	font-weight:bold;
	width:100%;
}

.right-text{
	font-size:75px;
	font-weight:800;
	color:rgba(128,0,32,0.12);
	text-align:right;
}

.right-text span{
	font-size:55px;
	display:block;
	color:rgba(212,175,55,0.25);
}

footer{
	background:var(--primary-maroon);
	color:white;
	text-align:center;
	padding:15px;
	margin-top:auto;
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

        <a href="index.jsp?lang=<%=session.getAttribute("lang")%>" class="btn btn-main">
            <%=bundle.getString("home")%>
        </a>

        <a href="gallery.jsp?lang=<%=session.getAttribute("lang")%>" class="btn btn-main">
            <%=bundle.getString("gallery")%>
        </a>

        <a href="about.jsp?lang=<%=session.getAttribute("lang")%>" class="btn btn-main">
            <%=bundle.getString("about")%>
        </a>

        <a href="contact.jsp?lang=<%=session.getAttribute("lang")%>" class="btn btn-main">
            <%=bundle.getString("contact")%>
        </a>

       
    </div>

</div>
</nav>

<!-- MAIN -->
<div class="container main-content" style="margin-top:120px;">
<div class="row align-items-center">

<!-- FORM -->
<div class="col-md-6">

	<div class="card-box">

		<h4 class="title">
			<i class="fa fa-right-to-bracket"></i>
			<%=bundle.getString("login.title")%>
		</h4>

		<%
		String error = (String) session.getAttribute("error");
		if (error != null) {
		%>
		<div class="alert alert-danger text-center">
			<%=error%>
		</div>
		<%
		session.removeAttribute("error");
		}
		%>

		<form action="<%=request.getContextPath()%>/login" method="post">

			<div class="mb-3 input-group">
				<span class="input-group-text"><i class="fa fa-envelope"></i></span>
				<input type="email" name="email" class="form-control"
				       placeholder="<%=bundle.getString("email")%>" required>
			</div>

			<div class="mb-3 input-group">
				<span class="input-group-text"><i class="fa fa-phone"></i></span>
				<input type="text" name="phone" class="form-control"
				       placeholder="<%=bundle.getString("phone")%>" required>
			</div>

			<button type="submit" class="btn btn-login">
				<%=bundle.getString("login")%>
			</button>

			<p class="text-center mt-3">
				<%=bundle.getString("noAccount")%>
				<a href="register.jsp"><%=bundle.getString("register")%></a>
			</p>

		</form>

	</div>

</div>

<!-- RIGHT -->
<div class="col-md-6 text-end">
	<div class="right-text">
		Mahalaxmi <span>Bachat Gat</span>
	</div>

	<p class="text-muted mt-3">
		<%=bundle.getString("login.desc")%>
	</p>
</div>

</div>
</div>

<!-- FOOTER -->
<footer>
	<p class="mb-0"><%=bundle.getString("footer.title")%></p>
	<small><%=bundle.getString("footer.copy")%></small>
</footer>

</body>
</html>