
<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Registration | CampusFind</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            min-height: 100vh;
            font-family: 'Poppins', sans-serif;
            background:
                radial-gradient(circle at 10% 15%, #e7d5ff 0, transparent 30%),
                radial-gradient(circle at 90% 85%, #d9c7ff 0, transparent 30%),
                linear-gradient(135deg, #f8f5ff, #eee8ff, #fdfaff);
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 35px 15px;
            overflow-x: hidden;
            position: relative;
        }

        .sparkle {
            position: fixed;
            color: #a78bfa;
            opacity: .45;
            font-size: 22px;
            animation: sparkle 3s infinite ease-in-out;
            pointer-events: none;
        }

        .sparkle.one { top: 12%; left: 10%; }
        .sparkle.two { top: 25%; right: 12%; animation-delay: 1s; }
        .sparkle.three { bottom: 15%; left: 15%; animation-delay: 1.5s; }
        .sparkle.four { bottom: 20%; right: 10%; animation-delay: .5s; }

        @keyframes sparkle {
            0%, 100% { transform: scale(.8) rotate(0deg); opacity: .3; }
            50% { transform: scale(1.3) rotate(25deg); opacity: .8; }
        }

        .registration-wrapper {
            width: 100%;
            max-width: 510px;
            position: relative;
            z-index: 2;
        }

        .brand {
            text-align: center;
            margin-bottom: 22px;
        }

        .brand-icon {
            width: 65px;
            height: 65px;
            border-radius: 20px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 27px;
            background: linear-gradient(135deg, #6d28d9, #a855f7);
            box-shadow: 0 10px 25px rgba(109, 40, 217, .25);
            margin-bottom: 12px;
        }

        .brand h2 {
            font-size: 29px;
            font-weight: 800;
            color: #35145f;
            margin-bottom: 5px;
        }

        .brand h2 span {
            color: #8b5cf6;
        }

        .brand p {
            color: #786b91;
            font-size: 13px;
            margin: 0;
        }

        .registration-card {
            background: rgba(255, 255, 255, .88);
            backdrop-filter: blur(16px);
            border: 1px solid rgba(255, 255, 255, .9);
            border-radius: 25px;
            padding: 35px;
            box-shadow: 0 18px 55px rgba(79, 45, 130, .13);
        }

        .form-heading {
            margin-bottom: 25px;
        }

        .form-heading h3 {
            color: #35145f;
            font-weight: 700;
            font-size: 22px;
            margin-bottom: 6px;
        }

        .form-heading p {
            color: #9386a8;
            font-size: 12px;
            margin: 0;
        }

        .form-label {
            color: #493365;
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 8px;
        }

        .input-group {
            margin-bottom: 19px;
        }

        .input-group-text {
            background: #f5f0ff;
            border: 1px solid #e6dcf7;
            border-right: none;
            color: #8b5cf6;
            border-radius: 11px 0 0 11px;
            padding: 12px 15px;
        }

        .form-control {
            border: 1px solid #e6dcf7;
            border-left: none;
            background: #fcfaff;
            border-radius: 0 11px 11px 0;
            padding: 12px;
            font-size: 13px;
            color: #392354;
        }

        .form-control:focus {
            background: white;
            border-color: #a78bfa;
            box-shadow: 0 0 0 3px rgba(139, 92, 246, .12);
        }

        .input-group:focus-within .input-group-text {
            border-color: #a78bfa;
        }

        .form-control::placeholder {
            color: #b4a8c5;
        }

        .password-note {
            font-size: 11px;
            color: #9586aa;
            margin-top: -12px;
            margin-bottom: 20px;
        }

        .register-btn {
            width: 100%;
            border: none;
            border-radius: 12px;
            padding: 13px;
            background: linear-gradient(135deg, #6d28d9, #9333ea);
            color: white;
            font-size: 14px;
            font-weight: 600;
            letter-spacing: .3px;
            box-shadow: 0 8px 20px rgba(109, 40, 217, .23);
            transition: .3s;
        }

        .register-btn:hover {
            transform: translateY(-3px);
            background: linear-gradient(135deg, #5b21b6, #7e22ce);
            box-shadow: 0 12px 25px rgba(109, 40, 217, .3);
            color: white;
        }

        .login-link {
            text-align: center;
            margin-top: 23px;
            font-size: 13px;
            color: #817391;
        }

        .login-link a {
            color: #7c3aed;
            font-weight: 700;
            text-decoration: none;
        }

        .login-link a:hover {
            color: #5b21b6;
            text-decoration: underline;
        }

        .footer-text {
            text-align: center;
            color: #a295b5;
            font-size: 11px;
            margin-top: 20px;
        }

        .alert {
            border-radius: 12px;
            font-size: 13px;
        }

        @media(max-width: 480px) {
            .registration-card {
                padding: 25px 20px;
            }

            .brand h2 {
                font-size: 25px;
            }
        }
    </style>
</head>

<body>

    <span class="sparkle one">✦</span>
    <span class="sparkle two">✧</span>
    <span class="sparkle three">✦</span>
    <span class="sparkle four">✧</span>

    <div class="registration-wrapper">

        <div class="brand">
            <div class="brand-icon">
                <i class="fa-solid fa-magnifying-glass-location"></i>
            </div>
            <h2>Campus<span>Find</span></h2>
            <p>Find what matters. Return what belongs.</p>
        </div>

        <div class="registration-card">

            <div class="form-heading">
                <h3><i class="fa-solid fa-user-plus me-2" style="color:#8b5cf6;"></i>Create Your Account</h3>
                <p>Join CampusFind to report and discover lost belongings.</p>
            </div>

            <% if(request.getAttribute("error") != null) { %>
                <div class="alert alert-danger">
                    <i class="fa-solid fa-circle-exclamation me-2"></i>
                    <%= request.getAttribute("error") %>
                </div>
            <% } %>

            <form action="${pageContext.request.contextPath}/register"
                  method="post" onsubmit="return validateForm()">

                <label class="form-label">Full Name</label>
                <div class="input-group">
                    <span class="input-group-text">
                        <i class="fa-solid fa-user"></i>
                    </span>
                    <input type="text" name="name"
                           class="form-control"
                           placeholder="Enter your full name" required>
                </div>

                <label class="form-label">Email Address</label>
                <div class="input-group">
                    <span class="input-group-text">
                        <i class="fa-solid fa-envelope"></i>
                    </span>
                    <input type="email" name="email"
                           class="form-control"
                           placeholder="Enter your email address" required>
                </div>

                <label class="form-label">Phone Number</label>
                <div class="input-group">
                    <span class="input-group-text">
                        <i class="fa-solid fa-phone"></i>
                    </span>
                    <input type="text" name="phone"
                           class="form-control"
                           placeholder="Enter your phone number" required>
                </div>

                <label class="form-label">Password</label>
                <div class="input-group">
                    <span class="input-group-text">
                        <i class="fa-solid fa-lock"></i>
                    </span>
                    <input type="password" name="password"
                           id="password"
                           class="form-control"
                           placeholder="Create a password"
                           minlength="6" required>
                </div>

                <p class="password-note">
                    <i class="fa-solid fa-circle-info me-1"></i>
                    Password must contain at least 6 characters.
                </p>

                <button type="submit" class="register-btn">
                    Create Account <i class="fa-solid fa-arrow-right ms-2"></i>
                </button>

            </form>

            <div class="login-link">
                Already registered?
                <a href="login.jsp">Login here</a>
            </div>

        </div>

        <div class="footer-text">
            © 2026 CampusFind · Campus Lost & Found Portal
        </div>

    </div>

    <script>
        function validateForm() {
            let password = document.getElementById("password").value;

            if(password.length < 6) {
                alert("Password must contain at least 6 characters");
                return false;
            }

            return true;
        }
    </script>

</body>
</html>
