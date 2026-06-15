<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Customer Registration | TailorCraft</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600&family=Playfair+Display:wght@600;700&display=swap" rel="stylesheet">

    <!-- Your CSS -->
    <link rel="stylesheet" href="css/style.css">

    <style>

        body{
            background:#0f0c29;
            color:#fff;
        }

        .register-section{
            min-height:100vh;
            display:flex;
            align-items:center;
            justify-content:center;
            padding:120px 0 60px;
        }

        .register-card{
            background:rgba(255,255,255,0.05);
            border:1px solid rgba(255,255,255,0.1);
            backdrop-filter:blur(20px);
            border-radius:30px;
            padding:40px;
            box-shadow:0 25px 80px rgba(0,0,0,0.35);
            width:100%;
        }

        .register-icon{
            width:90px;
            height:90px;
            border-radius:50%;
            margin:auto;
            margin-bottom:20px;
            background:linear-gradient(135deg,#FF6B9D,#A855F7);
            display:flex;
            align-items:center;
            justify-content:center;
            font-size:2rem;
            color:#fff;
        }

        .title{
            font-family:'Playfair Display', serif;
            font-size:2.5rem;
            font-weight:700;
            text-align:center;
        }

        .subtitle{
            text-align:center;
            color:rgba(255,255,255,0.6);
            margin-bottom:25px;
        }

        .form-control{
            height:52px;
            border-radius:12px;
            background:rgba(255,255,255,0.08);
            border:1px solid rgba(255,255,255,0.15);
            color:#fff;
        }

        .form-control:focus{
            box-shadow:none;
            border-color:#FF6B9D;
        }

        .btn-register{
            background:linear-gradient(135deg,#FF6B9D,#A855F7);
            border:none;
            color:#fff;
            padding:12px;
            border-radius:12px;
            font-weight:600;
            transition:0.3s;
        }

        .btn-register:hover{
            transform:scale(1.03);
        }

        .login-link{
            text-align:center;
            margin-top:15px;
            color:rgba(255,255,255,0.7);
        }

        .login-link a{
            color:#FF6B9D;
            text-decoration:none;
            font-weight:600;
        }

    </style>

</head>

<body>

<!-- NAVBAR -->
<jsp:include page="home-navbar.jsp" />

<!-- REGISTER SECTION -->
<section class="register-section">

    <div class="container">

        <div class="row justify-content-center">

            <div class="col-lg-6 col-md-8">

                <div class="register-card">

                    <div class="register-icon">
                        <i class="fas fa-user-plus"></i>
                    </div>

                   <h1 class="title">Create Account</h1>

<p class="subtitle">
    Join TailorCraft to start your custom tailoring journey
</p>

<%
String error = request.getParameter("error");

if("failed".equals(error)){
%>

<div class="alert alert-danger text-center">
    <i class="fas fa-times-circle me-2"></i>
    Registration Failed. Please Try Again.
</div>

<%
}

if("server".equals(error)){
%>

<div class="alert alert-warning text-center">
    <i class="fas fa-exclamation-triangle me-2"></i>
    Server Error. Please Try Again Later.
</div>

<%
}
%>

<form action="CustomerRegisterServlet" method="post">

    <div class="mb-3">
        <label class="form-label">Full Name</label>
        <input type="text"
               name="name"
               class="form-control"
               placeholder="Enter your name"
               required>
    </div>

    <div class="mb-3">
        <label class="form-label">Email</label>
        <input type="email"
               name="email"
               class="form-control"
               placeholder="Enter email"
               required>
    </div>

    <div class="mb-3">
        <label class="form-label">Phone Number</label>
        <input type="text"
               name="phone"
               class="form-control"
               placeholder="Enter phone number"
               required>
    </div>

    <div class="mb-3">
        <label class="form-label">Password</label>
        <input type="password"
               name="password"
               class="form-control"
               placeholder="Enter password"
               required>
    </div>

    <div class="d-grid">
        <button type="submit" class="btn-register">
            <i class="fas fa-user-plus me-2"></i>
            Register
        </button>
    </div>

</form>

     

                    <div class="login-link">
                        Already have an account?
                        <a href="customer-login.jsp">Login</a>
                    </div>

                </div>

            </div>

        </div>

    </div>

</section>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>