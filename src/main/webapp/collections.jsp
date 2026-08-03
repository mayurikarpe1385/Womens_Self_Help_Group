<%@ page import="java.util.*"%>
<%@ page contentType="text/html;charset=UTF-8"%>
<%@ include file="language.jspf" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title><%=bundle.getString("collections")%> | Mahalaxmi Bachat Gat</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"/>

<style>
/* SAME CSS */
:root { --primary-maroon:#800020; --accent-orange:#ff7e5f; --bg:#fffaf5; }
body { font-family:Segoe UI; background:var(--bg); }
.navbar { background:white; border-bottom:2px solid var(--primary-maroon); }
.brand { font-weight:800; color:var(--primary-maroon); }
.btn-main { background:linear-gradient(135deg,var(--primary-maroon),var(--accent-orange)); color:white; border:none; border-radius:50px; padding:8px 18px; font-weight:bold; }
.dash-card { background:white; border-radius:20px; padding:25px; box-shadow:0 10px 25px rgba(0,0,0,0.1); }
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

.table thead { background:var(--primary-maroon); color:white; }
.filter-box { display:flex; gap:10px; flex-wrap:wrap; }
footer { background:var(--primary-maroon); color:white; text-align:center; padding:15px; margin-top:180px; }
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

<a href="<%=request.getContextPath()%>/orders" class="btn btn-main">
<%=bundle.getString("orders")%>
</a>

<a href="logout.jsp" class="btn btn-main"><%=bundle.getString("logout")%></a>

</div>

</div>
</nav>

<div style="margin-top:120px;"></div>

<div class="container">
<div class="dash-card">

<h3><%=bundle.getString("monthly.collection")%></h3>

<form method="get" action="collections" class="filter-box mb-3">

<%
Integer selectedMonthObj = (Integer) request.getAttribute("selectedMonth");
int selectedMonth = (selectedMonthObj != null) ? selectedMonthObj : java.time.LocalDate.now().getMonthValue();
%>

<select name="month" class="form-select w-auto">
<%
for (int i = 1; i <= 12; i++) {
%>
<option value="<%=i%>" <%=selectedMonth == i ? "selected" : ""%>>
<%=java.time.Month.of(i)%>
</option>
<% } %>
</select>

<button class="btn btn-main"><%=bundle.getString("filter")%></button>
<button type="button" class="btn btn-main" onclick="openModal()">+
<%=bundle.getString("add")%></button>

</form>

<div class="table-responsive">
<table class="table table-bordered text-center">

<thead>
<tr>
<th>ID</th>
<th><%=bundle.getString("member")%></th>
<th><%=bundle.getString("amount")%></th>
<th><%=bundle.getString("date")%></th>
<th><%=bundle.getString("action")%></th>
</tr>
</thead>

<tbody>

<%
List<Map<String, Object>> list = (List<Map<String, Object>>) request.getAttribute("list");

if (list != null && !list.isEmpty()) {
for (Map<String, Object> row : list) {
%>

<tr>
<td><%=row.get("id")%></td>
<td><%=row.get("name")%></td>
<td>₹<%=row.get("amount")%></td>
<td><%=row.get("date")%></td>

<td>
<button class="btn btn-warning btn-sm"
onclick="edit('<%=row.get("id")%>','<%=row.get("mid")%>','<%=row.get("amount")%>','<%=row.get("date")%>')">
<%=bundle.getString("edit")%>
</button>

<a href="collections?action=delete&id=<%=row.get("id")%>&month=<%=selectedMonth%>"
class="btn btn-danger btn-sm">
<%=bundle.getString("delete")%>
</a>
</td>
</tr>

<%
}
} else {
%>

<tr>
<td colspan="5"><%=bundle.getString("no.data")%></td>
</tr>

<%
}
%>

</tbody>
</table>
</div>

</div>
</div>

<!-- MODAL -->
<div class="modal fade" id="modal">
<div class="modal-dialog">
<div class="modal-content p-3">

<h4 id="title"><%=bundle.getString("add.collection")%></h4>

<form method="post" action="collections">

<input type="hidden" name="id" id="id">

<select name="member_id" id="member_id" class="form-control mb-2" required>
<option value=""><%=bundle.getString("select.member")%></option>

<%
List<Map<String, Object>> members = (List<Map<String, Object>>) request.getAttribute("members");
if (members != null) {
for (Map<String, Object> m : members) {
%>
<option value="<%=m.get("id")%>"><%=m.get("name")%></option>
<%
}
}
%>

</select>

<input type="number" name="amount" id="amount"
class="form-control mb-2" placeholder="<%=bundle.getString("amount")%>" required>

<input type="date" name="date" id="date" class="form-control mb-2" required>

<button class="btn btn-main w-100"><%=bundle.getString("save")%></button>

</form>

</div>
</div>
</div>

<footer>
<p class="mb-0"><%=bundle.getString("footer.title")%></p>
<small><%=bundle.getString("footer.copy")%></small>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<script>
function openModal() {
document.getElementById("title").innerText = "<%=bundle.getString("add")%>";
document.getElementById("id").value = "";
document.getElementById("member_id").value = "";
document.getElementById("amount").value = "";
document.getElementById("date").value = "";
new bootstrap.Modal(document.getElementById('modal')).show();
}

function edit(id, member, amount, date) {
document.getElementById("title").innerText = "<%=bundle.getString("edit")%>";
document.getElementById("id").value = id;
document.getElementById("member_id").value = member;
document.getElementById("amount").value = amount;
document.getElementById("date").value = date;
new bootstrap.Modal(document.getElementById('modal')).show();
}
</script>

</body>
</html>