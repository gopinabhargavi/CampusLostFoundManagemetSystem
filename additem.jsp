
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Add ${selectedType} Item - CampusFind</title>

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
            padding: 10px 20px;
            font-size: 12px;
            font-weight: 600;
            text-decoration: none;
            transition: 0.3s;
        }

        .dashboard-btn:hover {
            background: #f1ddff;
            color: #32134f;
            transform: translateY(-2px);
        }

        .form-container {
            max-width: 720px;
            margin: 45px auto;
            padding: 35px;
            background: rgba(255,255,255,0.95);
            border: 1px solid rgba(255,255,255,0.8);
            border-radius: 24px;
            box-shadow: 0 12px 35px rgba(77,40,105,0.12);
        }

        .form-heading {
            color: #462064;
            font-size: 27px;
            font-weight: 800;
        }

        .form-subtitle {
            color: #907da0;
            font-size: 13px;
            margin-top: 8px;
            margin-bottom: 27px;
        }

        .heading-icon {
            width: 53px;
            height: 53px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            border-radius: 16px;
            background: linear-gradient(135deg, #713a9c, #a56bc5);
            color: white;
            font-size: 23px;
            margin-right: 12px;
            box-shadow: 0 5px 15px #cbb1df;
        }

        .form-label {
            color: #54376a;
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 9px;
        }

        .form-control, .form-select {
            border: 1px solid #e5d8ef;
            border-radius: 12px;
            padding: 12px 14px;
            font-size: 13px;
            color: #4b3260;
            background-color: #fdfbff;
        }

        .form-control:focus, .form-select:focus {
            border-color: #a56bc5;
            box-shadow: 0 0 0 3px rgba(165,107,197,0.13);
            background: white;
        }

        textarea.form-control {
            resize: vertical;
        }

        .type-display {
            background: #f1e6fc;
            color: #703b98;
            font-weight: 700;
            border: 1px solid #e3d1f2;
        }

        .type-note {
            font-size: 11px;
            color: #987eaa;
            margin-top: 6px;
        }

        .upload-box {
            background: #faf6ff;
            border: 1px dashed #c5a5dc;
            border-radius: 14px;
            padding: 17px;
        }

        .upload-note {
            font-size: 11px;
            color: #9885a7;
            margin-top: 8px;
        }

        .submit-btn {
            background: linear-gradient(110deg, #67358c, #9859ba);
            border: none;
            border-radius: 12px;
            padding: 13px;
            color: white;
            font-size: 14px;
            font-weight: 600;
            transition: 0.3s;
        }

        .submit-btn:hover {
            background: linear-gradient(110deg, #4e216e, #8143a5);
            color: white;
            transform: translateY(-2px);
        }

        .back-btn {
            background: #f0e8f7;
            color: #674583;
            border: 1px solid #e3d4ef;
            border-radius: 12px;
            padding: 12px;
            font-size: 13px;
            font-weight: 600;
            text-decoration: none;
            transition: 0.3s;
        }

        .back-btn:hover {
            background: #e4d4f1;
            color: #482263;
        }

        .alert {
            border: none;
            border-radius: 12px;
            font-size: 13px;
        }

        .footer {
            text-align: center;
            color: #9a86aa;
            font-size: 12px;
            padding: 20px 10px;
        }

        .sparkle {
            position: fixed;
            color: rgba(150,102,184,0.20);
            pointer-events: none;
            z-index: -1;
        }

        .sparkle-one {
            top: 25%;
            left: 5%;
            font-size: 25px;
        }

        .sparkle-two {
            top: 70%;
            right: 5%;
            font-size: 30px;
        }

        @media(max-width:576px) {
            .form-container {
                padding: 23px 18px;
                margin: 25px auto;
            }

            .form-heading {
                font-size: 22px;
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

        <a href="${pageContext.request.contextPath}/student.jsp"
           class="dashboard-btn">
            <i class="fa-solid fa-house me-2"></i>
            Dashboard
        </a>

    </div>
</nav>

<div class="container">

    <div class="form-container">

        <!-- FORM HEADER -->
        <h2 class="form-heading">
            <span class="heading-icon">
                <i class="fa-solid fa-box-open"></i>
            </span>
            Report ${selectedType} Item
        </h2>

        <p class="form-subtitle">
            Share the item details below to help your campus community.
        </p>

        <!-- ERROR MESSAGE -->
        <c:if test="${not empty errorMessage}">
            <div class="alert alert-danger">
                <i class="fa-solid fa-circle-exclamation me-2"></i>
                <c:out value="${errorMessage}"/>
            </div>
        </c:if>

        <!-- ADD ITEM FORM -->
        <form action="${pageContext.request.contextPath}/saveItem"
              method="post"
              enctype="multipart/form-data">

            <!-- ITEM TYPE -->
            <input type="hidden"
                   name="itemType"
                   value="${selectedType}">

            <div class="mb-4">
                <label class="form-label">
                    <i class="fa-solid fa-list-check me-2"></i>
                    Item Type
                </label>

                <input type="text"
                       class="form-control type-display"
                       value="${selectedType}"
                       readonly>

                <div class="type-note">
                    <i class="fa-solid fa-circle-info me-1"></i>
                    This is the report type selected from your dashboard.
                </div>
            </div>

            <!-- ITEM NAME -->
            <div class="mb-4">
                <label class="form-label">
                    <i class="fa-solid fa-tag me-2"></i>
                    Item Name
                </label>

                <input type="text"
                       name="itemName"
                       class="form-control"
                       placeholder="Example: Black College Bag"
                       required>
            </div>

            <!-- CATEGORY -->
            <div class="mb-4">
                <label class="form-label">
                    <i class="fa-solid fa-layer-group me-2"></i>
                    Category
                </label>

                <select name="categoryId"
                        class="form-select"
                        required>

                    <option value="">Select Category</option>

                    <c:forEach var="cat" items="${categories}">
                        <option value="${cat.categoryId}">
                            <c:out value="${cat.categoryName}"/>
                        </option>
                    </c:forEach>

                </select>

                <c:if test="${empty categories}">
                    <small class="text-danger d-block mt-2">
                        <i class="fa-solid fa-triangle-exclamation me-1"></i>
                        No categories available. Contact Admin.
                    </small>
                </c:if>
            </div>

            <!-- LOCATION -->
            <div class="mb-4">
                <label class="form-label">
                    <i class="fa-solid fa-location-dot me-2"></i>
                    Location
                </label>

                <input type="text"
                       name="location"
                       class="form-control"
                       placeholder="Where was the item lost or found?"
                       required>
            </div>

            <!-- DESCRIPTION -->
            <div class="mb-4">
                <label class="form-label">
                    <i class="fa-solid fa-align-left me-2"></i>
                    Description
                </label>

                <textarea name="description"
                          class="form-control"
                          rows="4"
                          placeholder="Enter item description"></textarea>
            </div>

            <!-- IMAGE -->
            <div class="mb-4">
                <label class="form-label">
                    <i class="fa-solid fa-camera me-2"></i>
                    Upload Item Image
                </label>

                <div class="upload-box">
                    <input type="file"
                           name="image"
                           class="form-control"
                           accept=".jpg,.jpeg,.png,.gif,.webp">

                    <p class="upload-note mb-0">
                        <i class="fa-solid fa-image me-1"></i>
                        Supported formats: JPG, JPEG, PNG, GIF and WEBP.
                    </p>
                </div>
            </div>

            <!-- BUTTONS -->
            <button type="submit" class="btn submit-btn w-100">
                <i class="fa-solid fa-paper-plane me-2"></i>
                Submit Report
            </button>

            <a href="${pageContext.request.contextPath}/student.jsp"
               class="btn back-btn w-100 mt-3">
                <i class="fa-solid fa-arrow-left me-2"></i>
                Back to Dashboard
            </a>

        </form>

    </div>
</div>

<footer class="footer">
    <i class="fa-solid fa-heart me-1"></i>
    CampusFind — Helping lost belongings find their way home.
</footer>

</body>
</html>
