
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<title>Edit Item</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
body {background:#f4f7fb}
.box {background:white;padding:30px;border-radius:15px}
</style>
</head>
<body>

<div class="container mt-5">
<div class="row justify-content-center">
<div class="col-md-8">

<div class="box">
<h2>Edit Item Report</h2>

<form action="${pageContext.request.contextPath}/editItem"
method="post" enctype="multipart/form-data">

<input type="hidden" name="itemId"
value="${item.itemId}">

<label class="mt-3">Item Name</label>
<input type="text" name="itemName"
value="<c:out value='${item.itemName}'/>"
class="form-control" required>

<label class="mt-3">Item Type</label>
<select name="itemType" class="form-select">
<option value="LOST">Lost</option>
<option value="FOUND">Found</option>
</select>

<label class="mt-3">Category</label>
<select name="categoryId" class="form-select">
<c:forEach var="cat" items="${categories}">
<option value="${cat.categoryId}">
<c:out value="${cat.categoryName}"/>
</option>
</c:forEach>
</select>

<label class="mt-3">Location</label>
<input type="text" name="location"
value="<c:out value='${item.location}'/>"
class="form-control" required>

<label class="mt-3">Description</label>
<textarea name="description"
class="form-control"><c:out value="${item.description}"/></textarea>

<label class="mt-3">Change Image</label>
<input type="file" name="image"
class="form-control" accept="image/*">

<button class="btn btn-primary mt-4">Update Item</button>

<a href="${pageContext.request.contextPath}/getAllItems?scope=mine"
class="btn btn-secondary mt-4">Cancel</a>

</form>
</div>

</div>
</div>
</div>

</body>
</html>
