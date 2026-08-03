<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="language.jspf" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Sathavni Foods | Mahalaxmi Bachat Gat</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<style>
:root{
    --primary-maroon:#800020;
    --secondary-gold:#D4AF37;
    --accent-orange:#ff7e5f;
    --bg:#fffaf5;
}

body{font-family:Segoe UI;background:var(--bg);
    margin: 0;
    padding: 0;
    overflow-x: hidden; }

.navbar{
    background:white;
    border-bottom:2px solid var(--primary-maroon);
}

.brand{
    font-weight:800;
    color:var(--primary-maroon);
}

.btn-main{
    background:linear-gradient(135deg,var(--primary-maroon),var(--accent-orange));
    color:white;
    border:none;
    border-radius:50px;
    padding:8px 18px;
    font-weight:bold;
    font-size:14px;
}

.btn-main {
    background: linear-gradient(135deg, var(--primary-maroon), var(--accent-orange));
    color: white;
    border: none;
    border-radius: 50px;
    padding: 12px 30px;
    font-weight: bold;
}

.hero-title{
    margin-top:120px;
    text-align:center;
    font-size:55px;
    font-weight:800;
    color:rgba(128,0,32,0.15);
}
.hero-title span{
    display:block;
    font-size:35px;
    color:rgba(212,175,55,0.3);
}

.food-card{
    background:white;
    border-radius:20px;
    box-shadow:0 10px 25px rgba(0,0,0,0.1);
    overflow:hidden;
    transition:0.3s;
    height:100%;
    border-bottom:5px solid var(--secondary-gold);
}

.food-card:hover{
    border-bottom:5px solid var(--primary-maroon);
    transform:translateY(-5px);
}

.food-card img{
    height:200px;
    width:100%;
    object-fit:cover;
}

.food-body{
    padding:15px;
    text-align:center;
}

.price{
    color:var(--primary-maroon);
    font-weight:bold;
}

.tag{
    background:var(--secondary-gold);
    color:white;
    font-size:12px;
    padding:3px 10px;
    border-radius:20px;
}

footer {
    background: var(--primary-maroon); /* Ensure this hex is around #800020 */
    color: white;
    text-align: center;
    padding: 30px 15px; /* Increased vertical padding for that spacious look */
    margin-top: 50px;
    font-family: 'Arial', sans-serif; /* Or your preferred Marathi-compatible font */
    line-height: 1.6; /* Adds breathing room between the two lines of text */
     width: 100%;
    left: 0;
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
    </div>

</div>
</nav>

<!-- TITLE -->
<div class="hero-title">
    <%=bundle.getString("product.title")%> <span><%=bundle.getString("product.subtitle")%></span>
</div>

<!-- GALLERY -->
<div class="container mt-4">
<div class="row g-4">

    <div class="col-md-4">
        <div class="food-card">
            <img src="images/chakli.jpg">
            <div class="food-body">
                <span class="tag"><%=bundle.getString("tag.longlife")%></span>
                <h5><%=bundle.getString("product.chakli")%></h5>
                <p><%=bundle.getString("product.chakli.desc")%></p>
                <p class="price">₹80 </p>
            </div>
        </div>
    </div>

    <div class="col-md-4">
        <div class="food-card">
            <img src="images/shankarpali.jpg">
            <div class="food-body">
                <span class="tag"><%=bundle.getString("tag.travel")%></span>
                <h5><%=bundle.getString("product.shankarpali")%></h5>
                <p><%=bundle.getString("product.shankarpali.desc")%></p>
                <p class="price">₹70 </p>
            </div>
        </div>
    </div>

    <div class="col-md-4">
        <div class="food-card">
            <img src="images/besanladu.jpg">
            <div class="food-body">
                <span class="tag"><%=bundle.getString("tag.healthy")%></span>
                <h5><%=bundle.getString("product.laddu")%></h5>
                <p><%=bundle.getString("product.laddu.desc")%></p>
                <p class="price">₹120 </p>
            </div>
        </div>
    </div>
<div class="col-md-4">
    <div class="food-card">
        <img src="images/namkin.jpg" alt="Namkin">
        <div class="food-body">
            <span class="tag"><%=bundle.getString("tag.namkin")%></span>
            <h5><%=bundle.getString("product.namkin")%></h5>
            <p><%=bundle.getString("product.namkin.desc")%></p>
            <p class="price">₹80</p>
        </div>
    </div>
</div>
<div class="col-md-4">
    <div class="food-card">
        <img src="images/papad.jpg" alt="Papad">
        <div class="food-body">
            <span class="tag"><%=bundle.getString("tag.traditional")%></span>
            <h5><%=bundle.getString("product.papad")%></h5>
            <p><%=bundle.getString("product.papad.desc")%></p>
            <p class="price">₹100</p>
        </div>
    </div>
</div>
<div class="col-md-4">
    <div class="food-card">
        <img src="images/pikals.jpg" alt="Pickles">
        <div class="food-body">
            <span class="tag"><%=bundle.getString("tag.homemade")%></span>
            <h5><%=bundle.getString("product.pickles")%></h5>
            <p><%=bundle.getString("product.pickles.desc")%></p>
            <p class="price">₹120</p>
        </div>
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