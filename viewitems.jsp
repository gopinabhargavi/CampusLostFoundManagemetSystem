
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>${pageTitle} - CampusFind</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700;800&display=swap"
          rel="stylesheet">

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

    <style>
        * {
            font-family: 'Poppins', sans-serif;
        }

        body {
            min-height: 100vh;
            background: linear-gradient(135deg, #f5efff, #eee7ff, #faf5ff);
            color: #35234d;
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
            transition: 0.3s;
            text-decoration: none;
        }

        .dashboard-btn:hover {
            background: #f1ddff;
            color: #32134f;
            transform: translateY(-2px);
        }

        .page-header {
            margin-top: 42px;
            margin-bottom: 30px;
        }

        .page-title {
            font-size: 30px;
            font-weight: 800;
            color: #462064;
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

        .item-card {
            border: none;
            border-radius: 22px;
            overflow: hidden;
            height: 100%;
            background: rgba(255, 255, 255, 0.95);
            box-shadow: 0 8px 25px rgba(77, 40, 105, 0.10);
            transition: all 0.3s ease;
        }

        .item-card:hover {
            transform: translateY(-7px);
            box-shadow: 0 15px 35px rgba(77, 40, 105, 0.18);
        }

        .image-wrapper {
            height: 210px;
            overflow: hidden;
            background: #f1e8fa;
        }

        .item-image {
            width: 100%;
            height: 210px;
            object-fit: cover;
            transition: transform 0.4s ease;
        }

        .item-card:hover .item-image {
            transform: scale(1.05);
        }

        .no-image {
            height: 210px;
            background: linear-gradient(135deg, #eee1fa, #f8efff);
            color: #9874b2;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        .no-image i {
            font-size: 42px;
        }

        .card-body {
            padding: 23px;
        }

        .card-title {
            color: #47215f;
            font-size: 19px;
            font-weight: 700;
            margin-bottom: 18px;
            overflow-wrap: anywhere;
        }

        .detail-row {
            display: flex;
            align-items: flex-start;
            gap: 10px;
            margin-bottom: 12px;
            font-size: 13px;
            color: #766481;
            overflow-wrap: anywhere;
        }

        .detail-row i {
            color: #945bb4;
            width: 17px;
            margin-top: 3px;
            flex-shrink: 0;
        }

        .detail-row strong {
            color: #4e3265;
            margin-right: 4px;
        }

        .item-type {
            display: inline-block;
            padding: 6px 13px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: 700;
            background: #f0e4ff;
            color: #70399a;
            margin-bottom: 15px;
        }

        .status-badge {
            display: inline-block;
            border-radius: 20px;
            padding: 7px 13px;
            font-size: 11px;
            font-weight: 700;
        }

        .status-available {
            background: #dcfce7;
            color: #15803d;
        }

        .status-claimed {
            background: #eee7f2;
            color: #725d7e;
        }

        .claim-btn {
            border: none;
            border-radius: 12px;
            padding: 11px;
            font-size: 13px;
            font-weight: 600;
            color: white;
            background: linear-gradient(110deg, #a45b22, #d68b38);
            transition: 0.3s;
        }

        .claim-btn:hover {
            background: linear-gradient(110deg, #87451b, #bd7027);
            color: white;
            transform: translateY(-2px);
        }

        /* Reporter Details */
        .reporter-box {
            margin-top: 18px;
            padding: 15px;
            border-radius: 15px;
            background: linear-gradient(135deg, #f8f2ff, #eee4fa);
            border: 1px solid #e3d3f2;
        }

        .reporter-heading {
            color: #67358c;
            font-size: 14px;
            font-weight: 700;
            margin-bottom: 12px;
        }

        .reporter-box .detail-row {
            margin-bottom: 9px;
            color: #6e5b7d;
        }

        .reporter-box .detail-row:last-child {
            margin-bottom: 0;
        }

        .reporter-box .detail-row i {
            color: #8952ad;
        }

        .empty-box {
            background: rgba(255,255,255,0.85);
            border: 1px dashed #c6a9dc;
            border-radius: 20px;
            padding: 45px 20px;
            text-align: center;
            color: #806a91;
        }

        .empty-box i {
            font-size: 45px;
            color: #a77ac5;
            margin-bottom: 15px;
        }

        .alert {
            border: none;
            border-radius: 13px;
            padding: 15px 20px;
        }

        .footer {
            text-align: center;
            color: #9a86aa;
            font-size: 12px;
            padding: 35px 10px 20px;
        }

        .sparkle {
            position: fixed;
            color: rgba(150, 102, 184, 0.22);
            pointer-events: none;
            z-index: -1;
        }

        .sparkle-one {
            top: 22%;
            left: 5%;
            font-size: 25px;
        }

        .sparkle-two {
            top: 65%;
            right: 5%;
            font-size: 30px;
        }

        @media (max-width: 576px) {
            .page-title {
                font-size: 23px;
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

        <c:choose>
            <c:when test="${sessionScope.role == 'ADMIN'}">
                <a href="${pageContext.request.contextPath}/admin.jsp"
                   class="dashboard-btn">
                    <i class="fa-solid fa-house me-2"></i>Dashboard
                </a>
            </c:when>

            <c:otherwise>
                <a href="${pageContext.request.contextPath}/student.jsp"
                   class="dashboard-btn">
                    <i class="fa-solid fa-house me-2"></i>Dashboard
                </a>
            </c:otherwise>
        </c:choose>

    </div>
</nav>

<div class="container">

    <!-- PAGE HEADER -->
    <div class="page-header">

        <h2 class="page-title">
            <span class="title-icon">
                <i class="fa-solid fa-box-open"></i>
            </span>

            <c:out value="${pageTitle}"/>
        </h2>

        <p class="page-subtitle">
            Explore lost and found reports shared by your campus community.
        </p>

    </div>

    <!-- SUCCESS MESSAGE -->
    <c:if test="${param.message == 'success'}">
        <div class="alert alert-success">
            <i class="fa-solid fa-circle-check me-2"></i>
            Your report was submitted successfully.
        </div>
    </c:if>

    <!-- EMPTY MESSAGE -->
    <c:if test="${empty items}">
        <div class="empty-box">
            <i class="fa-solid fa-folder-open"></i>
            <h5 class="fw-bold">No Items Found</h5>
            <p class="mb-0">
                There are no reports to display right now.
            </p>
        </div>
    </c:if>

    <!-- ITEM CARDS -->
    <div class="row g-4">

        <c:forEach var="item" items="${items}">

            <div class="col-lg-4 col-md-6">

                <div class="card item-card">

                    <!-- ITEM IMAGE -->
                    <div class="image-wrapper">

                        <c:choose>

                            <c:when test="${not empty item.imagePath}">
                                <img
                                    src="${pageContext.request.contextPath}/${item.imagePath}"
                                    class="item-image"
                                    alt="Item Image">
                            </c:when>

                            <c:otherwise>
                                <div class="no-image">
                                    <i class="fa-regular fa-image"></i>
                                    <span>No Image Available</span>
                                </div>
                            </c:otherwise>

                        </c:choose>

                    </div>

                    <div class="card-body">

                        <!-- ITEM TYPE -->
                        <span class="item-type">
                            <i class="fa-solid fa-tag me-1"></i>
                            <c:out value="${item.itemType}"/>
                        </span>

                        <!-- ITEM NAME -->
                        <h5 class="card-title">
                            <c:out value="${item.itemName}"/>
                        </h5>

                        <!-- CATEGORY -->
                        <div class="detail-row">
                            <i class="fa-solid fa-layer-group"></i>
                            <div>
                                <strong>Category:</strong>
                                <c:out value="${item.categoryName}"/>
                            </div>
                        </div>

                        <!-- LOCATION -->
                        <div class="detail-row">
                            <i class="fa-solid fa-location-dot"></i>
                            <div>
                                <strong>Location:</strong>
                                <c:out value="${item.location}"/>
                            </div>
                        </div>

                        <!-- DESCRIPTION -->
                        <div class="detail-row">
                            <i class="fa-solid fa-align-left"></i>
                            <div>
                                <strong>Description:</strong>
                                <c:out value="${item.description}"/>
                            </div>
                        </div>

                        <!-- REPORTER DETAILS -->
                        <div class="reporter-box">

                            <h6 class="reporter-heading">
                                <i class="fa-solid fa-user-circle me-2"></i>
                                Reporter Details
                            </h6>

                            <div class="detail-row">
                                <i class="fa-solid fa-user"></i>
                                <div>
                                    <strong>Name:</strong>
                                    <c:out value="${item.userName}"/>
                                </div>
                            </div>

                            <div class="detail-row">
                                <i class="fa-solid fa-envelope"></i>
                                <div>
                                    <strong>Email:</strong>
                                    <c:out value="${item.userEmail}"/>
                                </div>
                            </div>

                            <c:if test="${sessionScope.role == 'ADMIN'}">
                                <div class="detail-row">
                                    <i class="fa-solid fa-phone"></i>
                                    <div>
                                        <strong>Phone:</strong>
                                        <c:out value="${item.userPhone}"/>
                                    </div>
                                </div>
                            </c:if>

                        </div>

                        <!-- STATUS -->
                        <div class="detail-row align-items-center mt-3">

                            <i class="fa-solid fa-circle-info"></i>

                            <div>
                                <strong>Status:</strong>

                                <c:choose>

                                    <c:when test="${item.status == 'CLAIMED'}">
                                        <span class="status-badge status-claimed">
                                            <i class="fa-solid fa-check me-1"></i>
                                            CLAIMED
                                        </span>
                                    </c:when>

                                    <c:otherwise>
                                        <span class="status-badge status-available">
                                            <i class="fa-solid fa-circle-check me-1"></i>
                                            AVAILABLE
                                        </span>
                                    </c:otherwise>

                                </c:choose>

                            </div>

                        </div>

                        <!-- ADMIN ONLY: MARK AS CLAIMED -->
                        <c:if test="${sessionScope.role == 'ADMIN'}">

                            <c:if test="${item.status == 'AVAILABLE'}">

                                <form action="${pageContext.request.contextPath}/updateItemStatus"
                                      method="post">

                                    <input type="hidden"
                                           name="itemId"
                                           value="${item.itemId}">

                                    <button type="submit"
                                            class="btn claim-btn w-100 mt-3"
                                            onclick="return confirm('Are you sure you want to mark this item as claimed?');">

                                        <i class="fa-solid fa-check-double me-2"></i>
                                        Mark as Claimed

                                    </button>

                                </form>

                            </c:if>

                        </c:if>

                    </div>
                </div>
            </div>

        </c:forEach>

    </div>

</div>

<!-- FOOTER -->
<footer class="footer">
    <i class="fa-solid fa-heart me-1"></i>
    CampusFind — Helping lost belongings find their way home.
</footer>

</body>
</html>
