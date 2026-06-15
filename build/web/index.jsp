<%-- 
    Document   : index.html
    Created on : 06-Jun-2026, 12:02:35 pm
    Author     : ragul
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>ThreadCraft – Premium Tailor Shop</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.2/css/bootstrap.min.css"/>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,400;0,700;0,900;1,400&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet"/>
  <link rel="stylesheet" href="css/style.css"/>
</head>
<body>
    <%@include file="home-navbar.jsp" %>

<!-- ========== HERO SECTION ========== -->
<section class="hero-section" id="hero">
  <div class="hero-bg-shapes">
    <div class="shape shape-1"></div>
    <div class="shape shape-2"></div>
    <div class="shape shape-3"></div>
    <div class="shape shape-4"></div>
  </div>
  <div class="container h-100">
    <div class="row h-100 align-items-center">
      <div class="col-lg-6 hero-text-col">
        <div class="hero-badge animate-in delay-1">✨ Premium Tailoring Since 1995</div>
        <h1 class="hero-title animate-in delay-2">
          Where Fabric <br/><em>Becomes</em><br/>
          <span class="highlight-text">Art</span>
        </h1>
        <p class="hero-subtitle animate-in delay-3">
          Bespoke blouses, sarees & suits crafted to your exact measurements.
          Order online, track in real-time via WhatsApp.
        </p>
        <div class="hero-cta animate-in delay-4">
          <a href="designer-blouse.jsp" class="btn btn-primary-custom me-3">
            <i class="fas fa-tshirt me-2"></i>Explore Designs
          </a>
          <a href="customer.jsp" class="btn btn-outline-custom">
            <i class="fas fa-search me-2"></i>Track Order
          </a>
        </div>
        <div class="hero-stats animate-in delay-5">
          <div class="stat-item">
            <span class="stat-number" data-target="2400">0</span>+
            <span class="stat-label">Happy Customers</span>
          </div>
          <div class="stat-divider"></div>
          <div class="stat-item">
            <span class="stat-number" data-target="150">0</span>+
            <span class="stat-label">Designs</span>
          </div>
          <div class="stat-divider"></div>
          <div class="stat-item">
            <span class="stat-number" data-target="29">0</span>
            <span class="stat-label">Years Exp.</span>
          </div>
        </div>
      </div>
      <div class="col-lg-6 hero-visual animate-in delay-3">
        <div class="hero-card-stack">
          <div class="hero-card card-back"></div>
          <div class="hero-card card-mid"></div>
          <div class="hero-card card-front">
            <div class="fabric-swatch swatch-1"></div>
            <div class="fabric-swatch swatch-2"></div>
            <div class="fabric-swatch swatch-3"></div>
            <div class="card-label">
              <span>New Collection 2025</span>
              <span class="card-tag">Designer Blouses</span>
            </div>
            <div class="floating-badge badge-pink">Silk</div>
            <div class="floating-badge badge-gold">Cotton</div>
            <div class="floating-badge badge-teal">Georgette</div>
          </div>
        </div>
      </div>
    </div>
  </div>
  <div class="scroll-indicator">
    <div class="scroll-dot"></div>
    <span>Scroll to explore</span>
  </div>
</section>

<!-- ========== SERVICES SECTION ========== -->
<section class="services-section py-5" id="services">
  <div class="container">
    <div class="section-header text-center mb-5">
      <span class="section-tag">What We Offer</span>
      <h2 class="section-title">Our Services</h2>
    </div>
    <div class="row g-4">
      <div class="col-md-3 col-sm-6">
        <div class="service-card" data-color="#FF6B9D">
          <div class="service-icon">👗</div>
          <h4>Designer Blouses</h4>
          <p>Choose from 150+ exclusive patterns, silk embroidery, zari work & more.</p>
          <a href="designer-blouse.jsp" class="service-link">Explore →</a>
        </div>
      </div>
      <div class="col-md-3 col-sm-6">
        <div class="service-card" data-color="#A855F7">
          <div class="service-icon">📏</div>
          <h4>Custom Stitching</h4>
          <p>Share your measurements in inches. We stitch to perfection, every time.</p>
          <a href="customer.jsp" class="service-link">Order Now →</a>
        </div>
      </div>
      <div class="col-md-3 col-sm-6">
        <div class="service-card" data-color="#06B6D4">
          <div class="service-icon">📲</div>
          <h4>WhatsApp Updates</h4>
          <p>Get real-time order status updates directly on your WhatsApp.</p>
          <a href="customer.jsp" class="service-link">Track →</a>
        </div>
      </div>
      <div class="col-md-3 col-sm-6">
        <div class="service-card" data-color="#F59E0B">
          <div class="service-icon">💳</div>
          <h4>Easy GPay Payment</h4>
          <p>Scan QR code & pay instantly. Fast, secure, hassle-free checkout.</p>
          <a href="payment.jsp" class="service-link">Pay Now →</a>
        </div>
      </div>
    </div>
  </div>
</section>

