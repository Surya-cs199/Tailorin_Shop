<%@page contentType="text/html" pageEncoding="UTF-8"%>

<nav class="navbar navbar-expand-lg fixed-top glass-nav">
    <div class="container">

        <!-- Logo -->
        <a class="navbar-brand brand-logo" href="index.jsp">
            <span class="logo-thread">Tailor</span>
            <span class="logo-craft">Craft</span>
            <i class="fas fa-cut logo-needle"></i>
        </a>

        <!-- Mobile Toggle -->
        <button class="navbar-toggler"
                type="button"
                data-bs-toggle="collapse"
                data-bs-target="#navbarMenu">
            <i class="fas fa-bars"></i>
        </button>

        <!-- Navbar Menu -->
        <div class="collapse navbar-collapse" id="navbarMenu">

            <!-- LEFT + CENTER MENU -->
            <ul class="navbar-nav me-auto align-items-center">

                <li class="nav-item">
                    <a class="nav-link active" href="index.jsp">Home</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="about-us.jsp">About Us</a>
                </li>

            </ul>

            <!-- RIGHT SIDE MENU -->
            <ul class="navbar-nav ms-auto align-items-center gap-2">

                <li class="nav-item">
                    <a class="nav-link" href="customer-login.jsp">
                        Customer Login
                    </a>
                </li>

                <li class="nav-item">
                    <a class="btn btn-agent ms-2" href="customer-register.jsp">
                        <i class="fas fa-user-plus me-1"></i>
                        Registration
                    </a>
                </li>

            </ul>

        </div>

    </div>
</nav>