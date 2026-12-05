
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<title>My Reports</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
body {background:#f4f7fb}
.box {background:white;padding:25px;border-radius:12px}
</style>
</head>
<body>

<div class="container mt-5">

<div class="d-flex justify-content-between">
<h2>My Item Reports</h2>
<a href="additem.jsp" class="btn btn-primary">Add New Item</a>
</div>

<div class="box mt-4">
<div class="table-responsive">
<table class="table table-hover">

<thead>
<tr>
<th>Item Name</th>
<th>Type</th>
<th>Location</th>
<th>Status</th>
<th>Actions</th>
</tr>
</thead>

<tbody>
<c:forEach var="item" items="${items}">
<tr>
<td><c:out value="${item.itemName}"/></td>
<td><c:out value="${item.itemType}"/></td>
<td><c:out value="${item.location}"/></td>
<td><c:out value="${item.status}"/></td>

<td>
<a class="btn btn-sm btn-warning"
href="${pageContext.request.contextPath}/editItem?id=${item.itemId}">
Edit
</a>

<form action="${pageContext.request.contextPath}/deleteItem"
method="post" class="d-inline"
onsubmit="return confirm('Delete this report?')">

<input type="hidden" name="itemId"
value="${item.itemId}">

<button class="btn btn-sm btn-danger">Delete</button>
</form>
</td>
</tr>
</c:forEach>
</tbody>

</table>
</div>
</div>

</div>

</body>
</html>
