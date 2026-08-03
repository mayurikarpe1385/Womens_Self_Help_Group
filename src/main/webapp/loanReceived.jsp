<%@ page import="java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ include file="language.jspf" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">

<title><%=bundle.getString("loanReceived.title")%></title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"/>

<style>
:root {
    --primary-maroon: #800020;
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

.brand {
    font-weight: 800;
    color: var(--primary-maroon);
}

.btn-main {
    background: linear-gradient(135deg, var(--primary-maroon), var(--accent-orange));
    color: white;
    border: none;
    border-radius: 50px;
    padding: 8px 18px;
    font-weight: bold;
}

/* dropdown FIX */
.dropdown-menu {
    border-radius: 10px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.15);
}

.dropdown-item:hover {
    background: linear-gradient(135deg, var(--primary-maroon), var(--accent-orange));
    color: white;
}

.dash-card {
    background: white;
    border-radius: 20px;
    padding: 25px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.1);
}

.table thead {
    background: var(--primary-maroon);
    color: white;
}

footer {
    background: var(--primary-maroon);
    color: white;
    text-align: center;
    padding: 15px;
    margin-top: 180px;
}
</style>

</head>

<body>

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg fixed-top">
<div class="container">

<a class="navbar-brand brand fs-4">
<i class="fa fa-hand-holding-heart"></i>
<%=bundle.getString("brand.name")%>
</a>

<div class="d-flex gap-2 flex-wrap">

<a href="adminDashboard" class="btn btn-main"><%=bundle.getString("dashboard")%></a>
<a href="members" class="btn btn-main"><%=bundle.getString("members")%></a>
<a href="collections" class="btn btn-main"><%=bundle.getString("money")%></a>

<!-- DROPDOWN -->
<div class="dropdown">
<button class="btn btn-main dropdown-toggle" data-bs-toggle="dropdown">
<%=bundle.getString("loans")%>
</button>

<ul class="dropdown-menu">
<li><a class="dropdown-item" href="loanGiven"><%=bundle.getString("loan.given")%></a></li>
<li><a class="dropdown-item" href="loanReceived"><%=bundle.getString("loan.received")%></a></li>
</ul>
</div>

<a href="orders" class="btn btn-main"><%=bundle.getString("orders")%></a>
<a href="logout.jsp" class="btn btn-main"><%=bundle.getString("logout")%></a>


</div>
</div>
</nav>

<div style="margin-top:120px;"></div>

<div class="container">
<div class="dash-card">

<h3 class="mb-3"><%=bundle.getString("loanReceived.title")%></h3>

<button class="btn btn-main mb-3" onclick="openModal()">
+ <%=bundle.getString("addPayment")%>
</button>

<table class="table table-bordered text-center">

<thead>
<tr>
<th>ID</th>
<th><%=bundle.getString("name")%></th>
<th><%=bundle.getString("amount")%></th>
<th><%=bundle.getString("interest")%></th>
<th><%=bundle.getString("total")%></th>
<th><%=bundle.getString("paid")%></th>
<th><%=bundle.getString("balance")%></th>
<th><%=bundle.getString("givenDate")%></th>
<th><%=bundle.getString("receivedDate")%></th>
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
<td>₹<%=row.get("amount")%></td>
<td><%=row.get("interest")%>%</td>
<td>₹<%=row.get("total")%></td>
<td>₹<%=row.get("paid")%></td>
<td>₹<%=row.get("balance")%></td>
<td><%=row.get("date")%></td>
<td><%=row.get("received_date")%></td>
</tr>

<% } } else { %>

<tr>
<td colspan="9"><%=bundle.getString("noData")%></td>
</tr>

<% } %>

</tbody>
</table>

</div>
</div>

<!-- MODAL -->
<div class="modal fade" id="modal">
<div class="modal-dialog">
<div class="modal-content p-3">

<h4><%=bundle.getString("addPayment")%></h4>

<form method="post" action="loanReceived">

<select name="loan_id" class="form-control mb-2" required>
<option value=""><%=bundle.getString("selectLoan")%></option>

<%
List<Map<String,Object>> givenList =
(List<Map<String,Object>>) request.getAttribute("givenList");

if(givenList != null){
for(Map<String,Object> g : givenList){
%>

<option value="<%=g.get("id")%>">
<%=g.get("name")%> (₹<%=g.get("amount")%>)
</option>

<% } } %>

</select>

<input type="date" name="received_date" class="form-control mb-2" required>

<input type="number" name="paid" class="form-control mb-2"
placeholder="<%=bundle.getString("paidAmount")%>" required>

<button class="btn btn-main w-100">
<%=bundle.getString("save")%>
</button>

</form>

</div>
</div>
</div>

<footer>
<p class="mb-0"><%=bundle.getString("footer.title")%></p>
<small><%=bundle.getString("footer.copy")%></small>
</footer>

<!-- IMPORTANT JS (FIX DROPDOWN) -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<script>
function openModal() {
    new bootstrap.Modal(document.getElementById('modal')).show();
}
</script>

</body>
</html>