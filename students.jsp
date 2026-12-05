
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Manage Students | CampusFind</title>

    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap"
          rel="stylesheet">

    <!-- Font Awesome -->
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Poppins', sans-serif;
            min-height: 100vh;
            color: #352052;
            background:
                radial-gradient(circle at 10% 15%, rgba(206,180,255,.4), transparent 28%),
                radial-gradient(circle at 90% 85%, rgba(255,190,225,.4), transparent 30%),
                linear-gradient(135deg, #f8f3ff, #f4edff, #fff5fb);
            overflow-x: hidden;
        }

        /* Sparkle decorations */

        .sparkle {
            position: fixed;
            color: #b58be9;
            opacity: .5;
            pointer-events: none;
            animation: twinkle 3s infinite ease-in-out;
            z-index: 0;
        }

        .sparkle.one {
            top: 18%;
            left: 5%;
            font-size: 22px;
        }

        .sparkle.two {
            top: 72%;
            right: 5%;
            font-size: 25px;
            animation-delay: 1s;
        }

        .sparkle.three {
            bottom: 10%;
            left: 18%;
            font-size: 17px;
            animation-delay: 1.5s;
        }

        @keyframes twinkle {
            0%, 100% {
                opacity: .2;
                transform: scale(.8);
            }

            50% {
                opacity: .9;
                transform: scale(1.3);
            }
        }

        /* Navbar */

        .navbar {
            background: rgba(55,30,92,.96);
            padding: 17px 0;
            box-shadow: 0 5px 25px rgba(54,28,90,.16);
        }

        .brand {
            color: white;
            font-size: 23px;
            font-weight: 800;
            text-decoration: none;
            letter-spacing: .5px;
        }

        .brand i {
            color: #e5c5ff;
            margin-right: 9px;
        }

        .dashboard-btn {
            color: white;
            border: 1px solid rgba(255,255,255,.55);
            border-radius: 30px;
            padding: 9px 20px;
            font-size: 12px;
            text-decoration: none;
            transition: .3s;
        }

        .dashboard-btn:hover {
            background: white;
            color: #522b82;
            transform: translateY(-2px);
        }

        /* Main section */

        .main-container {
            padding-top: 50px;
            padding-bottom: 60px;
            position: relative;
            z-index: 1;
        }

        .page-label {
            color: #9569bd;
            font-size: 12px;
            font-weight: 700;
            letter-spacing: 3px;
            text-transform: uppercase;
        }

        .page-title {
            color: #352052;
            font-size: 32px;
            font-weight: 800;
            margin-top: 10px;
        }

        .page-description {
            color: #897d96;
            font-size: 13px;
            margin-top: 10px;
        }

        /* Table card */

        .table-card {
            background: rgba(255,255,255,.88);
            border: 1px solid rgba(255,255,255,.95);
            border-radius: 22px;
            padding: 28px;
            margin-top: 32px;
            box-shadow: 0 12px 35px rgba(90,57,130,.09);
            backdrop-filter: blur(12px);
        }

        .table-heading {
            color: #352052;
            font-size: 18px;
            font-weight: 700;
            margin-bottom: 5px;
        }

        .table-subheading {
            color: #a094aa;
            font-size: 11px;
            margin-bottom: 0;
        }

        .admin-badge {
            background: #eee4ff;
            color: #7747a9;
            font-size: 11px;
            font-weight: 600;
            padding: 9px 15px;
            border-radius: 30px;
        }

        /* Table */

        .table-responsive {
            margin-top: 25px;
        }

        .student-table {
            border-collapse: separate;
            border-spacing: 0 9px;
            vertical-align: middle;
            margin-bottom: 0;
        }

        .student-table thead th {
            background: #f1e9fb;
            color: #69458e;
            font-size: 11px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: .7px;
            padding: 17px 15px;
            border: none;
            white-space: nowrap;
        }

        .student-table thead th:first-child {
            border-radius: 10px 0 0 10px;
        }

        .student-table thead th:last-child {
            border-radius: 0 10px 10px 0;
        }

        .student-table tbody tr {
            background: white;
            box-shadow: 0 3px 12px rgba(80,50,110,.04);
            transition: all .25s ease;
        }

        .student-table tbody tr:hover {
            background: #fcf9ff;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(80,50,110,.08);
        }

        .student-table tbody td {
            color: #62556f;
            font-size: 12px;
            padding: 17px 15px;
            border-top: 1px solid #f3edf8;
            border-bottom: 1px solid #f3edf8;
        }

        .student-table tbody td:first-child {
            border-left: 1px solid #f3edf8;
            border-radius: 10px 0 0 10px;
            color: #9165b7;
            font-weight: 700;
        }

        .student-table tbody td:last-child {
            border-right: 1px solid #f3edf8;
            border-radius: 0 10px 10px 0;
        }

        /* Student name */

        .student-icon {
            width: 35px;
            height: 35px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            background: #f0e5ff;
            color: #8756b8;
            border-radius: 50%;
            margin-right: 8px;
        }

        .student-name {
            color: #352052;
            font-weight: 600;
        }

        .email-text,
        .phone-text {
            color: #77678a;
        }

        /* Edit button */

        .btn-primary {
            background: linear-gradient(135deg, #9161c5, #68409e);
            border: none;
            border-radius: 9px;
            padding: 8px 14px;
            font-size: 11px;
            font-weight: 600;
            transition: .3s;
        }

        .btn-primary:hover {
            background: #68409e;
            transform: translateY(-2px);
        }

        /* Delete button */

        .btn-danger {
            background: #ffe5ed;
            color: #d34f79;
            border: none;
            border-radius: 9px;
            padding: 8px 14px;
            font-size: 11px;
            font-weight: 600;
            transition: .3s;
        }

        .btn-danger:hover {
            background: #d94e78;
            color: white;
            transform: translateY(-2px);
        }

        /* Empty state */

        .empty-state {
            text-align: center;
            padding: 45px 15px !important;
            color: #9687a3 !important;
            font-size: 13px !important;
        }

        .empty-state i {
            display: block;
            color: #c5a9e6;
            font-size: 35px;
            margin-bottom: 12px;
        }

        /* Footer */

        footer {
            text-align: center;
            color: #a497b1;
            font-size: 11px;
            padding: 20px 0 30px;
            position: relative;
            z-index: 1;
        }

        /* Responsive */

        @media(max-width: 768px) {

            .main-container {
                padding-top: 30px;
            }

            .page-title {
                font-size: 26px;
            }

            .table-card {
                padding: 16px;
            }

            .student-table tbody td {
                white-space: nowrap;
            }
        }

    </style>
</head>

<body>

    <!-- Sparkle decorations -->
    <span class="sparkle one">✦</span>
    <span class="sparkle two">✧</span>
    <span class="sparkle three">✦</span>

    <!-- Navbar -->
    <nav class="navbar">
        <div class="container d-flex justify-content-between align-items-center">

            <a href="${pageContext.request.contextPath}/" class="brand">
                <i class="fa-solid fa-magnifying-glass-location"></i>
                CampusFind
            </a>

            <!-- ORIGINAL DASHBOARD ENDPOINT -->
            <a href="${pageContext.request.contextPath}/admin.jsp"
               class="dashboard-btn">
                <i class="fa-solid fa-arrow-left me-2"></i>
                Dashboard
            </a>

        </div>
    </nav>

    <!-- Main content -->
    <div class="container main-container">

        <div class="page-label">
            Admin Control Center
        </div>

        <h2 class="page-title">
            <i class="fa-solid fa-user-graduate me-2"></i>
            Registered Students
        </h2>

        <p class="page-description">
            View, update and manage the students registered in your campus portal.
        </p>

        <!-- Student table card -->
        <div class="table-card">

            <div class="d-flex justify-content-between align-items-center flex-wrap gap-2">

                <div>
                    <h5 class="table-heading">
                        <i class="fa-solid fa-users me-2"></i>
                        Student Directory
                    </h5>

                    <p class="table-subheading">
                        Manage student information and account records.
                    </p>
                </div>

                <span class="admin-badge">
                    <i class="fa-solid fa-shield-halved me-1"></i>
                    Admin Access
                </span>

            </div>

            <div class="table-responsive">

                <table class="table table-hover student-table">

                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Name</th>
                            <th>Email</th>
                            <th>Phone</th>
                            <th class="text-center">Action</th>
                        </tr>
                    </thead>

                    <tbody>

                        <c:forEach var="student" items="${students}">

                            <tr>

                                <td>
                                    <c:out value="${student.userId}" />
                                </td>

                                <td>
                                    <span class="student-icon">
                                        <i class="fa-solid fa-user"></i>
                                    </span>

                                    <span class="student-name">
                                        <c:out value="${student.name}" />
                                    </span>
                                </td>

                                <td class="email-text">
                                    <i class="fa-regular fa-envelope me-1"></i>
                                    <c:out value="${student.email}" />
                                </td>

                                <td class="phone-text">
                                    <i class="fa-solid fa-phone me-1"></i>
                                    <c:out value="${student.phone}" />
                                </td>

                                <td class="text-center">

                                    <!-- ORIGINAL EDIT ENDPOINT -->
                                    <a href="${pageContext.request.contextPath}/manageStudent?action=edit&id=${student.userId}"
                                       class="btn btn-primary btn-sm">
                                        <i class="fa-solid fa-pen-to-square me-1"></i>
                                        Edit
                                    </a>

                                    <!-- ORIGINAL DELETE ENDPOINT -->
                                    <form action="${pageContext.request.contextPath}/manageStudent"
                                          method="post"
                                          class="d-inline"
                                          onsubmit="return confirm('Are you sure you want to delete this student?')">

                                        <input type="hidden"
                                               name="action"
                                               value="delete">

                                        <input type="hidden"
                                               name="userId"
                                               value="${student.userId}">

                                        <button type="submit"
                                                class="btn btn-danger btn-sm">
                                            <i class="fa-solid fa-trash me-1"></i>
                                            Delete
                                        </button>

                                    </form>

                                </td>

                            </tr>

                        </c:forEach>

                        <c:if test="${empty students}">
                            <tr>
                                <td colspan="5" class="empty-state">
                                    <i class="fa-solid fa-user-group"></i>
                                    No students registered yet.
                                </td>
                            </tr>
                        </c:if>

                    </tbody>

                </table>

            </div>

        </div>

    </div>

    <!-- Footer -->
    <footer>
        © 2026 CampusFind · Campus Lost & Found Portal
    </footer>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
