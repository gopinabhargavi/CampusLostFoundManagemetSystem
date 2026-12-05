
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Manage Categories - CampusFind</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

    <style>
        * {
            font-family: 'Poppins', sans-serif;
        }

        body {
            min-height: 100vh;
            background: linear-gradient(135deg, #f5efff, #eee7ff, #faf5ff);
            color: #39244e;
        }

        .navbar {
            background: linear-gradient(110deg, #32134f, #59277d, #75419a);
            padding: 17px 0;
            box-shadow: 0 5px 20px rgba(54, 20, 79, 0.2);
        }

        .brand {
            color: white;
            font-size: 23px;
            font-weight: 800;
            letter-spacing: 0.5px;
        }

        .brand i {
            color: #f5c8ff;
            margin-right: 9px;
        }

        .dashboard-btn {
            background: white;
            color: #542477;
            border: none;
            border-radius: 25px;
            padding: 10px 22px;
            font-weight: 600;
            text-decoration: none;
            transition: 0.3s;
        }

        .dashboard-btn:hover {
            background: #f1ddff;
            color: #32134f;
            transform: translateY(-2px);
        }

        .page-header {
            margin-top: 40px;
            margin-bottom: 28px;
        }

        .page-title {
            color: #462064;
            font-size: 30px;
            font-weight: 800;
        }

        .page-subtitle {
            color: #88739c;
            font-size: 14px;
            margin-top: 8px;
        }

        .title-icon {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 48px;
            height: 48px;
            border-radius: 15px;
            background: linear-gradient(135deg, #713a9c, #a56bc5);
            color: white;
            margin-right: 10px;
            box-shadow: 0 5px 15px #cbb1df;
        }

        .content-card {
            background: rgba(255, 255, 255, 0.94);
            border: 1px solid rgba(255, 255, 255, 0.8);
            border-radius: 22px;
            padding: 28px;
            box-shadow: 0 8px 28px rgba(77, 40, 105, 0.10);
            margin-bottom: 28px;
        }

        .section-title {
            color: #4b2466;
            font-size: 19px;
            font-weight: 700;
            margin-bottom: 7px;
        }

        .section-subtitle {
            color: #9885a7;
            font-size: 12px;
            margin-bottom: 23px;
        }

        .form-label {
            color: #54376a;
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 8px;
        }

        .form-control {
            border: 1px solid #e5d8ef;
            border-radius: 12px;
            padding: 12px 15px;
            font-size: 13px;
            color: #4b3260;
            background: #fdfbff;
        }

        .form-control:focus {
            border-color: #a56bc5;
            box-shadow: 0 0 0 3px rgba(165, 107, 197, 0.13);
            background: white;
        }

        .add-btn {
            background: linear-gradient(110deg, #67358c, #9859ba);
            border: none;
            border-radius: 12px;
            padding: 12px 23px;
            color: white;
            font-size: 13px;
            font-weight: 600;
            transition: 0.3s;
        }

        .add-btn:hover {
            background: linear-gradient(110deg, #4e216e, #8143a5);
            color: white;
            transform: translateY(-2px);
        }

        .category-table {
            border-collapse: separate;
            border-spacing: 0 9px;
            margin-bottom: 0;
        }

        .category-table thead th {
            background: #542477;
            color: white;
            border: none;
            padding: 15px;
            font-size: 12px;
            font-weight: 600;
            white-space: nowrap;
        }

        .category-table thead th:first-child {
            border-radius: 10px 0 0 10px;
        }

        .category-table thead th:last-child {
            border-radius: 0 10px 10px 0;
        }

        .category-table tbody tr {
            background: #fbf8ff;
            box-shadow: 0 3px 10px rgba(70, 32, 100, 0.04);
        }

        .category-table tbody td {
            padding: 13px 12px;
            vertical-align: middle;
            border-top: 1px solid #f0e8f6;
            border-bottom: 1px solid #f0e8f6;
        }

        .category-table tbody td:first-child {
            border-left: 1px solid #f0e8f6;
            border-radius: 10px 0 0 10px;
        }

        .category-table tbody td:last-child {
            border-right: 1px solid #f0e8f6;
            border-radius: 0 10px 10px 0;
        }

        .category-id {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 32px;
            height: 32px;
            border-radius: 10px;
            background: #eee2fa;
            color: #713b98;
            font-size: 12px;
            font-weight: 700;
        }

        .category-input {
            min-width: 145px;
        }

        .description-input {
            min-width: 180px;
        }

        .update-btn {
            background: #75449b;
            color: white;
            border: none;
            border-radius: 8px;
            padding: 8px 12px;
            font-size: 11px;
            font-weight: 600;
        }

        .update-btn:hover {
            background: #542477;
            color: white;
        }

        .delete-btn {
            background: #fff0f1;
            color: #d4485b;
            border: 1px solid #ffd9de;
            border-radius: 8px;
            padding: 8px 12px;
            font-size: 11px;
            font-weight: 600;
        }

        .delete-btn:hover {
            background: #d4485b;
            color: white;
        }

        .empty-state {
            text-align: center;
            padding: 35px 15px !important;
            color: #907da0;
            font-size: 13px;
        }

        .empty-state i {
            display: block;
            font-size: 35px;
            color: #b28acb;
            margin-bottom: 12px;
        }

        .footer {
            text-align: center;
            color: #9a86aa;
            font-size: 12px;
            padding: 25px 10px;
        }

        .sparkle {
            position: fixed;
            color: rgba(150, 102, 184, 0.22);
            pointer-events: none;
            z-index: -1;
        }

        .sparkle-one {
            top: 25%;
            left: 4%;
            font-size: 25px;
        }

        .sparkle-two {
            top: 70%;
            right: 5%;
            font-size: 30px;
        }

        @media (max-width: 576px) {
            .page-title {
                font-size: 23px;
            }

            .content-card {
                padding: 18px;
            }

            .brand {
                font-size: 19px;
            }
        }
    </style>
</head>

<body>

<i class="fa-solid fa-sparkles sparkle sparkle-one"></i>
<i class="fa-solid fa-star sparkle sparkle-two"></i>

<!-- NAVBAR -->
<nav class="navbar">
    <div class="container d-flex justify-content-between align-items-center">

        <span class="brand">
            <i class="fa-solid fa-magnifying-glass-location"></i>
            CampusFind
        </span>

        <a href="${pageContext.request.contextPath}/admin.jsp"
           class="dashboard-btn">
            <i class="fa-solid fa-house me-2"></i>
            Dashboard
        </a>

    </div>
</nav>

<div class="container">

    <!-- PAGE HEADER -->
    <div class="page-header">
        <h2 class="page-title">
            <span class="title-icon">
                <i class="fa-solid fa-layer-group"></i>
            </span>
            Manage Categories
        </h2>

        <p class="page-subtitle">
            Create, update and organize categories for campus lost and found reports.
        </p>
    </div>

    <!-- ADD NEW CATEGORY -->
    <div class="content-card">

        <h4 class="section-title">
            <i class="fa-solid fa-circle-plus me-2"></i>
            Add New Category
        </h4>

        <p class="section-subtitle">
            Add a category so students can select it when submitting their reports.
        </p>

        <form action="${pageContext.request.contextPath}/manageCategory"
              method="post">

            <input type="hidden" name="action" value="add">

            <div class="mb-3">
                <label class="form-label">
                    <i class="fa-solid fa-tag me-1"></i>
                    Category Name
                </label>

                <input type="text"
                       name="categoryName"
                       class="form-control"
                       placeholder="Enter category name"
                       required>
            </div>

            <div class="mb-4">
                <label class="form-label">
                    <i class="fa-solid fa-align-left me-1"></i>
                    Description
                </label>

                <textarea name="description"
                          class="form-control"
                          rows="3"
                          placeholder="Enter category description"></textarea>
            </div>

            <button type="submit" class="btn add-btn">
                <i class="fa-solid fa-plus me-2"></i>
                Add Category
            </button>

        </form>
    </div>

    <!-- CATEGORY LIST -->
    <div class="content-card">

        <div class="d-flex justify-content-between align-items-center flex-wrap mb-3">
            <div>
                <h4 class="section-title mb-1">
                    <i class="fa-solid fa-list me-2"></i>
                    Category List
                </h4>

                <p class="section-subtitle mb-0">
                    View and manage all available categories.
                </p>
            </div>
        </div>

        <div class="table-responsive">

            <table class="table category-table">

                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Category Name</th>
                        <th>Description</th>
                        <th>Actions</th>
                    </tr>
                </thead>

                <tbody>

                    <c:forEach var="category" items="${categories}">

                        <tr>

                            <td>
                                <span class="category-id">
                                    <c:out value="${category.categoryId}"/>
                                </span>
                            </td>

                            <td>

                                <!-- EDIT CATEGORY FORM -->
                                <form action="${pageContext.request.contextPath}/manageCategory"
                                      method="post">

                                    <input type="hidden"
                                           name="action"
                                           value="edit">

                                    <input type="hidden"
                                           name="categoryId"
                                           value="${category.categoryId}">

                                    <input type="text"
                                           name="categoryName"
                                           class="form-control category-input"
                                           value="<c:out value='${category.categoryName}'/>"
                                           required>

                            </td>

                            <td>

                                    <textarea name="description"
                                              class="form-control description-input"
                                              rows="1"><c:out value="${category.description}"/></textarea>

                            </td>

                            <td>

                                    <button type="submit"
                                            class="btn update-btn">
                                        <i class="fa-solid fa-pen-to-square me-1"></i>
                                        Update
                                    </button>

                                </form>

                                <!-- DELETE CATEGORY FORM -->
                                <form action="${pageContext.request.contextPath}/manageCategory"
                                      method="post"
                                      class="d-inline"
                                      onsubmit="return confirm('Are you sure you want to delete this category?')">

                                    <input type="hidden"
                                           name="action"
                                           value="delete">

                                    <input type="hidden"
                                           name="categoryId"
                                           value="${category.categoryId}">

                                    <button type="submit" class="btn delete-btn">
                                        <i class="fa-solid fa-trash me-1"></i>
                                        Delete
                                    </button>

                                </form>

                            </td>

                        </tr>

                    </c:forEach>

                    <c:if test="${empty categories}">
                        <tr>
                            <td colspan="4" class="empty-state">
                                <i class="fa-solid fa-folder-open"></i>
                                No categories available.
                                <br>
                                Add your first category using the form above.
                            </td>
                        </tr>
                    </c:if>

                </tbody>

            </table>

        </div>
    </div>

</div>

<footer class="footer">
    <i class="fa-solid fa-heart me-1"></i>
    CampusFind — Organizing lost and found, one category at a time.
</footer>

</body>
</html>
