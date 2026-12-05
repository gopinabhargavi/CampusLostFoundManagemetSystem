
<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>CampusFind | Login</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <!-- Icons -->
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

    <!-- Font -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap"
          rel="stylesheet">

    <style>
        body {
            min-height: 100vh;
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #21143b, #593b88, #25183f);
            overflow-x: hidden;
        }

        .sparkle {
            position: fixed;
            color: #f1d9ff;
            animation: sparkle 3s infinite ease-in-out;
            pointer-events: none;
        }

        .s1 { top: 10%; left: 8%; }
        .s2 { top: 22%; right: 10%; animation-delay: 1s; }
        .s3 { bottom: 12%; left: 15%; animation-delay: 1.5s; }
        .s4 { bottom: 20%; right: 12%; animation-delay: .5s; }

        @keyframes sparkle {
            0%, 100% { opacity: .25; transform: scale(.7) rotate(0); }
            50% { opacity: 1; transform: scale(1.4) rotate(45deg); }
        }

        .main-card {
            max-width: 1050px;
            border: 1px solid rgba(255,255,255,.2);
            border-radius: 25px;
            overflow: hidden;
            background: rgba(255,255,255,.09);
            backdrop-filter: blur(18px);
            box-shadow: 0 25px 80px rgba(0,0,0,.3);
        }

        .visual-panel {
            min-height: 620px;
            background:
                linear-gradient(rgba(43,24,75,.76), rgba(43,24,75,.92)),
                url("https://images.unsplash.com/photo-1562774053-701939374585?auto=format&fit=crop&w=1200&q=85")
                center/cover;
            color: white;
        }

        .visual-title {
            font-size: clamp(32px, 4vw, 46px);
            font-weight: 800;
            line-height: 1.2;
        }

        .visual-title span {
            color: #e6b9ff;
        }

        .form-panel {
            background: #fff;
        }

        .brand-icon {
            width: 65px;
            height: 65px;
            background: linear-gradient(135deg, #7952dc, #bd79ec);
            color: white;
            border-radius: 20px;
            font-size: 25px;
            box-shadow: 0 8px 22px #875ce244;
        }

        .form-control {
            min-height: 52px;
            border-radius: 12px;
            border: 1px solid #e9e2f2;
            background: #faf8fd;
            font-size: 13px;
        }

        .form-control:focus {
            border-color: #956be0;
            box-shadow: 0 0 0 .2rem #956be022;
            background: white;
        }

        .input-group-text {
            background: #faf8fd;
            border-color: #e9e2f2;
            color: #977bbd;
            border-radius: 12px;
        }

        .input-group .form-control {
            border-left: 0;
        }

        .btn-purple {
            min-height: 53px;
            background: linear-gradient(100deg, #7952dc, #a177ed);
            color: white;
            border: none;
            border-radius: 12px;
            font-weight: 700;
            box-shadow: 0 8px 20px #7952dc33;
            transition: .3s;
        }

        .btn-purple:hover {
            color: white;
            transform: translateY(-3px);
            box-shadow: 0 12px 25px #7952dc55;
        }

        .link-purple {
            color: #8058d7;
            font-weight: 700;
            text-decoration: none;
        }

        .link-purple:hover {
            color: #5b32a7;
        }

        .feature-icon {
            width: 38px;
            height: 38px;
            background: #ffffff20;
            color: #f0d6ff;
            border-radius: 11px;
        }

        @media(max-width: 767px) {
            .visual-panel {
                min-height: auto;
            }

            .form-panel {
                padding: 35px 25px !important;
            }
        }
    </style>
</head>

<body class="d-flex align-items-center py-4">

    <!-- Sparkles -->
    <span class="sparkle s1">✦</span>
    <span class="sparkle s2">✧</span>
    <span class="sparkle s3">✦</span>
    <span class="sparkle s4">✧</span>

    <div class="container position-relative">

        <div class="main-card mx-auto row g-0">

            <!-- Left panel -->
            <div class="col-md-6 visual-panel p-4 p-lg-5 d-flex flex-column justify-content-between">

                <div class="fs-4 fw-bold">
                    <i class="fa-solid fa-magnifying-glass-location me-2"></i>
                    Campus<span class="text-info">Find.</span>
                </div>

                <div class="my-5">
                    <span class="badge rounded-pill border border-light px-3 py-2 mb-4">
                        ✨ YOUR CAMPUS COMMUNITY
                    </span>

                    <h1 class="visual-title">
                        Lost something?<br>
                        <span>Let's find it.</span>
                    </h1>

                    <p class="text-white-50 mt-4 lh-lg">
                        Report lost items, share found belongings
                        and help students reconnect with what matters.
                    </p>

                    <div class="mt-4 d-grid gap-3">
                        <div class="d-flex align-items-center gap-3">
                            <span class="feature-icon d-flex align-items-center justify-content-center">
                                <i class="fa-solid fa-bullhorn"></i>
                            </span>
                            <span class="small">Report lost and found belongings</span>
                        </div>

                        <div class="d-flex align-items-center gap-3">
                            <span class="feature-icon d-flex align-items-center justify-content-center">
                                <i class="fa-solid fa-magnifying-glass"></i>
                            </span>
                            <span class="small">Search items by category</span>
                        </div>

                        <div class="d-flex align-items-center gap-3">
                            <span class="feature-icon d-flex align-items-center justify-content-center">
                                <i class="fa-solid fa-heart"></i>
                            </span>
                            <span class="small">Help your campus community</span>
                        </div>
                    </div>
                </div>

                <small class="text-white-50">
                    © 2026 CampusFind | Bringing belongings back home.
                </small>

            </div>

            <!-- Right panel -->
            <div class="col-md-6 form-panel p-4 p-lg-5 d-flex flex-column justify-content-center">

                <div class="text-center mb-4">
                    <div class="brand-icon d-flex align-items-center justify-content-center mx-auto mb-3">
                        <i class="fa-solid fa-user-graduate"></i>
                    </div>

                    <h2 class="fw-bold">Welcome Back!</h2>
                    <p class="text-secondary small">
                        Login to continue to your CampusFind account.
                    </p>
                </div>

                <% if(request.getAttribute("error") != null) { %>
                    <div class="alert alert-danger small">
                        <i class="fa-solid fa-circle-exclamation me-2"></i>
                        <%= request.getAttribute("error") %>
                    </div>
                <% } %>

                <form action="${pageContext.request.contextPath}/login" method="post">

                    <label class="form-label small fw-semibold">Email Address</label>

                    <div class="input-group mb-4">
                        <span class="input-group-text">
                            <i class="fa-regular fa-envelope"></i>
                        </span>
                        <input type="email" name="email"
                               class="form-control"
                               placeholder="Enter your college email"
                               autocomplete="username" required>
                    </div>

                    <label class="form-label small fw-semibold">Password</label>

                    <div class="input-group mb-3">
                        <span class="input-group-text">
                            <i class="fa-solid fa-lock"></i>
                        </span>

                        <input type="password" name="password"
                               id="password"
                               class="form-control"
                               placeholder="Enter your password"
                               autocomplete="current-password" required>

                        <button type="button" class="input-group-text"
                                onclick="togglePassword()">
                            <i class="fa-regular fa-eye" id="eyeIcon"></i>
                        </button>
                    </div>

                    <div class="d-flex justify-content-between align-items-center mb-4 small">
                        <label class="text-secondary">
                            <input type="checkbox" name="rememberMe"
                                   class="form-check-input me-1">
                            Remember me
                        </label>

                        <a href="#" class="link-purple"
                           onclick="alert('Please contact your administrator for password assistance.'); return false;">
                            Forgot Password?
                        </a>
                    </div>

                    <button type="submit" class="btn btn-purple w-100">
                        Login to Account
                        <i class="fa-solid fa-arrow-right ms-2"></i>
                    </button>

                </form>

                <p class="text-center text-secondary small mt-4 mb-0">
                    Don't have an account?
                    <a href="${pageContext.request.contextPath}/register"
                       class="link-purple">Sign Up</a>
                </p>

                <div class="border-top mt-4 pt-3 text-center">
                    <a href="${pageContext.request.contextPath}/"
                       class="text-secondary text-decoration-none small">
                        <i class="fa-solid fa-house me-1"></i>
                        Back to Home
                    </a>
                </div>

            </div>
        </div>
    </div>

    <script>
        function togglePassword() {
            const password = document.getElementById("password");
            const icon = document.getElementById("eyeIcon");

            if (password.type === "password") {
                password.type = "text";
                icon.classList.replace("fa-eye", "fa-eye-slash");
            } else {
                password.type = "password";
                icon.classList.replace("fa-eye-slash", "fa-eye");
            }
        }
    </script>

</body>
</html>
