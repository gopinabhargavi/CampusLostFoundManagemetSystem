
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Edit Student | CampusFind</title>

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
        }

        .sparkle.one {
            top: 18%;
            left: 7%;
            font-size: 22px;
        }

        .sparkle.two {
            top: 72%;
            right: 7%;
            font-size: 25px;
            animation-delay: 1s;
        }

        .sparkle.three {
            bottom: 10%;
            left: 20%;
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
        }

        .brand i {
            color: #e5c5ff;
            margin-right: 9px;
        }

        .nav-btn {
            color: white;
            border: 1px solid rgba(255,255,255,.55);
            border-radius: 30px;
            padding: 9px 20px;
            font-size: 12px;
            text-decoration: none;
            transition: .3s;
        }

        .nav-btn:hover {
            background: white;
            color: #522b82;
        }

        /* Main container */

        .main-container {
            padding-top: 45px;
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
            font-size: 30px;
            font-weight: 800;
            margin-top: 9px;
        }

        .page-description {
            color: #897d96;
            font-size: 13px;
            margin-top: 9px;
        }

        /* Edit card */

        .edit-box {
            background: rgba(255,255,255,.88);
            border: 1px solid rgba(255,255,255,.95);
            padding: 35px;
            border-radius: 24px;
            max-width: 650px;
            margin: 30px auto 0;
            box-shadow: 0 15px 40px rgba(90,57,130,.12);
            backdrop-filter: blur(12px);
        }

        .form-icon {
            width: 65px;
            height: 65px;
            border-radius: 19px;
            display: flex;
            align-items: center;
            justify-content: center;
            background: #f0e5ff;
            color: #8756b8;
            font-size: 26px;
            margin-bottom: 20px;
        }

        .form-heading {
            color: #352052;
            font-size: 21px;
            font-weight: 700;
        }

        .form-subheading {
            color: #9a8ca7;
            font-size: 12px;
            margin-top: 7px;
            margin-bottom: 28px;
        }

        /* Form fields */

        .form-label {
            color: #57436e;
            font-size: 12px;
            font-weight: 600;
            margin-bottom: 9px;
        }

        .form-control {
            background: #fcfaff;
            border: 1px solid #e9dff4;
            border-radius: 11px;
            padding: 12px 15px;
            color: #443052;
            font-size: 13px;
            transition: .3s;
        }

        .form-control:focus {
            background: white;
            border-color: #a77bd0;
            box-shadow: 0 0 0 4px rgba(167,123,208,.13);
        }

        .form-control::placeholder {
            color: #b5a9c1;
        }

        /* Buttons */

        .update-btn {
            background: linear-gradient(135deg, #9161c5, #68409e);
            color: white;
            border: none;
            border-radius: 11px;
            padding: 12px 22px;
            font-size: 12px;
            font-weight: 600;
            transition: .3s;
            box-shadow: 0 7px 18px rgba(120,76,170,.2);
        }

        .update-btn:hover {
            background: linear-gradient(135deg, #8050b5, #583285);
            color: white;
            transform: translateY(-2px);
        }

        .cancel-btn {
            background: #f0eaf6;
            color: #70558b;
            border: none;
            border-radius: 11px;
            padding: 12px 22px;
            font-size: 12px;
            font-weight: 600;
            text-decoration: none;
            transition: .3s;
        }

        .cancel-btn:hover {
            background: #e2d5ef;
            color: #523276;
            transform: translateY(-2px);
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

        @media(max-width: 576px) {

            .edit-box {
                padding: 23px;
                margin-top: 22px;
            }

            .page-title {
                font-size: 25px;
            }

            .main-container {
                padding-top: 30px;
            }

            .form-actions {
                display: flex;
                flex-direction: column;
            }

            .form-actions .btn,
            .form-actions a {
                width: 100%;
                text-align: center;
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

            <a href="${pageContext.request.contextPath}/manageStudent"
               class="nav-btn">
                <i class="fa-solid fa-arrow-left me-2"></i>
                Back to Students
            </a>

        </div>
    </nav>

    <!-- Main section -->
    <div class="container main-container">

        <div class="text-center">

            <div class="page-label">
                Admin Control Center
            </div>

            <h1 class="page-title">
                Edit Student Details
            </h1>

            <p class="page-description">
                Update the registered student's information below.
            </p>

        </div>

        <!-- Edit form card -->
        <div class="edit-box">

            <div class="form-icon">
                <i class="fa-solid fa-user-pen"></i>
            </div>

            <h4 class="form-heading">
                Student Information
            </h4>

            <p class="form-subheading">
                Make the required changes and save the updated details.
            </p>

            <!-- ORIGINAL FORM ENDPOINT -->
            <form action="${pageContext.request.contextPath}/manageStudent"
                  method="post">

                <input type="hidden"
                       name="action"
                       value="edit">

                <input type="hidden"
                       name="userId"
                       value="${student.userId}">

                <!-- Student Name -->
                <div class="mb-4">

                    <label class="form-label">
                        <i class="fa-solid fa-user me-2"></i>
                        Student Name
                    </label>

                    <input type="text"
                           name="name"
                           class="form-control"
                           value="<c:out value='${student.name}'/>"
                           placeholder="Enter student name"
                           required>

                </div>

                <!-- Email -->
                <div class="mb-4">

                    <label class="form-label">
                        <i class="fa-solid fa-envelope me-2"></i>
                        Email Address
                    </label>

                    <input type="email"
                           name="email"
                           class="form-control"
                           value="<c:out value='${student.email}'/>"
                           placeholder="Enter email address"
                           required>

                </div>

                <!-- Phone -->
                <div class="mb-4">

                    <label class="form-label">
                        <i class="fa-solid fa-phone me-2"></i>
                        Phone Number
                    </label>

                    <input type="text"
                           name="phone"
                           class="form-control"
                           value="<c:out value='${student.phone}'/>"
                           placeholder="Enter phone number">

                </div>

                <!-- Buttons -->
                <div class="d-flex flex-wrap gap-3 form-actions mt-4">

                    <button type="submit" class="btn update-btn">
                        <i class="fa-solid fa-floppy-disk me-2"></i>
                        Update Student
                    </button>

                    <!-- ORIGINAL CANCEL ENDPOINT -->
                    <a href="${pageContext.request.contextPath}/manageStudent"
                       class="btn cancel-btn">
                        <i class="fa-solid fa-xmark me-2"></i>
                        Cancel
                    </a>

                </div>

            </form>

        </div>

    </div>

    <!-- Footer -->
    <footer>
        © 2026 CampusFind · Campus Lost & Found Portal
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
