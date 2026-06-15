<%-- 
    Document   : customer-login
    Created on : 07-Jun-2026, 12:28:21 pm
    Author     : ragul
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Customer Login | TailorCraft</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Font Awesome -->
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@600;700;800&display=swap"
          rel="stylesheet">

    <!-- Main CSS -->
    <link rel="stylesheet" href="css/style.css">

    <style>

        .login-section{
            min-height:100vh;
            display:flex;
            align-items:center;
            justify-content:center;
            padding:120px 0 60px;
            position:relative;
            overflow:hidden;
        }

        .login-card{
            background:rgba(255,255,255,0.05);
            border:1px solid rgba(255,255,255,0.10);
            backdrop-filter:blur(20px);
            border-radius:30px;
            padding:45px;
            box-shadow:0 25px 80px rgba(0,0,0,0.35);
        }

        .login-title{
            font-family:'Playfair Display', serif;
            font-size:2.8rem;
            font-weight:800;
            margin-bottom:10px;
        }

        .login-subtitle{
            color:rgba(255,255,255,0.6);
            margin-bottom:30px;
        }

        .input-group-custom{
            position:relative;
            margin-bottom:20px;
        }

        .input-group-custom i{
            position:absolute;
            left:18px;
            top:50%;
            transform:translateY(-50%);
            color:rgba(255,255,255,0.5);
            z-index:2;
        }

        .input-group-custom .form-control{
            padding-left:50px !important;
            height:55px;
        }

        .login-icon{
            width:90px;
            height:90px;
            border-radius:50%;
            margin:auto;
            margin-bottom:20px;
            background:linear-gradient(
                    135deg,
                    var(--pink),
                    var(--purple)
            );

            display:flex;
            align-items:center;
            justify-content:center;

            font-size:2rem;
            color:#fff;
        }

        .login-footer{
            color:rgba(255,255,255,0.6);
            text-align:center;
            margin-top:20px;
        }

        .login-footer a{
            color:var(--pink);
            text-decoration:none;
            font-weight:600;
        }

        .bg-circle{
            position:absolute;
            border-radius:50%;
            filter:blur(100px);
            z-index:-1;
        }

        .circle-1{
            width:350px;
            height:350px;
            background:rgba(168,85,247,0.15);
            top:-80px;
            left:-100px;
        }

        .circle-2{
            width:300px;
            height:300px;
            background:rgba(255,107,157,0.15);
            bottom:-80px;
            right:-100px;
        }

    </style>

</head>
<body>

<!-- Navbar -->
<%@include file="home-navbar.jsp" %>

<section class="login-section">

    <div class="bg-circle circle-1"></div>
    <div class="bg-circle circle-2"></div>

    <div class="container">

        <div class="row justify-content-center">

            <div class="col-lg-5 col-md-8">

                <div class="login-card animate-in">

                    <div class="text-center">

                        <div class="login-icon">
                            <i class="fas fa-user"></i>
                        </div>

                        <h1 class="login-title">
                            Welcome Back
                        </h1>

                        <p class="login-subtitle">
                            Login to access your tailoring dashboard
                        </p>

                    </div>

                    <form action="CustomerLoginServlet"
                          method="post"
                          autocomplete="off">

                        <div class="input-group-custom">

                            <i class="fas fa-envelope"></i>

                            <input type="email"
                                   name="email"
                                   class="form-control"
                                   placeholder="Enter Email Address"
                                   autocomplete="off"
                                   required>

                        </div>

                        <div class="input-group-custom">

                            <i class="fas fa-lock"></i>

                            <input type="password"
                                   name="password"
                                   class="form-control"
                                   placeholder="Enter Password"
                                   autocomplete="new-password"
                                   required>

                        </div>

                        <div class="d-grid mt-4">

                            <button type="submit"
                                    class="btn-primary-custom">

                                <center><i class="fas fa-sign-in-alt me-2"></i>
                                    Login</center>

                            </button>

                        </div>

                    </form>

                    <div class="login-footer">

                        Don't have an account?

                        <a href="customer-register.jsp">
                            Register Now
                        </a>

                    </div>

                </div>

            </div>

        </div>

    </div>

</section>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
