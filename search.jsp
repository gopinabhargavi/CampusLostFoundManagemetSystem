
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<title>Search Items</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
body {background:#f4f7fb}
.box {background:white;padding:25px;border-radius:12px}
</style>
</head>
<body>

<div class="container mt-5">

<h2>Search Lost & Found Items</h2>

<div class="box mt-4">

<form action="${pageContext.request.contextPath}/searchItem"
method="get">

<label class="form-label">Select Category</label>

<select name="categoryId" class="form-select mb-3">
<option value="">All Categories</option>

<c:forEach var="cat" items="${categories}">
<option value="${cat.categoryId}">
<c:out value="${cat.categoryName}"/>
</option>
</c:forEach>

</select>

<button class="btn btn-primary">Search</button>

</form>
</div>

<div class="row mt-4 g-3">

<c:forEach var="item" items="${items}">
<div class="col-md-4">
<div class="card p-3 h-100">

<c:if test="${not empty item.imagePath}">
<img src="${pageContext.request.contextPath}/${item.imagePath}"
style="height:150px;object-fit:cover">
</c:if>

<h5 class="mt-2"><c:out value="${item.itemName}"/></h5>
<p>Type: <c:out value="${item.itemType}"/></p>
<p>Category: <c:out value="${item.categoryName}"/></p>
<p>Location: <c:out value="${item.location}"/></p>
<p>Status: <c:out value="${item.status}"/></p>

</div>
</div>
</c:forEach>

<c:if test="${empty items}">
<p class="text-center mt-3">No matching items found.</p>
</c:if>

</div>
</div>

</body>
</html>
