<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">
<title>About Us | TailorCraft</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

<link rel="stylesheet"
      href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

<link rel="stylesheet" href="css/style.css">

<style>

body{
    background:#0b0620;
    color:white;
}

.about-section{
    padding-top:120px;
    padding-bottom:60px;
}

.glass-card{
    background:rgba(255,255,255,0.05);
    border:1px solid rgba(255,255,255,0.08);
    backdrop-filter:blur(15px);
    border-radius:25px;
    padding:35px;
    margin-bottom:30px;
}

.hero-title{
    font-size:3rem;
    font-weight:700;
}

.hero-highlight{
    color:#FF6B9D;
}

.hero-text{
    color:rgba(255,255,255,0.75);
    font-size:1.1rem;
}

.feature-card{
    background:rgba(255,255,255,0.05);
    border-radius:20px;
    padding:30px;
    text-align:center;
    height:100%;
    transition:.3s;
}

.feature-card:hover{
    transform:translateY(-8px);
}

.feature-icon{
    font-size:2.5rem;
    color:#FF6B9D;
    margin-bottom:15px;
}

.stat-card{
    background:rgba(255,255,255,0.05);
    border-radius:20px;
    padding:25px;
    text-align:center;
}

.stat-number{
    font-size:2.5rem;
    font-weight:bold;
    color:#FF6B9D;
}

.team-card{
    background:rgba(255,255,255,0.05);
    border-radius:20px;
    padding:25px;
    text-align:center;
}

.team-avatar{
    width:90px;
    height:90px;
    border-radius:50%;
    background:#FF6B9D;
    display:flex;
    align-items:center;
    justify-content:center;
    font-size:2rem;
    margin:auto;
    margin-bottom:15px;
}

.section-title{
    font-size:2rem;
    font-weight:700;
    margin-bottom:25px;
}

</style>

</head>

<body>

<%@include file="about-us-navbar.jsp" %>

<section class="about-section">

<div class="container">

    <!-- Hero -->

    <div class="glass-card text-center">

        <h1 class="hero-title">
            About <span class="hero-highlight">TailorCraft</span>
        </h1>

        <p class="hero-text mt-3">

            TailorCraft is a modern tailoring platform that connects
            customers with professional tailoring services. We combine
            traditional craftsmanship with digital convenience to
            provide premium custom stitching experiences.

        </p>

    </div>

    <!-- Why Choose Us -->

    <h2 class="section-title text-center">
        Why Choose Us
    </h2>

    <div class="row g-4">

        <div class="col-md-4">

            <div class="feature-card">

                <div class="feature-icon">
                    <i class="fas fa-scissors"></i>
                </div>

                <h4>Expert Tailoring</h4>

                <p>
                    Experienced tailors delivering precision stitching
                    and premium quality craftsmanship.
                </p>

            </div>

        </div>

        <div class="col-md-4">

            <div class="feature-card">

                <div class="feature-icon">
                    <i class="fas fa-shirt"></i>
                </div>

                <h4>Designer Collections</h4>

                <p>
                    Browse hundreds of modern and traditional blouse
                    designs curated for every occasion.
                </p>

            </div>

        </div>

        <div class="col-md-4">

            <div class="feature-card">

                <div class="feature-icon">
                    <i class="fas fa-truck-fast"></i>
                </div>

                <h4>Fast Delivery</h4>

                <p>
                    Timely order completion and reliable delivery
                    services with order tracking.
                </p>

            </div>

        </div>

    </div>

    <!-- Statistics -->

    <div class="row mt-5 g-4">

        <div class="col-md-3">

            <div class="stat-card">

                <div class="stat-number">500+</div>
                <p>Happy Customers</p>

            </div>

        </div>

        <div class="col-md-3">

            <div class="stat-card">

                <div class="stat-number">1000+</div>
                <p>Orders Completed</p>

            </div>

        </div>

        <div class="col-md-3">

            <div class="stat-card">

                <div class="stat-number">150+</div>
                <p>Design Collections</p>

            </div>

        </div>

        <div class="col-md-3">

            <div class="stat-card">

                <div class="stat-number">98%</div>
                <p>Customer Satisfaction</p>

            </div>

        </div>

    </div>

    <!-- Mission & Vision -->

    <div class="row mt-5">

        <div class="col-md-6">

            <div class="glass-card">

                <h3>
                    <i class="fas fa-bullseye text-danger"></i>
                    Our Mission
                </h3>

                <p class="mt-3">

                    To simplify tailoring services through technology
                    while preserving the artistry of custom stitching.

                </p>

            </div>

        </div>

        <div class="col-md-6">

            <div class="glass-card">

                <h3>
                    <i class="fas fa-eye text-info"></i>
                    Our Vision
                </h3>

                <p class="mt-3">

                    To become the most trusted digital tailoring
                    platform offering premium customization and
                    customer satisfaction.

                </p>

            </div>

        </div>

    </div>

    <!-- Team -->

    <h2 class="section-title text-center mt-5">
        Our Team
    </h2>

    <div class="row g-4">

        <div class="col-md-4">

            <div class="team-card">

                <div class="team-avatar">
                    <i class="fas fa-user"></i>
                </div>

                <h5>Master Tailor</h5>
                <p>15+ Years Experience</p>

            </div>

        </div>

        <div class="col-md-4">

            <div class="team-card">

                <div class="team-avatar">
                    <i class="fas fa-user-tie"></i>
                </div>

                <h5>Design Specialist</h5>
                <p>Fashion & Pattern Expert</p>

            </div>

        </div>

        <div class="col-md-4">

            <div class="team-card">

                <div class="team-avatar">
                    <i class="fas fa-headset"></i>
                </div>

                <h5>Customer Support</h5>
                <p>24/7 Assistance Team</p>

            </div>

        </div>

    </div>

    <!-- Contact -->

    <div class="glass-card mt-5 text-center">

        <h2>Contact Us</h2>

        <p class="mt-3">
            <i class="fas fa-envelope"></i>
            support@tailorcraft.com
        </p>

        <p>
            <i class="fas fa-phone"></i>
            +91 98765 43210
        </p>

        <p>
            <i class="fas fa-location-dot"></i>
            Madurai, Tamil Nadu, India
        </p>

    </div>

</div>

</section>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>