<%-- 
    Document   : payment
    Created on : 06-Jun-2026, 12:54:27 pm
    Author     : ragul
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Payment – ThreadCraft</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.2/css/bootstrap.min.css"/>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,400;0,700;0,900;1,400&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet"/>
  <link rel="stylesheet" href="css/style.css"/>
  <style>
    .payment-wrapper {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 32px;
      align-items: start;
      max-width: 900px;
      margin: 0 auto;
    }
    @media(max-width:768px) { .payment-wrapper { grid-template-columns: 1fr; } }

    .pay-left-card {
      background: rgba(255,255,255,0.04);
      border: 1px solid rgba(255,255,255,0.1);
      border-radius: 24px;
      padding: 36px;
    }
    .pay-left-card h4 {
      font-family: 'Playfair Display', serif;
      font-weight: 700;
      margin-bottom: 6px;
    }
    .pay-left-card p { color: rgba(255,255,255,0.55); margin-bottom: 24px; }

    .amount-display {
      background: linear-gradient(135deg, rgba(255,107,157,0.15), rgba(168,85,247,0.15));
      border: 1px solid rgba(255,107,157,0.3);
      border-radius: 16px;
      padding: 18px 20px;
      margin-bottom: 20px;
      display: flex;
      justify-content: space-between;
      align-items: center;
    }
    .amount-display .amount-label { color: rgba(255,255,255,0.6); font-size: 0.9rem; }
    .amount-display .amount-value {
      font-family: 'Playfair Display', serif;
      font-size: 2rem;
      font-weight: 900;
      background: linear-gradient(135deg, var(--pink), var(--amber));
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
      background-clip: text;
    }

    .phone-lookup-section {
      background: rgba(6,182,212,0.08);
      border: 1px solid rgba(6,182,212,0.2);
      border-radius: 16px;
      padding: 20px;
      margin-bottom: 20px;
    }
    .phone-lookup-section h6 {
      color: var(--cyan);
      font-weight: 700;
      margin-bottom: 12px;
    }
    .lookup-row { display: flex; gap: 10px; }
    .personal-qr-note {
      background: rgba(37,211,102,0.1);
      border: 1px solid rgba(37,211,102,0.2);
      border-radius: 12px;
      padding: 12px 16px;
      color: #25D366;
      font-size: 0.85rem;
      margin-top: 12px;
      display: none;
    }
    .personal-qr-note.show { display: block; }

    .payment-method-tabs {
      display: flex;
      gap: 10px;
      margin-bottom: 24px;
    }
    .pay-tab {
      flex: 1;
      padding: 12px;
      text-align: center;
      border-radius: 14px;
      border: 1px solid rgba(255,255,255,0.12);
      cursor: pointer;
      transition: all 0.3s;
      background: rgba(255,255,255,0.04);
      font-size: 0.85rem;
      font-weight: 600;
    }
    .pay-tab.active {
      background: linear-gradient(135deg, rgba(255,107,157,0.2), rgba(168,85,247,0.2));
      border-color: var(--pink);
      color: var(--pink);
    }
    .pay-tab .pay-tab-icon { font-size: 1.5rem; display: block; margin-bottom: 4px; }

    /* QR Code */
    .qr-card {
      background: #fff;
      border-radius: 28px;
      padding: 32px 28px;
      text-align: center;
      color: #0F0A1E;
      position: sticky;
      top: 90px;
      box-shadow: 0 30px 80px rgba(0,0,0,0.5);
    }
    .gpay-header {
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 10px;
      margin-bottom: 20px;
    }
    .gpay-g { font-size: 2rem; font-weight: 900; }
    .gpay-g span:nth-child(1) { color: #4285F4; }
    .gpay-g span:nth-child(2) { color: #EA4335; }
    .gpay-g span:nth-child(3) { color: #FBBC04; }
    .gpay-g span:nth-child(4) { color: #4285F4; }
    .gpay-g span:nth-child(5) { color: #34A853; }
    .gpay-g span:nth-child(6) { color: #EA4335; }
    .gpay-label { font-size: 1.3rem; font-weight: 700; color: #0F0A1E; }

    .qr-code-svg {
      width: 200px; height: 200px;
      margin: 0 auto 20px;
      border: 4px solid #0F0A1E;
      border-radius: 16px;
      padding: 12px;
      background: #fff;
      position: relative;
      display: flex;
      align-items: center;
      justify-content: center;
    }
    .qr-inner {
      width: 100%;
      height: 100%;
      background-image:
        linear-gradient(#0F0A1E 0%, #0F0A1E 100%),
        linear-gradient(#0F0A1E 0%, #0F0A1E 100%);
      background-repeat: no-repeat;
    }
    /* Actual QR-like pattern using CSS */
    .qr-visual {
      width: 176px;
      height: 176px;
      display: grid;
      grid-template-columns: repeat(11, 1fr);
      grid-template-rows: repeat(11, 1fr);
      gap: 2px;
    }
    .qr-cell { border-radius: 1px; }
    .qr-dark { background: #0F0A1E; }
    .qr-light { background: transparent; }

    .upi-box {
      background: rgba(15,10,30,0.06);
      border-radius: 12px;
      padding: 10px 16px;
      margin-bottom: 16px;
    }
    .upi-label { font-size: 0.75rem; color: rgba(15,10,30,0.5); }
    .upi-id-val { font-weight: 800; font-size: 1rem; color: #0F0A1E; letter-spacing: 0.5px; }

    .amount-badge {
      background: linear-gradient(135deg, #FF6B9D, #A855F7);
      color: #fff;
      border-radius: 14px;
      padding: 10px 20px;
      font-weight: 800;
      font-size: 1.4rem;
      display: inline-block;
      margin-bottom: 16px;
    }

    .scan-anim {
      position: absolute;
      left: 12px; right: 12px;
      height: 2px;
      background: linear-gradient(90deg, transparent, #FF6B9D, transparent);
      animation: scanLine 2s ease-in-out infinite;
      z-index: 3;
    }
    @keyframes scanLine {
      0%   { top: 12px; opacity: 0; }
      10%  { opacity: 1; }
      90%  { opacity: 1; }
      100% { top: calc(100% - 14px); opacity: 0; }
    }

    .secure-badge {
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 6px;
      color: rgba(15,10,30,0.5);
      font-size: 0.75rem;
      margin-top: 10px;
    }

    .pay-confirm-btn {
      background: linear-gradient(135deg, var(--pink), var(--purple));
      color: #fff;
      border: none;
      padding: 14px;
      border-radius: 14px;
      width: 100%;
      font-weight: 700;
      font-size: 1rem;
      cursor: pointer;
      transition: all 0.3s;
      margin-top: 16px;
    }
    .pay-confirm-btn:hover {
      transform: translateY(-3px);
      box-shadow: 0 10px 30px rgba(168,85,247,0.5);
    }

    .payment-success {
      display: none;
      text-align: center;
      padding: 40px;
      background: rgba(16,185,129,0.1);
      border: 1px solid rgba(16,185,129,0.3);
      border-radius: 20px;
      margin-top: 20px;
      animation: fadeUp 0.5s ease;
    }
    .payment-success.show { display: block; }
    .payment-success .success-icon { font-size: 3.5rem; margin-bottom: 16px; display: block; }

    .page-slide-in { animation: pageSlideIn 0.6s ease forwards; }
    @keyframes pageSlideIn {
      from { opacity:0; transform:translateY(20px); }
      to   { opacity:1; transform:translateY(0); }
    }
  </style>
</head>
<body>
<%@include file="payment-navbar.jsp" %>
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
        <li class="nav-item"><a class="nav-link" href="index.jsp">Home</a></li>
        <li class="nav-item"><a class="nav-link" href="designer-blouse.jsp">Designer Blouse</a></li>
        <li class="nav-item"><a class="nav-link" href="customer.jsp">My Orders</a></li>
        <li class="nav-item"><a class="nav-link" href="payment.jsp">Payment</a></li>
        <li class="nav-item"><a class="nav-link btn-agent" href="agent.jsp">Agent Login</a></li>
      </ul>
    </div>
  </div>
</nav>

<section class="page-header page-slide-in">
  <div class="container">
    <span class="section-tag">Secure Payment</span>
    <h1>Pay via <em>GPay</em></h1>
    <p>Scan the QR code with Google Pay or any UPI app. Fast, secure, and hassle-free.</p>
  </div>
</section>

<section class="py-5">
  <div class="container">
    <div class="payment-wrapper">
      <!-- LEFT: Payment Details -->
      <div class="pay-left-card">
        <h4>💳 Payment Details</h4>
        <p>Fill in your order details before scanning the QR code</p>

        <div class="amount-display">
          <div>
            <div class="amount-label">Order Amount</div>
            <div style="color:rgba(255,255,255,0.4);font-size:0.75rem;">Excluding delivery charges</div>
          </div>
          <div class="amount-value" id="amountDisplay">₹850</div>
        </div>

        <div class="mb-3">
          <label class="form-label">Order Amount (₹)</label>
          <input type="number" class="form-control" id="payAmount" placeholder="Enter amount" value="850" oninput="updateAmount(this.value)"/>
        </div>

        <div class="mb-3">
          <label class="form-label">Your Mobile Number</label>
          <input type="tel" class="form-control" id="payMobile" placeholder="+91 98765 43210"/>
        </div>

        <div class="mb-3">
          <label class="form-label">Order ID (if known)</label>
          <input type="text" class="form-control" id="payOrderId" placeholder="TC-2025-XXXX"/>
        </div>

        <!-- Personal QR / Mobile Lookup -->
        <div class="phone-lookup-section">
          <h6><i class="fas fa-magic me-2"></i>Send Payment to Customer's GPay</h6>
          <p style="color:rgba(255,255,255,0.55);font-size:0.82rem;margin-bottom:12px;">
            Enter a specific mobile number to generate a personalized payment QR for that customer.
          </p>
          <div class="lookup-row">
            <input type="tel" class="form-control" id="lookupMobile" placeholder="Customer mobile (+91...)"/>
            <button class="btn btn-primary-custom btn-sm" onclick="generatePersonalQR()">Generate</button>
          </div>
          <div class="personal-qr-note" id="personalQrNote">
            <i class="fas fa-check-circle me-2"></i>
            Personalized QR generated for <strong id="personalMobileShow"></strong>. The QR now routes payment directly to their registered GPay.
          </div>
        </div>

        <!-- Payment Methods -->
        <div class="payment-method-tabs">
          <div class="pay-tab active" onclick="selectTab(this,'gpay')">
            <span class="pay-tab-icon">📱</span>
            GPay QR
          </div>
          <div class="pay-tab" onclick="selectTab(this,'upi')">
            <span class="pay-tab-icon">🔗</span>
            UPI Link
          </div>
          <div class="pay-tab" onclick="selectTab(this,'cash')">
            <span class="pay-tab-icon">💵</span>
            Cash
          </div>
        </div>

        <div id="gpayPanel">
          <p style="color:rgba(255,255,255,0.55);font-size:0.9rem;margin-bottom:16px;">
            Scan the QR code on the right with Google Pay, PhonePe, Paytm, or any UPI app.
          </p>
          <button class="pay-confirm-btn" onclick="confirmPayment()">
            <i class="fas fa-check-circle me-2"></i>I Have Completed the Payment
          </button>
        </div>

        <div id="upiPanel" style="display:none">
          <p style="color:rgba(255,255,255,0.55);font-size:0.9rem;margin-bottom:12px;">Click to open your UPI app and pay directly:</p>
          <a href="upi://pay?pa=threadcraft@okaxis&pn=ThreadCraft&am=850&cu=INR" class="btn btn-primary-custom w-100 mb-3">
            <i class="fas fa-external-link-alt me-2"></i>Open UPI App
          </a>
          <p style="color:rgba(255,255,255,0.4);font-size:0.8rem;text-align:center;">UPI ID: threadcraft@okaxis</p>
        </div>

        <div id="cashPanel" style="display:none">
          <div style="background:rgba(245,158,11,0.1);border:1px solid rgba(245,158,11,0.3);border-radius:14px;padding:20px;text-align:center;">
            <span style="font-size:2rem;display:block;margin-bottom:10px;">💵</span>
            <p style="color:var(--amber);font-weight:600;margin-bottom:8px;">Cash on Delivery Available</p>
            <p style="color:rgba(255,255,255,0.55);font-size:0.85rem;">Pay ₹<span id="cashAmount">850</span> when you collect your order. Please keep exact change ready.</p>
          </div>
        </div>

        <!-- Payment Success -->
        <div class="payment-success" id="paymentSuccess">
          <span class="success-icon">🎉</span>
          <h4 style="font-family:'Playfair Display',serif;font-weight:700;margin-bottom:8px;">Payment Confirmed!</h4>
          <p style="color:rgba(255,255,255,0.7);margin-bottom:16px;">Your payment has been received. You'll get a WhatsApp confirmation shortly.</p>
          <a href="customer.html" class="btn btn-primary-custom">
            <i class="fas fa-search me-2"></i>Track Your Order
          </a>
        </div>
      </div>

      <!-- RIGHT: QR Card -->
      <div>
        <div class="qr-card" id="qrCard">
          <div class="gpay-header">
            <div class="gpay-g">
              <span>G</span><span>o</span><span>o</span><span>g</span><span>l</span><span>e</span>
            </div>
            <div class="gpay-label">Pay</div>
          </div>

          <div class="amount-badge" id="qrAmount">₹850</div>

          <div class="qr-code-svg" id="qrCodeWrap">
            <div class="scan-anim"></div>
            <!-- Simulated QR Code pattern -->
            <canvas id="qrCanvas" width="176" height="176"></canvas>
          </div>

          <div class="upi-box">
            <div class="upi-label">UPI ID</div>
            <div class="upi-id-val" id="qrUpiId">threadcraft@okaxis</div>
          </div>

          <p style="font-size:0.82rem;color:rgba(15,10,30,0.6);margin-bottom:6px;">
            Scan with any UPI app to pay instantly
          </p>

          <div class="secure-badge">
            <i class="fas fa-lock" style="color:#34A853;font-size:0.9rem"></i>
            Secured by UPI · NPCI Certified
          </div>
        </div>

        <div style="text-align:center;margin-top:16px;">
          <button class="btn btn-outline-custom btn-sm" onclick="downloadQR()">
            <i class="fas fa-download me-2"></i>Download QR
          </button>
        </div>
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
<script src="js/payment.js"></script>
</body>
</html>
