<%@ page import="java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ include file="language.jspf" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title><%=bundle.getString("orders")%></title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"/>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

<style>
:root{
    --primary-maroon:#800020;
    --accent-orange:#ff7e5f;
    --bg:#fffaf5;
}
body{font-family:Segoe UI;background:var(--bg);}

.navbar{background:white;border-bottom:2px solid var(--primary-maroon);}
.brand{font-weight:800;color:var(--primary-maroon);}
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

.btn-main{
    background:linear-gradient(135deg,var(--primary-maroon),var(--accent-orange));
    color:white;border:none;border-radius:50px;padding:8px 18px;font-weight:bold;
}

.dash-card{
    background:white;border-radius:20px;padding:25px;
    box-shadow:0 10px 25px rgba(0,0,0,0.1);
}

.table thead{
    background:var(--primary-maroon);
    color:white;
}

footer{
    background:var(--primary-maroon);
    color:white;text-align:center;padding:15px;margin-top:180px;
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
<div class="d-flex gap-2">

<a href="adminDashboard" class="btn btn-main"><%=bundle.getString("dashboard")%></a>
<a href="members" class="btn btn-main"><%=bundle.getString("members")%></a>
<a href="collections" class="btn btn-main"><%=bundle.getString("money")%></a>

<div class="dropdown">
<button class="btn btn-main dropdown-toggle" data-bs-toggle="dropdown">
<%=bundle.getString("loans")%>
</button>
<ul class="dropdown-menu">
<li><a class="dropdown-item" href="loanGiven"><%=bundle.getString("loan_given")%></a></li>
<li><a class="dropdown-item" href="loanReceived"><%=bundle.getString("loan_received")%></a></li>
</ul>
</div>

<a href="orders" class="btn btn-main"><%=bundle.getString("orders")%></a>
<a href="logout.jsp" class="btn btn-main"><%=bundle.getString("logout")%></a>


</div>
</div>
</nav>

<div style="margin-top:120px;"></div>

<!-- CONTENT -->
<div class="container">
<div class="dash-card">

<h3><%=bundle.getString("orders")%></h3>

<button class="btn btn-main mb-3" onclick="openModal()">
+ <%=bundle.getString("add")%>
</button>

<table class="table table-bordered text-center">

<thead>
<tr>
<th>ID</th>
<th><%=bundle.getString("name")%></th>
<th><%=bundle.getString("item")%></th>
<th><%=bundle.getString("qty")%></th>
<th><%=bundle.getString("total")%></th>
<th><%=bundle.getString("status")%></th>
<th><%=bundle.getString("action")%></th>
</tr>
</thead>

<tbody>

<%
List<Map<String,Object>> list = (List<Map<String,Object>>)request.getAttribute("list");

if(list!=null){
for(Map<String,Object> row : list){
%>

<tr>
<td><%=row.get("id")%></td>
<td><%=row.get("customer_name")%></td>
<td><%=row.get("item_name")%></td>
<td><%=row.get("quantity")%></td>
<td>₹<%=row.get("total")%></td>
<td><%=row.get("status")%></td>

<td>

<% if("Pending".equals(row.get("status"))){ %>
<a href="orders?action=complete&id=<%=row.get("id")%>"
class="btn btn-success btn-sm">
<%=bundle.getString("complete")%>
</a>
<% } %>

<button class="btn btn-warning btn-sm"
onclick="edit('<%=row.get("id")%>','<%=row.get("customer_name")%>','<%=row.get("item_name")%>','<%=row.get("quantity")%>')">
<%=bundle.getString("edit")%>
</button>

<button class="btn btn-danger btn-sm"
onclick="deleteOrder(<%=row.get("id")%>)">
<%=bundle.getString("delete")%>
</button>

</td>

</tr>

<% }} %>

</tbody>
</table>

</div>
</div>

<!-- MODAL -->
<div class="modal fade" id="modal">
<div class="modal-dialog">
<div class="modal-content p-4">

<h4><%=bundle.getString("add_order")%></h4>

<form method="post" action="orders">

<input type="hidden" name="id" id="id">

<input type="text" name="customer_name" id="name"
class="form-control mb-2"
placeholder="<%=bundle.getString("name")%>" required>

<select name="item_name" id="item" class="form-control mb-2" onchange="setPrice()" required>
<option value=""><%=bundle.getString("select")%></option>
<option value="Chakli Pack" data-price="80">Chakli</option>
<option value="Shankarpali" data-price="70">Shankarpali</option>
<option value="Besan Laddu" data-price="120">Besan Laddu</option>
<option value="Mix Namkeen" data-price="90">Namkeen</option>
<option value="Papad" data-price="60">Papad</option>
<option value="Pickle" data-price="100">Pickle</option>
</select>

<input type="number" id="price" class="form-control mb-2" placeholder="<%=bundle.getString("price")%>" readonly>

<input type="number" name="quantity" id="qty"
class="form-control mb-2"
placeholder="<%=bundle.getString("qty")%>" onkeyup="calcTotal()" required>

<input type="number" name="total" id="total"
class="form-control mb-2"
placeholder="<%=bundle.getString("total")%>" readonly>

<input type="date" name="order_date" class="form-control mb-3" required>

<button class="btn btn-main w-100">
<%=bundle.getString("save")%>
</button>

</form>

</div>
</div>
</div>

<footer>
	<p><%=bundle.getString("footer.title")%></p>
	<small><%=bundle.getString("footer.copy")%></small>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<script>
function openModal(){
document.getElementById("id").value="";
document.getElementById("name").value="";
document.getElementById("item").value="";
document.getElementById("price").value="";
document.getElementById("qty").value="";
document.getElementById("total").value="";
new bootstrap.Modal(document.getElementById('modal')).show();
}

function setPrice(){
let item=document.getElementById("item");
let price=item.options[item.selectedIndex].getAttribute("data-price");
document.getElementById("price").value=price;
}

function calcTotal(){
let price=document.getElementById("price").value;
let qty=document.getElementById("qty").value;
document.getElementById("total").value=price*qty;
}

function deleteOrder(id){
Swal.fire({
title:'Delete?',
icon:'warning',
showCancelButton:true
}).then((res)=>{
if(res.isConfirmed){
window.location="orders?action=delete&id="+id;
}
});
}

function edit(id,name,item,qty){
openModal();
document.getElementById("id").value=id;
document.getElementById("name").value=name;
document.getElementById("item").value=item;
document.getElementById("qty").value=qty;
}
</script>

</body>
</html>