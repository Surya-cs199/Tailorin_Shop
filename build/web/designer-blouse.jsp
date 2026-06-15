<%-- 
    Document   : designer-blouse
    Created on : 06-Jun-2026, 12:53:06 pm
    Author     : ragul
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Designer Blouses – ThreadCraft</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.2/css/bootstrap.min.css"/>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,400;0,700;0,900;1,400&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet"/>
  <link rel="stylesheet" href="css/style.css"/>
  <style>
    .filter-bar {
      display: flex; gap: 10px; flex-wrap: wrap; margin-bottom: 32px;
    }
    .filter-btn {
      padding: 8px 20px;
      border-radius: 25px;
      border: 1px solid rgba(255,255,255,0.15);
      background: rgba(255,255,255,0.05);
      color: rgba(255,255,255,0.7);
      cursor: pointer;
      transition: all 0.3s;
      font-size: 0.875rem;
      font-weight: 500;
    }
    .filter-btn.active, .filter-btn:hover {
      background: linear-gradient(135deg, var(--pink), var(--purple));
      border-color: transparent;
      color: #fff;
    }
    .price-tag {
      font-weight: 700;
      font-size: 1.1rem;
      background: linear-gradient(135deg, var(--pink), var(--amber));
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
      background-clip: text;
    }
    .order-panel {
      background: rgba(255,255,255,0.04);
      border: 1px solid rgba(255,107,157,0.3);
      border-radius: 24px;
      padding: 32px;
      position: sticky;
      top: 90px;
    }
    .order-panel h4 {
      font-family: 'Playfair Display', serif;
      font-weight: 700;
      margin-bottom: 20px;
      color: var(--pink);
    }
    .measurement-row {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 12px;
    }
    .selected-design-preview {
      background: rgba(255,255,255,0.05);
      border-radius: 16px;
      padding: 16px;
      text-align: center;
      margin-bottom: 20px;
      border: 1px solid rgba(255,255,255,0.1);
      min-height: 100px;
      display: flex;
      flex-direction: column;
      align-items: center;
      justify-content: center;
    }
    .selected-design-preview .preview-icon { font-size: 3rem; margin-bottom: 8px; }
    .selected-design-preview .preview-name { font-weight: 700; font-size: 0.95rem; }
    .selected-design-preview .preview-empty { color: rgba(255,255,255,0.35); font-size: 0.85rem; }
    .measurement-tip {
      background: rgba(6,182,212,0.1);
      border: 1px solid rgba(6,182,212,0.2);
      border-radius: 12px;
      padding: 12px 14px;
      font-size: 0.82rem;
      color: var(--cyan);
      margin-bottom: 16px;
    }
    .whatsapp-send-btn {
      background: linear-gradient(135deg, #25D366, #128C7E);
      color: #fff;
      border: none;
      padding: 14px;
      border-radius: 14px;
      width: 100%;
      font-weight: 700;
      font-size: 1rem;
      cursor: pointer;
      transition: all 0.3s;
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 10px;
    }
    .whatsapp-send-btn:hover {
      transform: translateY(-3px);
      box-shadow: 0 10px 30px rgba(37,211,102,0.4);
    }
    .blouse-thumbnail {
      transition: all 0.3s;
    }
    .blouse-card:hover .blouse-thumbnail {
      transform: scale(1.05);
    }
    .page-slide-in {
      animation: pageSlideIn 0.6s ease forwards;
    }
    @keyframes pageSlideIn {
      from { opacity:0; transform: translateY(20px); }
      to   { opacity:1; transform: translateY(0); }
    }
    .blouse-card { animation: cardPop 0.5s ease forwards; opacity: 0; }
    .blouse-card:nth-child(1)  { animation-delay: 0.1s; }
    .blouse-card:nth-child(2)  { animation-delay: 0.15s; }
    .blouse-card:nth-child(3)  { animation-delay: 0.2s; }
    .blouse-card:nth-child(4)  { animation-delay: 0.25s; }
    .blouse-card:nth-child(5)  { animation-delay: 0.3s; }
    .blouse-card:nth-child(6)  { animation-delay: 0.35s; }
    .blouse-card:nth-child(7)  { animation-delay: 0.4s; }
    .blouse-card:nth-child(8)  { animation-delay: 0.45s; }
    @keyframes cardPop {
      from { opacity:0; transform: scale(0.9) translateY(20px); }
      to   { opacity:1; transform: scale(1) translateY(0); }
    }
    .success-overlay {
      display: none;
      position: fixed; inset: 0;
      background: rgba(0,0,0,0.85);
      z-index: 9999;
      align-items: center;
      justify-content: center;
      backdrop-filter: blur(10px);
    }
    .success-overlay.show { display: flex; }
    .success-box {
      background: var(--dark2);
      border: 1px solid rgba(37,211,102,0.3);
      border-radius: 28px;
      padding: 50px 40px;
      text-align: center;
      max-width: 420px;
      animation: popIn 0.5s cubic-bezier(0.175,0.885,0.32,1.275);
    }
    @keyframes popIn {
      from { transform: scale(0.7); opacity: 0; }
      to   { transform: scale(1); opacity: 1; }
    }
    .success-icon { font-size: 5rem; margin-bottom: 20px; display: block; animation: spinPop 0.6s ease; }
    @keyframes spinPop {
      from { transform: rotate(-30deg) scale(0.5); }
      to   { transform: rotate(0deg) scale(1); }
    }
    .blouse-thumbnail{
    overflow:hidden;
    border-radius:18px;
}

.blouse-thumbnail img{
    width:100%;
    height:250px;
    object-fit:cover;
    transition:0.4s;
}

.blouse-card:hover .blouse-thumbnail img{
    transform:scale(1.08);
}
  </style>
</head>
<body>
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
        <li class="nav-item"><a class="nav-link" href="customer-dashboard.jsp">Home</a></li>
        <li class="nav-item"><a class="nav-link" href="designer-blouse.jsp">Designer Blouse</a></li>
        <li class="nav-item"><a class="nav-link btn-agent" href="agent.jsp">Agent Login</a></li>
      </ul>
    </div>
  </div>
</nav>

<section class="page-header page-slide-in">
  <div class="container">
    <span class="section-tag">New Collection 2025</span>
    <h1>Designer <em>Blouses</em></h1>
    <p>Browse 150+ exclusive patterns. Select your favourite, enter measurements & we'll send you all details on WhatsApp.</p>
  </div>
</section>

<section class="py-5">
  <div class="container">
    <div class="row g-5">
      <!-- LEFT: Blouse Grid -->
      <div class="col-lg-8">
        <!-- Filter Bar -->
        <div class="filter-bar" id="filterBar">
          <button class="filter-btn active" data-filter="all">All Styles</button>
          <button class="filter-btn" data-filter="silk">Silk</button>
          <button class="filter-btn" data-filter="cotton">Cotton</button>
          <button class="filter-btn" data-filter="georgette">Georgette</button>
          <button class="filter-btn" data-filter="embroidery">Embroidery</button>
          <button class="filter-btn" data-filter="zari">Zari Work</button>
        </div>

        <!-- Blouse Grid -->
        <div class="blouse-grid" id="blouseGrid">
          <!-- Cards generated by JS -->
        </div>
      </div>

      <!-- RIGHT: Order Panel -->
      <div class="col-lg-4">
        <div class="order-panel">

<form action="PlaceOrderServlet"
      method="post"
      id="orderForm">

<h4>📋 Place Your Order</h4>

<input type="hidden" id="designName" name="designName">
<input type="hidden" id="price" name="price">
          

          <div class="selected-design-preview" id="selectedPreview">
            <span class="preview-empty">👆 Select a design from the left</span>
          </div>

          <div class="mb-3">
            <label class="form-label">Your Mobile Number</label>
            <div class="input-group">
              <span class="input-group-text" style="background:rgba(255,255,255,0.06);border-color:rgba(255,255,255,0.12);color:#fff">+91</span>
              <input type="tel"
       class="form-control"
       id="mobileNum"
       name="mobile"
       placeholder="98765 43210"
       maxlength="10"/>
            </div>
          </div>

          <div class="mb-3">
    <label class="form-label">Customer Name</label>
    <input type="text"
           class="form-control"
           id="custName"
           value="<%=session.getAttribute("customerName")%>"
           readonly>
</div>

          <div class="mb-3">
            <label class="form-label">Fabric Preference</label>
           <select class="form-select"
        id="fabricPref"
        name="fabric">
              <option value="">Choose fabric...</option>
              <option>Silk</option>
              <option>Cotton</option>
              <option>Georgette</option>
              <option>Crepe</option>
              <option>Satin</option>
            </select>
          </div>

          <div class="measurement-tip">
            <i class="fas fa-ruler me-2"></i>
            Please enter all measurements in <strong>inches</strong>. Need help? <a href="#" style="color:var(--cyan)">See size guide</a>
          </div>

          <div class="measurement-row mb-3">
            <div>
              <label class="form-label">Bust (in)</label>
              <input type="number"
       class="form-control"
       id="bust"
       name="bust"
       placeholder='e.g. 36"'/>
            </div>
            <div>
              <label class="form-label">Waist (in)</label>
              <input type="number"
       class="form-control"
       id="waist"
       name="waist"
       placeholder='e.g. 30"'/>
            </div>
            <div>
              <label class="form-label">Shoulder (in)</label>
              <input type="number"
       class="form-control"
       id="shoulder"
       name="shoulder"
       placeholder='e.g. 14"'/>
            </div>
            <div>
              <label class="form-label">Sleeve Len (in)</label>
              <input type="number"
       class="form-control"
       id="sleeve"
       name="sleeve"
       placeholder='e.g. 22"'/>
            </div>
            <div>
              <label class="form-label">Front Len (in)</label>
             <input type="number"
       class="form-control"
       id="frontLen"
       name="frontLength"
       placeholder='e.g. 15"'/>
            </div>
            <div>
              <label class="form-label">Back Len (in)</label>
              <input type="number"
       class="form-control"
       id="backLen"
       name="backLength"
       placeholder='e.g. 14"'/>
            </div>
          </div>

          <div class="mb-3">
            <label class="form-label">Special Notes</label>
            <textarea class="form-control"
          id="notes"
          name="notes"
          rows="2"
          placeholder="Any design changes, colour preference..."></textarea>
          </div>

          <button type="submit"
        class="whatsapp-send-btn">

    <i class="fab fa-whatsapp"></i>
    Place Order

</button>

</form>

          <div class="text-center mt-3">
            <small style="color:rgba(255,255,255,0.4)">
              <i class="fas fa-shield-alt me-1"></i>
              Order details sent to your WhatsApp number securely
            </small>
          </div>
        </div>
      </div>
    </div>
  </div>
</section>

<!-- Success Overlay -->
<div class="success-overlay" id="successOverlay">
  <div class="success-box">
    <span class="success-icon">✅</span>
    <h3 style="font-family:'Playfair Display',serif;font-weight:700;margin-bottom:12px;">Order Sent!</h3>
    <p style="color:rgba(255,255,255,0.7);margin-bottom:8px;">
      Your design order has been sent to our tailor shop. You'll receive a WhatsApp message shortly with full order details and measurements.
    </p>
    <p style="color:var(--cyan);font-size:0.9rem;margin-bottom:24px;">
      <i class="fab fa-whatsapp me-2"></i>Check WhatsApp: +91 <span id="confirmedMobile"></span>
    </p>
    <div class="d-flex gap-3 justify-content-center">
      <a href="payment.html" class="btn btn-primary-custom">Pay via GPay</a>
      <button onclick="document.getElementById('successOverlay').classList.remove('show')" class="btn btn-outline-custom">Close</button>
    </div>
  </div>
</div>

<a href="https://wa.me/919876543210" class="whatsapp-float" target="_blank">
  <i class="fab fa-whatsapp"></i>
</a>

<div class="toast-container-custom" id="toastContainer"></div>

<script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.2/js/bootstrap.bundle.min.js"></script>
<script src="js/main.js"></script>
<script src="js/designer-blouse.js?v=2"></script>
</body>
</html>
