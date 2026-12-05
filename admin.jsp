
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard | CampusFind</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">

    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Poppins', sans-serif;
            min-height: 100vh;
            color: #292044;
            background:
                radial-gradient(circle at 10% 15%, rgba(206, 180, 255, .45), transparent 28%),
                radial-gradient(circle at 90% 80%, rgba(255, 190, 225, .45), transparent 30%),
                linear-gradient(135deg, #f8f3ff, #f4edff, #fff5fb);
            overflow-x: hidden;
        }

        /* Sparkles */
        .sparkle {
            position: fixed;
            color: #b58be9;
            opacity: .55;
            pointer-events: none;
            animation: twinkle 3s infinite ease-in-out;
        }

        .sparkle.one { top: 18%; left: 7%; font-size: 20px; }
        .sparkle.two { top: 70%; left: 92%; font-size: 24px; animation-delay: 1s; }
        .sparkle.three { top: 88%; left: 18%; font-size: 15px; animation-delay: 1.5s; }
        .sparkle.four { top: 12%; right: 12%; font-size: 17px; animation-delay: .7s; }

        @keyframes twinkle {
            0%, 100% { opacity: .2; transform: scale(.8); }
            50% { opacity: .9; transform: scale(1.3); }
        }

        /* Navbar */
        .navbar {
            background: rgba(55, 30, 92, .94);
            backdrop-filter: blur(15px);
            padding: 16px 0;
            box-shadow: 0 5px 25px rgba(54, 28, 90, .16);
        }

        .brand {
            color: white;
            font-size: 23px;
            font-weight: 800;
            letter-spacing: .5px;
        }

        .brand i {
            color: #e5c5ff;
            margin-right: 9px;
        }

        .logout-btn {
            color: white;
            border: 1px solid rgba(255,255,255,.5);
            border-radius: 30px;
            padding: 9px 22px;
            font-size: 13px;
            transition: .3s;
        }

        .logout-btn:hover {
            background: #fff;
            color: #522b82;
            transform: translateY(-2px);
        }

        /* Main */
        .dashboard {
            padding-top: 55px;
            padding-bottom: 60px;
            position: relative;
            z-index: 1;
        }

        .welcome-label {
            color: #9368bd;
            font-size: 12px;
            font-weight: 700;
            letter-spacing: 3px;
            text-transform: uppercase;
        }

        .welcome-title {
            font-size: clamp(27px, 4vw, 38px);
            font-weight: 800;
            color: #352052;
            margin-top: 8px;
        }

        .welcome-text {
            color: #81738f;
            font-size: 14px;
            margin-top: 10px;
        }

        .dashboard-tag {
            display: inline-block;
            background: #eee2ff;
            color: #7145a1;
            padding: 8px 16px;
            border-radius: 30px;
            font-size: 12px;
            font-weight: 600;
        }

        /* Dashboard cards */
        .dashboard-card {
            height: 100%;
            padding: 30px;
            border-radius: 23px;
            background: rgba(255, 255, 255, .78);
            border: 1px solid rgba(255,255,255,.9);
            box-shadow: 0 12px 35px rgba(90, 57, 130, .09);
            transition: all .35s ease;
            position: relative;
            overflow: hidden;
        }

        .dashboard-card::before {
            content: "";
            position: absolute;
            width: 130px;
            height: 130px;
            border-radius: 50%;
            right: -55px;
            top: -55px;
            background: rgba(205, 175, 245, .16);
        }

        .dashboard-card:hover {
            transform: translateY(-9px);
            box-shadow: 0 20px 45px rgba(90, 57, 130, .17);
        }

        .icon-box {
            width: 65px;
            height: 65px;
            border-radius: 19px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 25px;
            margin-bottom: 23px;
        }

        .students-icon {
            color: #8050b5;
            background: #f0e4ff;
        }

        .items-icon {
            color: #d15b99;
            background: #ffe5f1;
        }

        .category-icon {
            color: #477eaf;
            background: #e2f1ff;
        }

        .card-label {
            color: #897d96;
            font-size: 13px;
            font-weight: 500;
        }

        .card-number {
            color: #352052;
            font-size: 38px;
            font-weight: 800;
            margin: 8px 0 22px;
        }

        .card-title {
            color: #352052;
            font-size: 19px;
            font-weight: 700;
            margin-bottom: 8px;
        }

        .card-description {
            color: #95899e;
            font-size: 12px;
            margin-bottom: 24px;
            line-height: 1.7;
        }

        .action-btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 9px;
            padding: 11px 20px;
            border-radius: 12px;
            text-decoration: none;
            font-size: 12px;
            font-weight: 600;
            color: white;
            transition: .3s;
        }

        .action-btn:hover {
            color: white;
            transform: translateY(-3px);
            filter: brightness(1.08);
        }

        .students-btn {
            background: linear-gradient(135deg, #9161c5, #68409e);
            box-shadow: 0 7px 18px rgba(120, 76, 170, .2);
        }

        .items-btn {
            background: linear-gradient(135deg, #e47bad, #c64d88);
            box-shadow: 0 7px 18px rgba(205, 82, 142, .2);
        }

        .category-btn {
            background: linear-gradient(135deg, #65a6d5, #407da9);
            box-shadow: 0 7px 18px rgba(65, 130, 180, .2);
        }

        /* Bottom note */
        .bottom-note {
            margin-top: 40px;
            padding: 20px 25px;
            border-radius: 18px;
            background: rgba(255,255,255,.65);
            border: 1px solid rgba(255,255,255,.9);
            color: #857693;
            font-size: 12px;
        }

        .bottom-note i {
            color: #a276d0;
            margin-right: 8px;
        }

        footer {
            text-align: center;
            color: #a497b1;
            font-size: 11px;
            padding: 20px 0 30px;
        }

        @media(max-width: 768px) {
            .dashboard { padding-top: 35px; }
            .dashboard-card { padding: 25px; }
            .welcome-title { font-size: 28px; }
        }
    </style>
</head>

<body>

    <!-- Sparkles -->
    <span class="sparkle one">✦</span>
    <span class="sparkle two">✧</span>
    <span class="sparkle three">✦</span>
    <span class="sparkle four">✧</span>

    <!-- Navbar -->
    <nav class="navbar">
        <div class="container d-flex justify-content-between align-items-center">
            <div class="brand">
                <i class="fa-solid fa-magnifying-glass-location"></i>
                CampusFind
            </div>

            <a href="${pageContext.request.contextPath}/logout"
               class="btn logout-btn">
                <i class="fa-solid fa-right-from-bracket me-2"></i>Logout
            </a>
        </div>
    </nav>

    <!-- Dashboard -->
    <main class="container dashboard">

        <div class="d-flex flex-wrap justify-content-between align-items-end gap-3 mb-5">
            <div>
                <div class="welcome-label">Admin Control Center</div>
                <h1 class="welcome-title">Welcome, Administrator! <span>✨</span></h1>
                <p class="welcome-text">
                    Manage your campus community and keep every lost item one step closer to home.
                </p>
            </div>

            <span class="dashboard-tag">
                <i class="fa-solid fa-shield-halved me-2"></i>Administrator Access
            </span>
        </div>

        <div class="row g-4">

            <!-- Students -->
            <div class="col-lg-4 col-md-6">
                <div class="dashboard-card">
                    <div class="icon-box students-icon">
                        <i class="fa-solid fa-user-graduate"></i>
                    </div>

                    <div class="card-label">Registered Campus Members</div>
                    <div class="card-number">
                        <c:out value="${studentCount}" />
                    </div>

                    <h5 class="card-title">Student Management</h5>
                    <p class="card-description">
                        View and manage registered students in your campus community.
                    </p>

                    <a href="${pageContext.request.contextPath}/manageStudent"
                       class="action-btn students-btn">
                        Manage Students <i class="fa-solid fa-arrow-right"></i>
                    </a>
                </div>
            </div>

            <!-- Items -->
            <div class="col-lg-4 col-md-6">
                <div class="dashboard-card">
                    <div class="icon-box items-icon">
                        <i class="fa-solid fa-box-open"></i>
                    </div>

                    <div class="card-label">Total Lost & Found Reports</div>
                    <div class="card-number">
                        <c:out value="${itemCount}" />
                    </div>

                    <h5 class="card-title">Item Management</h5>
                    <p class="card-description">
                        Review lost and found reports, update item details and manage claimed status.
                    </p>

                    <a href="${pageContext.request.contextPath}/getAllItems"
                       class="action-btn items-btn">
                        Manage Items <i class="fa-solid fa-arrow-right"></i>
                    </a>
                </div>
            </div>

            <!-- Categories -->
            <div class="col-lg-4 col-md-6">
                <div class="dashboard-card">
                    <div class="icon-box category-icon">
                        <i class="fa-solid fa-layer-group"></i>
                    </div>

                    <div class="card-label">Organize Campus Reports</div>
                    <div class="card-number">
                        <i class="fa-solid fa-tags"></i>
                    </div>

                    <h5 class="card-title">Category Management</h5>
                    <p class="card-description">
                        Add, edit and organize categories that students can select when reporting items.
                    </p>

                    <a href="${pageContext.request.contextPath}/manageCategory"
                       class="action-btn category-btn">
                        Manage Categories <i class="fa-solid fa-arrow-right"></i>
                    </a>
                </div>
            </div>

        </div>

        <div class="bottom-note">
            <i class="fa-solid fa-circle-info"></i>
            <strong>Admin Tip:</strong>
            Keep categories updated and review new item reports regularly to help students find their belongings.
        </div>

    </main>

    <footer>
        © 2026 CampusFind · Campus Lost & Found Portal
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>