<%@ page import="java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ include file="language.jspf" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title><%=bundle.getString("manage_members")%></title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"/>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

<style>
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
    color:white;border:none;border-radius:50px;padding:8px 18px;font-weight:bold;
}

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

.dash-card{
    background:white;border-radius:20px;padding:25px;
    box-shadow:0 10px 25px rgba(0,0,0,0.1);
}

.table thead{background:var(--primary-maroon);color:white;}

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
<div class="d-flex gap-2 flex-wrap">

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

<!-- LANGUAGE SWITCH -->

</div>
</div>
</nav>

<div style="margin-top:120px;"></div>

<div class="container">
<div class="dash-card">

<h3><%=bundle.getString("manage_members")%></h3>

<div class="d-flex justify-content-between mb-3">

<input type="text" id="search" class="form-control"
placeholder="<%=bundle.getString("search_member")%>">

<button class="btn btn-main" onclick="openAddModal()">
+ <%=bundle.getString("add_member")%>
</button>

</div>

<table class="table table-bordered text-center">

<thead>
<tr>
<th>ID</th>
<th><%=bundle.getString("name")%></th>
<th><%=bundle.getString("phone")%></th>
<th><%=bundle.getString("email")%></th>
<th><%=bundle.getString("joining_date")%></th>
<th><%=bundle.getString("action")%></th>
</tr>
</thead>

<tbody>

<%
List<Map<String,Object>> list = (List<Map<String,Object>>) request.getAttribute("list");

if(list != null && !list.isEmpty()){
for(Map<String,Object> row : list){
%>

<tr>
<td><%=row.get("id")%></td>
<td><%=row.get("name")%></td>
<td><%=row.get("phone")%></td>
<td><%=row.get("email")%></td>
<td><%=row.get("date")%></td>

<td>
<button class="btn btn-warning btn-sm"
onclick="editMember('<%=row.get("id")%>','<%=row.get("name")%>','<%=row.get("phone")%>','<%=row.get("email")%>')">
<%=bundle.getString("edit")%>
</button>

<button class="btn btn-danger btn-sm"
onclick="deleteMember(<%=row.get("id")%>)">
<%=bundle.getString("delete")%>
</button>
</td>
</tr>

<% }} else { %>

<tr>
<td colspan="6"><%=bundle.getString("no_data")%></td>
</tr>

<% } %>

</tbody>
</table>

</div>
</div>

<!-- MODAL -->
<div class="modal fade" id="memberModal">
<div class="modal-dialog">
<div class="modal-content p-3">

<h4 id="modalTitle"><%=bundle.getString("add_member")%></h4>

<form method="post" action="members">

<input type="hidden" name="id" id="id">

<input type="text" name="name" id="name" class="form-control mb-2"
placeholder="<%=bundle.getString("name")%>" required>

<input type="text" name="phone" id="phone" class="form-control mb-2"
placeholder="<%=bundle.getString("phone")%>" required>

<input type="email" name="email" id="email" class="form-control mb-2"
placeholder="<%=bundle.getString("email")%>" required>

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

function openAddModal(){
document.getElementById("id").value="";
document.getElementById("name").value="";
document.getElementById("phone").value="";
document.getElementById("email").value="";
new bootstrap.Modal(document.getElementById('memberModal')).show();
}

function editMember(id,name,phone,email){
document.getElementById("id").value=id;
document.getElementById("name").value=name;
document.getElementById("phone").value=phone;
document.getElementById("email").value=email;
new bootstrap.Modal(document.getElementById('memberModal')).show();
}

function deleteMember(id){
Swal.fire({
title:'Delete?',
text:'Are you sure?',
icon:'warning',
showCancelButton:true
}).then((res)=>{
if(res.isConfirmed){
window.location="members?action=delete&id="+id;
}
});
}

</script>

</body>
</html>