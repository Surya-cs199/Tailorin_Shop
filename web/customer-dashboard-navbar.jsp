<%@page contentType="text/html" pageEncoding="UTF-8"%>

<nav class="navbar navbar-expand-lg fixed-top glass-nav">

    <div class="container">

        <a class="navbar-brand brand-logo"
           href="customer-dashboard.jsp">

            <span class="logo-thread">Tailor</span>
            <span class="logo-craft">Craft</span>
            <span class="logo-needle">✂</span>

        </a>

        <button class="navbar-toggler"
                type="button"
                data-bs-toggle="collapse"
                data-bs-target="#dashboardNavbar">

            <span class="navbar-toggler-icon"></span>

        </button>

        <div class="collapse navbar-collapse"
             id="dashboardNavbar">

            <ul class="navbar-nav ms-auto align-items-center">

                <li class="nav-item">
                    <a class="nav-link active"
                       href="customer-dashboard.jsp">
                        <i class="fas fa-house me-1"></i>
                        Dashboard
                    </a>
                </li>

                <li class="nav-item">
                    <a class="nav-link"
                       href="designer-blouse.jsp">
                        <i class="fas fa-shirt me-1"></i>
                        Designs
                    </a>
                </li>

                <li class="nav-item">
                    <a class="nav-link"
                       href="customer-orders.jsp">
                        <i class="fas fa-box-open me-1"></i>
                        My Orders
                    </a>
                </li>

                <li class="nav-item">
                    <a class="nav-link"
                       href="customer-profile.jsp">
                        <i class="fas fa-user me-1"></i>
                        Profile
                    </a>
                </li>

                <li class="nav-item">
                    <a class="nav-link"
                       href="payment.jsp">
                        <i class="fas fa-credit-card me-1"></i>
                        Payments
                    </a>
                </li>

                <li class="nav-item ms-3">

                    <a href="LogoutServlet"
                       class="btn btn-primary-custom">

                        <i class="fas fa-right-from-bracket me-2"></i>
                        Logout

                    </a>

                </li>

            </ul>

        </div>

    </div>

</nav>