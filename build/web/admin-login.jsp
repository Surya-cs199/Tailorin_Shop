
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Login - ThreadCraft</title>

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.2/css/bootstrap.min.css"/>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet"/>
    <link rel="stylesheet" href="css/style.css"/>

    <style>

        body{
            background: #0f172a;
            min-height:100vh;
            display:flex;
            justify-content:center;
            align-items:center;
            font-family:'DM Sans',sans-serif;
        }

        .login-card{
            width:100%;
            max-width:450px;
            background:rgba(255,255,255,0.05);
            border:1px solid rgba(255,255,255,0.1);
            border-radius:25px;
            padding:40px;
            backdrop-filter:blur(15px);
            box-shadow:0 20px 50px rgba(0,0,0,0.4);
        }

        .brand{
            text-align:center;
            margin-bottom:25px;
        }

        .brand h2{
            color:white;
            font-family:'Playfair Display',serif;
            font-weight:700;
        }

        .brand span{
            color:#FF6B9D;
        }

        .login-icon{
            font-size:55px;
            color:#A855F7;
            margin-bottom:15px;
        }

        .form-label{
            color:white;
        }

        .form-control{
            background:rgba(255,255,255,0.08);
            border:1px solid rgba(255,255,255,0.15);
            color:white;
            height:50px;
        }

        .form-control:focus{
            background:rgba(255,255,255,0.1);
            color:white;
            border-color:#A855F7;
            box-shadow:none;
        }

        .login-btn{
            width:100%;
            border:none;
            padding:14px;
            border-radius:12px;
            font-weight:600;
            color:white;
            background:linear-gradient(135deg,#FF6B9D,#A855F7);
            transition:0.3s;
        }

        .login-btn:hover{
            transform:translateY(-2px);
        }

        .back-link{
            text-align:center;
            margin-top:20px;
        }

        .back-link a{
            color:#06B6D4;
            text-decoration:none;
        }

        .error-msg{
            background:#dc3545;
            color:white;
            padding:10px;
            border-radius:10px;
            margin-bottom:15px;
            text-align:center;
        }

    </style>
</head>
<body>

<div class="login-card">

    <div class="brand">
        <div class="login-icon">
           <i class="fas fa-user-cog"></i>
        </div>

        <h2>
            Thread<span>Craft</span>
        </h2>

        <p class="text-light">
            Admin Portal Login
        </p>
    </div>

    <%
        String error =
        request.getParameter("error");

        if(error != null){
    %>

    <div class="error-msg">
        Invalid Username or Password
    </div>

    <%
        }
    %>

  <form action="AdminLoginServlet" method="post">

        <div class="mb-3">
            <label class="form-label">
                Username
            </label>

            <input
                type="text"
                name="username"
                class="form-control"
                required>
        </div>

        <div class="mb-4">
            <label class="form-label">
                Password
            </label>

            <input
                type="password"
                name="password"
                class="form-control"
                required>
        </div>

        <button type="submit" class="login-btn">
            <i class="fas fa-sign-in-alt me-2"></i>
            Login
        </button>

    </form>

    <div class="back-link">
        <a href="index.jsp">
            ← Back to Home
        </a>
    </div>

</div>

</body>
</html>