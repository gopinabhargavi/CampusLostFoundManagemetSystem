
<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Student Dashboard - CampusFind</title>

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

        .logout-btn {
            background: #fff;
            color: #a33c65;
            border: none;
            border-radius: 25px;
            padding: 10px 22px;
            font-size: 13px;
            font-weight: 600;
            text-decoration: none;
            transition: 0.3s;
        }

        .logout-btn:hover {
            background: #ffe5ef;
            color: #8d244e;
            transform: translateY(-2px);
        }

        .welcome-section {
            margin-top: 48px;
            margin-bottom: 32px;
        }

        .welcome-title {
            color: #462064;
            font-size: 31px;
            font-weight: 800;
        }

        .welcome-title span {
            color: #9258b5;
        }

        .welcome-text {
            color: #88739c;
            font-size: 14px;
            margin-top: 10px;
        }

        .welcome-icon {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 45px;
            height: 45px;
            background: linear-gradient(135deg, #713a9c, #a56bc5);
            color: white;
            border-radius: 14px;
            margin-right: 9px;
            box-shadow: 0 5px 15px #cbb1df;
        }

        .section-heading {
            color: #583276;
            font-size: 18px;
            font-weight: 700;
            margin-bottom: 20px;
        }

        .dashboard-card {
            position: relative;
            overflow: hidden;
            border: 1px solid rgba(255,255,255,0.8);
            border-radius: 22px;
            background: rgba(255,255,255,0.92);
            padding: 27px;
            height: 100%;
            box-shadow: 0 8px 25px rgba(77,40,105,0.09);
            transition: all 0.3s ease;
        }

        .dashboard-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 16px 35px rgba(77,40,105,0.16);
        }

        .dashboard-card::after {
            content: "";
            position: absolute;
            width: 115px;
            height: 115px;
            border-radius: 50%;
            background: rgba(173,127,204,0.09);
            right: -40px;
            top: -45px;
        }

        .card-icon {
            display: flex;
            align-items: center;
            justify-content: center;
            width: 57px;
            height: 57px;
            border-radius: 17px;
            font-size: 23px;
            margin-bottom: 21px;
        }

        .icon-lost {
            background: #fff0df;
            color: #d88b31;
        }

        .icon-found {
            background: #e3f8eb;
            color: #2c9b62;
        }

        .icon-search {
            background: #eee4ff;
            color: #8050b3;
        }

        .icon-reports {
            background: #e5eaff;
            color: #526cc5;
        }

        .dashboard-card h5 {
            color: #4b2466;
            font-size: 17px;
            font-weight: 700;
            margin-bottom: 10px;
        }

        .dashboard-card p {
            color: #887b94;
            font-size: 12px;
            line-height: 1.8;
            min-height: 43px;
            margin-bottom: 22px;
        }

        .action-btn {
            display: block;
            width: 100%;
            border: none;
            border-radius: 11px;
            padding: 11px 13px;
            text-align: center;
            text-decoration: none;
            color: white;
            font-size: 12px;
            font-weight: 600;
            transition: 0.3s;
        }

        .action-btn:hover {
            color: white;
            transform: translateY(-2px);
            filter: brightness(0.94);
        }

        .btn-lost {
            background: linear-gradient(110deg, #c47a27, #e6a34d);
        }

        .btn-found {
            background: linear-gradient(110deg, #258653, #50b87c);
        }

        .btn-search {
            background: linear-gradient(110deg, #70409c, #a16ac5);
        }

        .btn-reports {
            background: linear-gradient(110deg, #4b60ae, #788be0);
        }

        .welcome-banner {
            background: linear-gradient(110deg, #492064, #77449a, #a16ac5);
            border-radius: 22px;
            padding: 25px 30px;
            color: white;
            margin-bottom: 35px;
            box-shadow: 0 9px 25px rgba(87, 43, 119, 0.18);
        }

        .welcome-banner h5 {
            font-size: 17px;
            font-weight: 700;
        }

        .welcome-banner p {
            font-size: 12px;
            color: #eadcf5;
            margin-bottom: 0;
        }

        .banner-icon {
            font-size: 38px;
            color: #f1d9ff;
        }

        .footer {
            text-align: center;
            color: #9a86aa;
            font-size: 12px;
            padding: 40px 10px 20px;
        }

        .sparkle {
            position: fixed;
            color: rgba(150,102,184,0.20);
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

        @media(max-width: 576px) {
            .welcome-title {
                font-size: 23px;
            }

            .brand {
                font-size: 19px;
            }

            .dashboard-card {
                padding: 22px;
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

        <a href="${pageContext.request.contextPath}/logout"
           class="logout-btn">
            <i class="fa-solid fa-right-from-bracket me-2"></i>
            Logout
        </a>

    </div>
</nav>

<div class="container">

    <!-- WELCOME SECTION -->
    <div class="welcome-section">

        <h2 class="welcome-title">
            <span class="welcome-icon">
                <i class="fa-solid fa-user-graduate"></i>
            </span>
            Welcome, <span>${sessionScope.loggedInUser.name}</span>
        </h2>

        <p class="welcome-text">
            Manage your lost and found reports here. We're here to help you find what matters!
        </p>

    </div>

    <!-- WELCOME BANNER -->
    <div class="welcome-banner">

        <div class="row align-items-center">

            <div class="col-9">
                <h5>
                    <i class="fa-solid fa-hand-sparkles me-2"></i>
                    Welcome to your CampusFind Dashboard!
                </h5>

                <p>
                    Report lost belongings, share found items and help your campus community.
                </p>
            </div>

            <div class="col-3 text-end">
                <i class="fa-solid fa-box-open banner-icon"></i>
            </div>

        </div>

    </div>

    <!-- DASHBOARD CARDS -->
    <h5 class="section-heading">
        <i class="fa-solid fa-grid-2 me-2"></i>
        Your Dashboard
    </h5>

    <div class="row g-4">

        <!-- ADD LOST ITEM -->
        <div class="col-lg-4 col-md-6">

            <div class="dashboard-card">

                <div class="card-icon icon-lost">
                    <i class="fa-solid fa-magnifying-glass"></i>
                </div>

                <h5>Add Lost Item</h5>

                <p>
                    Lost something on campus? Share its details so others can help you find it.
                </p>

                <a href="${pageContext.request.contextPath}/saveItem?type=LOST"
                   class="action-btn btn-lost">
                    <i class="fa-solid fa-plus me-2"></i>
                    Report Lost Item
                </a>

            </div>

        </div>

        <!-- ADD FOUND ITEM -->
        <div class="col-lg-4 col-md-6">

            <div class="dashboard-card">

                <div class="card-icon icon-found">
                    <i class="fa-solid fa-hand-holding-heart"></i>
                </div>

                <h5>Add Found Item</h5>

                <p>
                    Found something that belongs to someone? Report it and help reunite it with its owner.
                </p>

                <a href="${pageContext.request.contextPath}/saveItem?type=FOUND"
                   class="action-btn btn-found">
                    <i class="fa-solid fa-plus me-2"></i>
                    Report Found Item
                </a>

            </div>

        </div>

        <!-- VIEW LOST ITEMS -->
        <div class="col-lg-4 col-md-6">

            <div class="dashboard-card">

                <div class="card-icon icon-search">
                    <i class="fa-solid fa-box-open"></i>
                </div>

                <h5>View Lost Items</h5>

                <p>
                    Browse items reported missing by other students across your campus.
                </p>

                <a href="${pageContext.request.contextPath}/getAllItems?type=LOST"
                   class="action-btn btn-search">
                    <i class="fa-solid fa-eye me-2"></i>
                    View Lost Items
                </a>

            </div>

        </div>

        <!-- VIEW FOUND ITEMS -->
        <div class="col-lg-4 col-md-6">

            <div class="dashboard-card">

                <div class="card-icon icon-found">
                    <i class="fa-solid fa-circle-check"></i>
                </div>

                <h5>View Found Items</h5>

                <p>
                    Explore found belongings reported by students and help identify their owners.
                </p>

                <a href="${pageContext.request.contextPath}/getAllItems?type=FOUND"
                   class="action-btn btn-found">
                    <i class="fa-solid fa-eye me-2"></i>
                    View Found Items
                </a>

            </div>

        </div>

        <!-- MY REPORTS -->
        <div class="col-lg-4 col-md-6">

            <div class="dashboard-card">

                <div class="card-icon icon-reports">
                    <i class="fa-solid fa-clipboard-list"></i>
                </div>

                <h5>My Reports</h5>

                <p>
                    View and manage all the lost and found reports submitted by you.
                </p>

                <a href="${pageContext.request.contextPath}/getAllItems?scope=mine"
                   class="action-btn btn-reports">
                    <i class="fa-solid fa-folder-open me-2"></i>
                    My Reports
                </a>

            </div>

        </div>

    </div>

</div>

<footer class="footer">
    <i class="fa-solid fa-heart me-1"></i>
    CampusFind — Helping lost belongings find their way home.
</footer>

</body>
</html>