<!-- ========== HOW IT WORKS ========== -->
<section class="how-section py-5">
  <div class="container">
    <div class="section-header text-center mb-5">
      <span class="section-tag">Simple Process</span>
      <h2 class="section-title">How It Works</h2>
    </div>
    <div class="steps-timeline">
      <div class="step-item">
        <div class="step-circle" style="background: linear-gradient(135deg,#FF6B9D,#FF8E53)">1</div>
        <div class="step-connector"></div>
        <div class="step-content">
          <h5>Choose Design</h5>
          <p>Browse our collection & pick your favourite blouse pattern</p>
        </div>
      </div>
      <div class="step-item">
        <div class="step-circle" style="background: linear-gradient(135deg,#A855F7,#6366F1)">2</div>
        <div class="step-connector"></div>
        <div class="step-content">
          <h5>Share Measurements</h5>
          <p>Enter sizes in inches — bust, waist, shoulder, sleeve length</p>
        </div>
      </div>
      <div class="step-item">
        <div class="step-circle" style="background: linear-gradient(135deg,#06B6D4,#0EA5E9)">3</div>
        <div class="step-connector"></div>
        <div class="step-content">
          <h5>Pay via GPay</h5>
          <p>Scan our QR code and complete payment securely</p>
        </div>
      </div>
      <div class="step-item">
        <div class="step-circle" style="background: linear-gradient(135deg,#10B981,#059669)">4</div>
        <div class="step-connector last"></div>
        <div class="step-content">
          <h5>Track on WhatsApp</h5>
          <p>Get live updates — cutting, stitching, ready, dispatched!</p>
        </div>
      </div>
    </div>
  </div>
</section>

<!-- ========== TESTIMONIALS ========== -->
<section class="testimonials-section py-5">
  <div class="container">
    <div class="section-header text-center mb-5">
      <span class="section-tag">Customer Love</span>
      <h2 class="section-title">What They Say</h2>
    </div>
    <div class="row g-4">
      <div class="col-md-4">
        <div class="testimonial-card" style="--accent:#FF6B9D">
          <div class="stars">⭐⭐⭐⭐⭐</div>
          <p>"The blouse stitching was absolutely perfect! Got WhatsApp updates every step of the way. Loved the GPay option too!"</p>
          <div class="testi-author">
            <div class="testi-avatar" style="background:#FF6B9D">P</div>
            <div>
              <strong>Priya Sharma</strong><br/>
              <small>Chennai</small>
            </div>
          </div>
        </div>
      </div>
      <div class="col-md-4">
        <div class="testimonial-card" style="--accent:#A855F7">
          <div class="stars">⭐⭐⭐⭐⭐</div>
          <p>"Ordered 3 designer blouses — all delivered on time. The WhatsApp notification system is a game changer!"</p>
          <div class="testi-author">
            <div class="testi-avatar" style="background:#A855F7">L</div>
            <div>
              <strong>Lakshmi R</strong><br/>
              <small>Coimbatore</small>
            </div>
          </div>
        </div>
      </div>
      <div class="col-md-4">
        <div class="testimonial-card" style="--accent:#F59E0B">
          <div class="stars">⭐⭐⭐⭐⭐</div>
          <p>"Best tailor shop online! The measurements guide in inches made it so easy. Will order again!"</p>
          <div class="testi-author">
            <div class="testi-avatar" style="background:#F59E0B">M</div>
            <div>
              <strong>Meena K</strong><br/>
              <small>Madurai</small>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</section>


<!-- ========== FOOTER ========== -->
<footer class="site-footer py-5">
  <div class="container">
    <div class="row g-4">
      <div class="col-lg-4">
        <div class="brand-logo mb-3 fs-4">
          <span class="logo-thread">Thread</span><span class="logo-craft">Craft</span> ✂️
        </div>
        <p class="footer-desc">Premium tailor shop with 29 years of excellence. Crafting dreams, one stitch at a time.</p>
        <div class="social-links mt-3">
          <a href="#" class="social-btn" style="background:#25D366"><i class="fab fa-whatsapp"></i></a>
          <a href="#" class="social-btn" style="background:#E1306C"><i class="fab fa-instagram"></i></a>
          <a href="#" class="social-btn" style="background:#1877F2"><i class="fab fa-facebook"></i></a>
        </div>
      </div>
      <div class="col-lg-2">
        <h6 class="footer-heading">Pages</h6>
        <ul class="footer-links">
          <li><a href="index.jsp">Home</a></li>
          <li><a href="designer-blouse.jsp">Designs</a></li>
          <li><a href="customer.jsp">My Orders</a></li>
          <li><a href="payment.jsp">Payment</a></li>
        </ul>
      </div>
      <div class="col-lg-3">
        <h6 class="footer-heading">Contact</h6>
        <ul class="footer-links">
          <li><i class="fas fa-phone me-2" style="color:#FF6B9D"></i>+91 98765 43210</li>
          <li><i class="fas fa-envelope me-2" style="color:#A855F7"></i>hello@threadcraft.in</li>
          <li><i class="fas fa-map-marker-alt me-2" style="color:#06B6D4"></i>Anna Nagar, Chennai - 600040</li>
        </ul>
      </div>
      <div class="col-lg-3">
        <h6 class="footer-heading">Agent Access</h6>
        <p class="text-muted small">Are you a ThreadCraft staff member?</p>
        <a href="agent.jsp" class="btn btn-primary-custom btn-sm">
    <i class="fas fa-lock me-2"></i>Agent Portal
</a>
      </div>
    </div>
    <hr class="footer-divider mt-4"/>
    <p class="text-center footer-copy">© 2025 ThreadCraft. All rights reserved. Crafted with ❤️ in Chennai.</p>
  </div>
</footer>

<script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.2/js/bootstrap.bundle.min.js"></script>
<script src="js/main.js"></script>
</body>
</html>