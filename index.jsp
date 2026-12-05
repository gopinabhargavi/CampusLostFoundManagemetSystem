
<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Campus Lost & Found Portal</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap"
          rel="stylesheet">

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background: #f5f7fb;
            color: #172554;
        }

        /* Navigation */
        .navbar {
            background: #10264a;
            padding: 16px 0;
        }

        .navbar-brand {
            color: white;
            font-size: 21px;
            font-weight: 700;
        }

        .navbar-brand i {
            color: #60a5fa;
            margin-right: 8px;
        }

        .nav-link-btn {
            text-decoration: none;
            padding: 9px 23px;
            border-radius: 25px;
            font-size: 14px;
            font-weight: 500;
            transition: .3s;
        }

        .login-btn {
            color: white;
            border: 1px solid white;
        }

        .login-btn:hover {
            background: white;
            color: #10264a;
        }

        .register-btn {
            color: #10264a;
            background: white;
        }

        .register-btn:hover {
            background: #bfdbfe;
        }

        /* Hero section */
        .hero {
            min-height: 540px;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            color: white;
            padding: 70px 20px;

            background:
                linear-gradient(rgba(9, 25, 52, .78),
                                rgba(9, 25, 52, .82)),
                url("https://images.unsplash.com/photo-1562774053-701939374585?auto=format&fit=crop&w=2000&q=85");

            background-size: cover;
            background-position: center;
        }

        .hero-content {
            max-width: 850px;
        }

        .hero-label {
            display: inline-block;
            padding: 9px 20px;
            border: 1px solid rgba(255,255,255,.5);
            border-radius: 30px;
            color: #dbeafe;
            font-size: 13px;
            letter-spacing: 1px;
            margin-bottom: 25px;
        }

        .hero h1 {
            font-size: clamp(36px, 5vw, 60px);
            font-weight: 800;
            line-height: 1.2;
            margin-bottom: 22px;
        }

        .hero h1 span {
            color: #93c5fd;
        }

        .hero p {
            color: #e2e8f0;
            font-size: 17px;
            line-height: 1.9;
            max-width: 720px;
            margin: 0 auto 32px;
        }

        .get-started {
            display: inline-block;
            text-decoration: none;
            color: #10264a;
            background: white;
            padding: 14px 35px;
            border-radius: 30px;
            font-weight: 600;
            transition: .3s;
        }

        .get-started:hover {
            background: #bfdbfe;
            color: #10264a;
            transform: translateY(-4px);
        }

        /* Feature section */
        .features-section {
            padding: 75px 0;
        }

        .section-heading {
            text-align: center;
            margin-bottom: 45px;
        }

        .section-heading h2 {
            font-size: 32px;
            font-weight: 700;
            color: #10264a;
        }

        .section-heading p {
            color: #64748b;
            margin-top: 10px;
        }

        .feature-card {
            background: white;
            padding: 38px 25px;
            border-radius: 15px;
            text-align: center;
            height: 100%;
            border: 1px solid #e5eaf2;
            box-shadow: 0 8px 25px rgba(15, 35, 70, .06);
            transition: .3s;
        }

        .feature-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 15px 35px rgba(15, 35, 70, .12);
        }

        .feature-icon {
            width: 75px;
            height: 75px;
            display: flex;
            justify-content: center;
            align-items: center;
            border-radius: 20px;
            margin: 0 auto 22px;
            background: #eaf2ff;
            color: #2563eb;
            font-size: 30px;
        }

        .feature-card h4 {
            color: #10264a;
            font-weight: 700;
            font-size: 19px;
            margin-bottom: 14px;
        }

        .feature-card p {
            color: #64748b;
            font-size: 14px;
            line-height: 1.8;
            margin-bottom: 0;
        }

        /* Bottom banner */
        .bottom-banner {
            background: #eaf2ff;
            padding: 35px 20px;
            border-radius: 15px;
            text-align: center;
        }

        .bottom-banner h4 {
            color: #10264a;
            font-weight: 700;
        }

        .bottom-banner p {
            color: #64748b;
            margin: 8px 0 0;
        }

        /* Footer */
        footer {
            background: #10264a;
            color: #cbd5e1;
            text-align: center;
            padding: 25px 15px;
            font-size: 13px;
        }

        @media(max-width: 576px) {
            .hero {
                min-height: 480px;
            }

            .hero h1 {
                font-size: 36px;
            }

            .navbar-brand {
                font-size: 17px;
            }
        }
    </style>
</head>

<body>

<!-- Navigation -->
<nav class="navbar">
    <div class="container">
        <a class="navbar-brand" href="index.jsp">
            <i class="fa-solid fa-magnifying-glass-location"></i>
            Campus Lost & Found
        </a>

        <div class="d-flex gap-2">
            <a href="login.jsp" class="nav-link-btn login-btn">Login</a>
            <a href="register.jsp" class="nav-link-btn register-btn">Register</a>
        </div>
    </div>
</nav>

<!-- Hero -->
<section class="hero">
    <div class="hero-content">

        <div class="hero-label">
            <i class="fa-solid fa-graduation-cap"></i>
            &nbsp; YOUR CAMPUS COMMUNITY
        </div>

        <h1>
            Lost It? Found It?<br>
            <span>Let's Reunite.</span>
        </h1>

        <p>
            A simple and trusted campus platform to report lost belongings,
            share found items, and help students reconnect with their
            valuable possessions.
        </p>

        <a href="login.jsp" class="get-started">
            Get Started &nbsp;
            <i class="fa-solid fa-arrow-right"></i>
        </a>

    </div>
</section>

<!-- Features -->
<section class="features-section">
    <div class="container">

        <div class="section-heading">
            <h2>How Can We Help You?</h2>
            <p>One campus. One community. Helping each other find what matters.</p>
        </div>

        <div class="row g-4">

            <div class="col-md-4">
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fa-solid fa-circle-exclamation"></i>
                    </div>

                    <h4>Report Lost Items</h4>

                    <p>
                        Lost your phone, ID card, bag or something important?
                        Report it with item details and help others identify it.
                    </p>
                </div>
            </div>

            <div class="col-md-4">
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fa-solid fa-hand-holding-heart"></i>
                    </div>

                    <h4>Report Found Items</h4>

                    <p>
                        Found something on campus?
                        Share its details and help return it to its rightful owner.
                    </p>
                </div>
            </div>

            <div class="col-md-4">
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fa-solid fa-magnifying-glass"></i>
                    </div>

                    <h4>Search & Find</h4>

                    <p>
                        Browse lost and found reports by category
                        and check item details to find your belongings.
                    </p>
                </div>
            </div>

        </div>

        <div class="bottom-banner mt-5">
            <h4>Small Acts of Kindness Make a Big Difference!</h4>
            <p>Let's make our campus a better place by helping one another.</p>
        </div>

    </div>
</section>

<!-- Footer -->
<footer>
    <p class="mb-1">
        © 2026 Campus Lost & Found Portal
    </p>
    <p class="mb-0">
        Bringing lost belongings back to their owners.
    </p>
</footer>

</body>
</html>
