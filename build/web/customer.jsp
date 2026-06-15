<%-- 
    Document   : customer
    Created on : 06-Jun-2026, 12:53:53 pm
    Author     : ragul
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Track Order – ThreadCraft</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.2/css/bootstrap.min.css"/>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,400;0,700;0,900;1,400&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet"/>
  <link rel="stylesheet" href="css/style.css"/>
  <style>
    .track-search-card {
      background: rgba(255,255,255,0.04);
      border: 1px solid rgba(255,255,255,0.1);
      border-radius: 24px;
      padding: 36px;
      max-width: 550px;
      margin: 0 auto 40px;
      text-align: center;
    }
    .track-search-card h3 {
      font-family: 'Playfair Display', serif;
      font-weight: 700;
      margin-bottom: 8px;
    }
    .track-search-card p { color: rgba(255,255,255,0.55); margin-bottom: 24px; }
    .search-row { display: flex; gap: 10px; }

    .order-card {
      background: rgba(255,255,255,0.04);
      border: 1px solid rgba(255,255,255,0.1);
      border-radius: 20px;
      padding: 28px;
      margin-bottom: 24px;
      transition: all 0.3s ease;
      animation: fadeUp 0.5s ease forwards;
    }
    .order-card:hover {
      border-color: rgba(255,107,157,0.3);
      box-shadow: 0 10px 40px rgba(0,0,0,0.3);
    }
    .order-header {
      display: flex;
      justify-content: space-between;
      align-items: flex-start;
      margin-bottom: 20px;
      flex-wrap: wrap;
      gap: 10px;
    }
    .order-id {
      font-family: 'Playfair Display', serif;
      font-size: 1.2rem;
      font-weight: 700;
    }
    .order-meta { color: rgba(255,255,255,0.5); font-size: 0.85rem; margin-top: 4px; }
    .order-design-chip {
      display: flex;
      align-items: center;
      gap: 10px;
      background: rgba(255,255,255,0.05);
      border-radius: 12px;
      padding: 10px 16px;
      margin-bottom: 20px;
    }
    .design-chip-icon { font-size: 2rem; }
    .design-chip-info strong { display: block; }
    .design-chip-info small { color: rgba(255,255,255,0.5); }

    .progress-bar-wrap {
      background: rgba(255,255,255,0.06);
      border-radius: 10px;
      height: 8px;
      overflow: hidden;
      margin-bottom: 6px;
    }
    .progress-bar-fill {
      height: 100%;
      border-radius: 10px;
      background: linear-gradient(90deg, var(--pink), var(--purple), var(--cyan));
      transition: width 1s ease;
    }
    .progress-steps {
      display: flex;
      justify-content: space-between;
      margin-top: 16px;
      flex-wrap: wrap;
      gap: 8px;
    }
    .progress-step {
      display: flex;
      flex-direction: column;
      align-items: center;
      gap: 6px;
      flex: 1;
      min-width: 70px;
    }
    .progress-step-dot {
      width: 36px; height: 36px;
      border-radius: 50%;
      display: flex; align-items: center; justify-content: center;
      font-size: 1rem;
      border: 2px solid rgba(255,255,255,0.15);
      transition: all 0.5s ease;
    }
    .progress-step-dot.done {
      background: linear-gradient(135deg, var(--teal), var(--cyan));
      border-color: transparent;
    }
    .progress-step-dot.active {
      background: linear-gradient(135deg, var(--pink), var(--purple));
      border-color: transparent;
      box-shadow: 0 0 20px rgba(168,85,247,0.5);
      animation: pulse 1.5s ease-in-out infinite;
    }
    .progress-step-label {
      font-size: 0.72rem;
      color: rgba(255,255,255,0.5);
      text-align: center;
    }
    .progress-step-label.active-label { color: var(--pink); font-weight: 600; }

    .wa-notify-btn {
      background: linear-gradient(135deg, #25D366, #128C7E);
      color: #fff;
      border: none;
      padding: 10px 20px;
      border-radius: 25px;
      font-weight: 600;
      font-size: 0.85rem;
      cursor: pointer;
      transition: all 0.3s;
      display: flex;
      align-items: center;
      gap: 8px;
    }
    .wa-notify-btn:hover { transform: scale(1.05); box-shadow: 0 6px 20px rgba(37,211,102,0.4); }

    .measurements-table td { padding: 8px 0; color: rgba(255,255,255,0.7); font-size: 0.9rem; }
    .measurements-table td:first-child { font-weight: 600; color: rgba(255,255,255,0.5); width: 140px; }
    .measurements-table td:last-child { font-weight: 700; color: var(--cyan); }

    .empty-state {
      text-align: center;
      padding: 60px 20px;
      color: rgba(255,255,255,0.35);
    }
    .empty-state .empty-icon { font-size: 4rem; margin-bottom: 16px; display: block; }
  </style>
</head>
<body>
    <%@include file="customer-navbar.jsp" %>

<nav class="navbar navbar-expand-lg fixed-top glass-nav">
  <div class="container">
    <a class="navbar-brand brand-logo" href="index.html">
      <span class="logo-thread">Thread</span><span class="logo-craft">Craft</span> ✂️
    </a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navMenu">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="navMenu">
      <ul class="navbar-nav ms-auto align-items-center gap-2">
        <li class="nav-item"><a class="nav-link" href="index.html">Home</a></li>
        <li class="nav-item"><a class="nav-link" href="designer-blouse.jsp">Designer Blouse</a></li>
        <li class="nav-item"><a class="nav-link" href="customer.jsp">My Orders</a></li>
        <li class="nav-item"><a class="nav-link" href="payment.jsp">Payment</a></li>
        <li class="nav-item"><a class="nav-link btn-agent" href="agent.jsp">Agent Login</a></li>
      </ul>
    </div>
  </div>
</nav>

<section class="page-header">
  <div class="container">
    <span class="section-tag">Order Tracking</span>
    <h1>Track Your <em>Order</em></h1>
    <p>Enter your mobile number to see all your orders and real-time status updates.</p>
  </div>
</section>

<section class="py-5">
  <div class="container">
    <!-- Search Box -->
    <div class="track-search-card">
      <h3>🔍 Find Your Orders</h3>
      <p>Enter the mobile number you used while ordering</p>
      <div class="search-row">
        <input type="tel" class="form-control" id="searchMobile" placeholder="+91 98765 43210" maxlength="13"/>
        <button class="btn btn-primary-custom" onclick="searchOrders()">
          <i class="fas fa-search"></i>
        </button>
      </div>
    </div>

    <!-- Orders List -->
    <div id="ordersContainer">
      <!-- Shown before search -->
      <div class="empty-state" id="emptyState">
        <span class="empty-icon">📦</span>
        <h5>No orders displayed</h5>
        <p>Search with your mobile number to view your orders</p>
        <a href="designer-blouse.html" class="btn btn-primary-custom mt-3">Browse Designs</a>
      </div>
    </div>
  </div>
</section>

<a href="https://wa.me/919876543210" class="whatsapp-float" target="_blank">
  <i class="fab fa-whatsapp"></i>
</a>

<div class="toast-container-custom" id="toastContainer"></div>

<script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.2/js/bootstrap.bundle.min.js"></script>
<script src="js/main.js"></script>
<script src="js/customer.js"></script>
</body>
</html>