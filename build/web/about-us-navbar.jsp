<%@page contentType="text/html" pageEncoding="UTF-8"%>

<nav class="navbar navbar-expand-lg fixed-top glass-nav">

    <div class="container">

        <!-- Logo -->

        <a class="navbar-brand brand-logo"
           href="index.jsp">

            <span class="logo-thread">Tailor</span>
            <span class="logo-craft">Craft</span>
            <span class="logo-needle">✂</span>

        </a>

        <!-- Mobile Toggle -->

        <button class="navbar-toggler"
                type="button"
                data-bs-toggle="collapse"
                data-bs-target="#aboutNavbar">

            <span class="navbar-toggler-icon"></span>

        </button>

        <!-- Menu -->

        <div class="collapse navbar-collapse"
             id="aboutNavbar">

            <ul class="navbar-nav ms-auto align-items-center">

                <li class="nav-item">

                    <a class="nav-link active"
                       href="index.jsp">

                        <i class="fas fa-house me-2"></i>
                        Home

                    </a>

                </li>

            </ul>

        </div>

    </div>

</nav>

<style>

.glass-nav{
    background:rgba(11,6,32,0.85);
    backdrop-filter:blur(15px);
    border-bottom:1px solid rgba(255,255,255,0.08);
    padding:15px 0;
}

.brand-logo{
    font-size:1.7rem;
    font-weight:700;
    text-decoration:none;
}

.logo-thread{
    color:#ffffff;
}

.logo-craft{
    color:#FF6B9D;
}

.logo-needle{
    color:#FF6B9D;
    margin-left:5px;
}

.nav-link{
    color:white !important;
    font-weight:500;
    transition:0.3s;
}

.nav-link:hover{
    color:#FF6B9D !important;
}

.navbar-toggler{
    border:none;
    box-shadow:none !important;
}

</style>