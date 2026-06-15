<%-- 
    Document   : agent
    Created on : 06-Jun-2026, 12:54:59 pm
    Author     : ragul
--%>
<%@page import="java.sql.*"%>
<%@page import="db.DBConnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
String agentName =
(String)session.getAttribute("agentName");

if(agentName == null){

    response.sendRedirect(
        "agent-login.jsp"
    );

    return;
}
%>

<%
out.println("Session ID : " + session.getId() + "<br>");
out.println("Agent Name : " + session.getAttribute("agentName") + "<br>");
%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Agent Dashboard – ThreadCraft</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.2/css/bootstrap.min.css"/>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,400;0,700;0,900;1,400&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet"/>
  <link rel="stylesheet" href="css/style.css"/>
  <style>


    /* Dashboard */
    .agent-sidebar {
      width: 260px;
      background: var(--dark2);
      border-right: 1px solid rgba(255,255,255,0.06);
      min-height: 100vh;
      padding: 100px 0 24px;
      position: fixed;
      left: 0; top: 0;
      transition: transform 0.3s;
    }
    .sidebar-logo {
      padding: 0 24px 24px;
      border-bottom: 1px solid rgba(255,255,255,0.06);
      margin-bottom: 24px;
    }
    .sidebar-nav a {
      display: flex;
      align-items: center;
      gap: 12px;
      padding: 12px 24px;
      color: rgba(255,255,255,0.6);
      text-decoration: none;
      border-radius: 0 25px 25px 0;
      margin-right: 12px;
      transition: all 0.3s;
      font-weight: 500;
      font-size: 0.95rem;
    }
    .sidebar-nav a:hover, .sidebar-nav a.active {
      background: linear-gradient(135deg, rgba(255,107,157,0.2), rgba(168,85,247,0.2));
      color: var(--pink);
    }
    .sidebar-nav a .icon { font-size: 1.1rem; width: 24px; text-align: center; }

    .agent-main {
      margin-left: 260px;
      padding: 100px 32px 40px;
    }

    .agent-header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 32px;
      flex-wrap: wrap;
      gap: 16px;
    }
    .agent-header h2 {
      font-family: 'Playfair Display', serif;
      font-weight: 800;
      font-size: 2rem;
    }
    .agent-avatar {
      width: 44px; height: 44px;
      border-radius: 50%;
      background: linear-gradient(135deg, var(--pink), var(--purple));
      display: flex; align-items: center; justify-content: center;
      font-weight: 700;
      color: #fff;
      font-size: 1.1rem;
    }

    .status-update-card {
      background: rgba(255,255,255,0.04);
      border: 1px solid rgba(255,255,255,0.1);
      border-radius: 20px;
      padding: 28px;
      margin-bottom: 24px;
    }
    .status-update-card h5 {
      font-weight: 700;
      margin-bottom: 20px;
    }
    .status-selector {
      display: flex;
      gap: 10px;
      flex-wrap: wrap;
      margin-bottom: 16px;
    }
    .status-chip {
      padding: 8px 18px;
      border-radius: 25px;
      border: 1px solid;
      cursor: pointer;
      font-size: 0.85rem;
      font-weight: 600;
      transition: all 0.3s;
      opacity: 0.6;
    }
    .status-chip.active { opacity: 1; transform: scale(1.05); }
    .chip-new       { border-color: var(--amber);  color: var(--amber); }
    .chip-cutting   { border-color: var(--purple); color: var(--purple); }
    .chip-stitching { border-color: var(--cyan);   color: var(--cyan); }
    .chip-ready     { border-color: var(--teal);   color: var(--teal); }
    .chip-delivered { border-color: rgba(255,255,255,0.3); color: rgba(255,255,255,0.5); }

    .chip-new.active       { background: rgba(245,158,11,0.2); }
    .chip-cutting.active   { background: rgba(168,85,247,0.2); }
    .chip-stitching.active { background: rgba(6,182,212,0.2); }
    .chip-ready.active     { background: rgba(16,185,129,0.2); }
    .chip-delivered.active { background: rgba(255,255,255,0.1); }

    .wa-update-btn {
      background: linear-gradient(135deg, #25D366, #128C7E);
      color: #fff;
      border: none;
      padding: 12px 24px;
      border-radius: 12px;
      font-weight: 700;
      cursor: pointer;
      transition: all 0.3s;
      display: flex;
      align-items: center;
      gap: 8px;
    }
    .wa-update-btn:hover {
      transform: translateY(-3px);
      box-shadow: 0 10px 25px rgba(37,211,102,0.4);
    }

    .table-dark-custom {
      color: rgba(255,255,255,0.8);
    }
    .table-dark-custom thead th {
      background: rgba(255,255,255,0.05) !important;
      color: rgba(255,255,255,0.6);
      border-color: rgba(255,255,255,0.06);
      font-size: 0.8rem;
      text-transform: uppercase;
      letter-spacing: 0.5px;
      padding: 14px 16px;
    }
    .table-dark-custom tbody tr {
      border-color: rgba(255,255,255,0.04);
      transition: background 0.2s;
    }
    .table-dark-custom tbody tr:hover { background: rgba(255,255,255,0.03); }
    .table-dark-custom tbody tr{
    background: transparent !important;
}
    .table-dark-custom tbody td {
    padding: 14px 16px;
    vertical-align: middle;
    border-color: rgba(255,255,255,0.04);
    font-size: 0.9rem;
    color: #ffffff !important;
}

    .action-btns { display: flex; gap: 6px; }
    .btn-icon {
      width: 34px; height: 34px;
      border-radius: 8px;
      border: none;
      display: flex; align-items: center; justify-content: center;
      cursor: pointer;
      transition: all 0.3s;
      font-size: 0.9rem;
    }
    .btn-icon:hover { transform: scale(1.15); }
    .btn-wa  { background: rgba(37,211,102,0.2);  color: #25D366; }
    .btn-eye { background: rgba(6,182,212,0.2);   color: var(--cyan); }
    .btn-edit{ background: rgba(168,85,247,0.2);  color: var(--purple); }

    /* Order Detail Modal */
    .modal-content {
      background: var(--dark2);
      border: 1px solid rgba(255,255,255,0.1);
      border-radius: 24px;
      color: #fff;
    }
    .modal-header {
      border-bottom: 1px solid rgba(255,255,255,0.06);
      padding: 20px 28px;
    }
    .modal-body { padding: 28px; }
    .modal-footer {
      border-top: 1px solid rgba(255,255,255,0.06);
      padding: 20px 28px;
    }
    .modal-title { font-family: 'Playfair Display', serif; font-weight: 700; }
    .btn-close-custom {
      background: transparent;
      border: 1px solid rgba(255,255,255,0.2);
      color: #fff;
      border-radius: 8px;
      padding: 4px 10px;
      cursor: pointer;
    }

    .detail-grid {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 16px;
      margin-bottom: 24px;
    }
    .detail-item { display: flex; flex-direction: column; gap: 4px; }
    .detail-item .label { font-size: 0.75rem; color: rgba(255,255,255,0.4); text-transform: uppercase; letter-spacing: 0.5px; }
    .detail-item .value { font-weight: 600; font-size: 0.95rem; }

    @media(max-width:768px) {
      .agent-sidebar { transform: translateX(-100%); }
      .agent-main { margin-left: 0; padding: 100px 16px 40px; }
      .detail-grid { grid-template-columns: 1fr; }
    }
  </style>
</head>
<body>
    <%@include file="agent-navbar.jsp" %>

<nav class="navbar navbar-expand-lg fixed-top glass-nav">
  <div class="container-fluid px-4">
    <a class="navbar-brand brand-logo" href="index.jsp">
      <span class="logo-thread">Thread</span><span class="logo-craft">Craft</span> ✂️
    </a>
    <div class="d-flex align-items-center gap-3">
    <span style="color:rgba(255,255,255,0.5);font-size:0.85rem">
    Welcome, <%=agentName%>
</span>
     <div class="agent-avatar">
    <%=agentName.substring(0,1).toUpperCase()%>
</div>
      <button onclick="agentLogout()" class="btn-outline-custom btn" style="padding:8px 16px;font-size:0.85rem">Logout</button>
    </div>
  </div>
</nav>


<!-- SIDEBAR -->
<aside class="agent-sidebar" id="sidebar">
  <div class="sidebar-logo">
    <div class="brand-logo" style="font-family:'Playfair Display',serif;font-size:1.3rem">
      <span class="logo-thread">Thread</span><span class="logo-craft">Craft</span>
    </div>
    <div style="font-size:0.75rem;color:rgba(255,255,255,0.3);margin-top:4px">Agent Dashboard</div>
  </div>
  <nav class="sidebar-nav">
    <a href="#" class="active" onclick="showSection('dashboard',this)">
      <span class="icon">📊</span> Dashboard
    </a>
    <a href="#" onclick="showSection('orders',this)">
      <span class="icon">📦</span> All Orders
    </a>
    <a href="#" onclick="showSection('status',this)">
      <span class="icon">🔄</span> Update Status
    </a>
    <a href="#" onclick="showSection('customers',this)">
      <span class="icon">👥</span> Customers
    </a>
    <a href="#" onclick="showSection('designs',this)">
      <span class="icon">👗</span> Designs
    </a>
    <a href="index.jsp">
      <span class="icon">🏠</span> Main Website
    </a>
  </nav>
</aside>

<!-- MAIN CONTENT -->
<main class="agent-main" id="agentMain">

  <!-- DASHBOARD SECTION -->
  <div id="dashboardSection">
    <div class="agent-header">
      <div>
        <h2>Good morning! 👋</h2>
        <p style="color:rgba(255,255,255,0.5);margin:0">Here's what's happening at ThreadCraft today</p>
      </div>
      <div style="display:flex;gap:10px;align-items:center">
        <button class="btn btn-primary-custom btn-sm" onclick="showSection('orders',null)">
          <i class="fas fa-plus me-2"></i>New Order
        </button>
      </div>
    </div>

    <!-- Stats -->
    <div class="row g-4 mb-4">
      <div class="col-md-3 col-sm-6">
        <div class="agent-stat-card">
          <div class="agent-stat-icon" style="background:rgba(255,107,157,0.2)">📦</div>
          <div class="agent-stat-num" style="color:var(--pink)">24</div>
          <div class="agent-stat-label">Total Orders Today</div>
        </div>
      </div>
      <div class="col-md-3 col-sm-6">
        <div class="agent-stat-card">
          <div class="agent-stat-icon" style="background:rgba(245,158,11,0.2)">⏳</div>
          <div class="agent-stat-num" style="color:var(--amber)">8</div>
          <div class="agent-stat-label">Pending Work</div>
        </div>
      </div>
      <div class="col-md-3 col-sm-6">
        <div class="agent-stat-card">
          <div class="agent-stat-icon" style="background:rgba(16,185,129,0.2)">✅</div>
          <div class="agent-stat-num" style="color:var(--teal)">12</div>
          <div class="agent-stat-label">Ready to Deliver</div>
        </div>
      </div>
      <div class="col-md-3 col-sm-6">
        <div class="agent-stat-card">
          <div class="agent-stat-icon" style="background:rgba(99,102,241,0.2)">💰</div>
          <div class="agent-stat-num" style="color:var(--indigo)">₹18K</div>
          <div class="agent-stat-label">Revenue Today</div>
        </div>
      </div>
    </div>

    <!-- Recent Orders Table -->
    <div class="orders-table-wrap">
      <div style="padding:20px 24px;border-bottom:1px solid rgba(255,255,255,0.06);display:flex;justify-content:space-between;align-items:center;flex-wrap:wrap;gap:12px">
        <h5 style="font-weight:700;margin:0">Recent Orders</h5>
        <input type="text" class="form-control" placeholder="Search orders..." style="max-width:240px" oninput="filterTable(this.value)"/>
      </div>
      <div class="table-responsive">
        <table class="table table-dark-custom mb-0" id="ordersTable">
          <thead>
            <tr>
              <th>Order ID</th>
              <th>Customer</th>
              <th>Design</th>
              <th>Mobile</th>
              <th>Amount</th>
              <th>Status</th>
              <th>Date</th>
              <th>Actions</th>
            </tr>
          </thead>
<tbody>

<%
Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

try {

    con = DBConnection.getConnection();
out.println("<h1 style='color:lime'>DB CONNECTED</h1>");
    ps = con.prepareStatement(
        "SELECT * FROM blouse_orders"
    );

    rs = ps.executeQuery();
    out.println("<h1 style='color:red'>QUERY EXECUTED</h1>");

    out.println("<h1 style='color:red'>QUERY EXECUTED</h1>");

    if(!rs.next()){

        out.println("<h1 style='color:yellow'>NO RECORDS FOUND</h1>");

    } else {

        do{
%>

<tr>
    <td><%= rs.getInt("order_id") %></td>
    <td><%= rs.getString("customer_name") %></td>
    <td><%= rs.getString("design_name") %></td>
    <td><%= rs.getString("mobile") %></td>
    <td>₹0</td>
    <td>New Order</td>
    <td>-</td>
    <td>View</td>
</tr>

<%
        }while(rs.next());
    }

} catch(Exception e){

    out.println("<h2 style='color:red'>" + e.getMessage() + "</h2>");

} finally {

    try{
        if(rs != null) rs.close();
        if(ps != null) ps.close();
        if(con != null) con.close();
    }catch(Exception ex){}
}
%>

</tbody>
        </table>
      </div>
    </div>
  </div>

  <!-- STATUS UPDATE SECTION -->
  <div id="statusSection" style="display:none">
    <div class="agent-header">
      <h2>Update Order Status 🔄</h2>
    </div>

    <div class="status-update-card">
      <h5>📱 Send WhatsApp Status Notification</h5>
      <div class="row g-3 mb-4">
        <div class="col-md-4">
          <label class="form-label">Order ID</label>
          <input type="text" class="form-control" id="statusOrderId" placeholder="TC-2025-XXXX"/>
        </div>
        <div class="col-md-4">
          <label class="form-label">Customer Mobile</label>
          <input type="tel" class="form-control" id="statusMobile" placeholder="+91 98765 43210"/>
        </div>
        <div class="col-md-4">
          <label class="form-label">Customer Name</label>
          <input type="text" class="form-control" id="statusCustomer" placeholder="Customer name"/>
        </div>
      </div>

      <label class="form-label mb-2">Select New Status</label>
      <div class="status-selector" id="statusSelector">
        <div class="status-chip chip-new" onclick="selectStatus(this,'Order Received')">📥 Order Received</div>
        <div class="status-chip chip-cutting active" onclick="selectStatus(this,'Cutting Started')">✂️ Cutting Started</div>
        <div class="status-chip chip-stitching" onclick="selectStatus(this,'Stitching in Progress')">🪡 Stitching</div>
        <div class="status-chip chip-ready" onclick="selectStatus(this,'Ready for Pickup')">✅ Ready!</div>
        <div class="status-chip chip-delivered" onclick="selectStatus(this,'Delivered')">🚀 Delivered</div>
      </div>

      <div class="mb-3 mt-3">
        <label class="form-label">WhatsApp Message Preview</label>
        <textarea class="form-control" id="waMessagePreview" rows="5" style="font-family:monospace;font-size:0.85rem">Hello {Customer Name}! 👋

Your ThreadCraft order *TC-2025-XXXX* status update:

✂️ *Current Status:* Cutting Started

We'll keep you updated at every step. Thank you for choosing ThreadCraft! 🙏

— ThreadCraft Team ✂️
📞 +91 98765 43210</textarea>
      </div>

      <div class="d-flex gap-3 flex-wrap">
        <button class="wa-update-btn" onclick="sendWAUpdate()">
          <i class="fab fa-whatsapp" style="font-size:1.2rem"></i>
          Send WhatsApp Update
        </button>
        <button class="btn btn-outline-custom" onclick="previewMessage()">
          <i class="fas fa-eye me-2"></i>Preview Message
        </button>
      </div>
    </div>

    <!-- Bulk Update -->
    <div class="status-update-card">
      <h5>📋 Bulk Status Update</h5>
      <p style="color:rgba(255,255,255,0.55);margin-bottom:20px">Update multiple orders and notify all customers at once</p>
      <div class="row g-3 align-items-end">
        <div class="col-md-4">
          <label class="form-label">Filter by Current Status</label>
          <select class="form-select" id="bulkFilter">
            <option>All Orders</option>
            <option>Order Received</option>
            <option>Cutting Started</option>
            <option>Stitching in Progress</option>
            <option>Ready for Pickup</option>
          </select>
        </div>
        <div class="col-md-4">
          <label class="form-label">Update All To</label>
          <select class="form-select" id="bulkNewStatus">
            <option>Cutting Started</option>
            <option>Stitching in Progress</option>
            <option>Ready for Pickup</option>
            <option>Delivered</option>
          </select>
        </div>
        <div class="col-md-4">
          <button class="wa-update-btn" onclick="bulkUpdate()">
            <i class="fas fa-paper-plane me-2"></i>Bulk Notify All
          </button>
        </div>
      </div>
    </div>
  </div>

  <!-- ORDERS SECTION -->
  <div id="ordersSection" style="display:none">
    <div class="agent-header">
      <h2>All Orders 📦</h2>
      <button class="btn btn-primary-custom" onclick="openNewOrderModal()">
        <i class="fas fa-plus me-2"></i>Add New Order
      </button>
    </div>
    <div class="orders-table-wrap">
      <div class="table-responsive">
        <table class="table table-dark-custom mb-0">
          <thead>
            <tr>
              <th>Order ID</th><th>Customer</th><th>Design</th>
              <th>Mobile</th><th>Measurements</th><th>Amount</th>
              <th>Status</th><th>Date</th><th>Actions</th>
            </tr>
          </thead>
          <tbody id="allOrdersTableBody"></tbody>
        </table>
      </div>
    </div>
  </div>

  <!-- CUSTOMERS SECTION -->
  <div id="customersSection" style="display:none">
    <div class="agent-header">
      <h2>Customers 👥</h2>
    </div>
    <div class="orders-table-wrap">
      <div class="table-responsive">
        <table class="table table-dark-custom mb-0">
          <thead>
            <tr><th>Name</th><th>Mobile</th><th>Total Orders</th><th>Total Spent</th><th>Last Order</th><th>Actions</th></tr>
          </thead>
          <tbody id="customersTableBody"></tbody>
        </table>
      </div>
    </div>
  </div>

  <!-- DESIGNS SECTION -->
  <div id="designsSection" style="display:none">
    <div class="agent-header">
      <h2>Manage Designs 👗</h2>
      <button class="btn btn-primary-custom">
        <i class="fas fa-plus me-2"></i>Add Design
      </button>
    </div>
    <div class="blouse-grid" id="agentDesignGrid" style="grid-template-columns:repeat(auto-fill,minmax(220px,1fr))"></div>
  </div>

</main>

<!-- Order Detail Modal -->
<div class="modal fade" id="orderModal" tabindex="-1">
  <div class="modal-dialog modal-lg modal-dialog-centered">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title" id="modalOrderId">Order #TC-2025-0001</h5>
        <button type="button" class="btn-close-custom" data-bs-dismiss="modal">✕</button>
      </div>
      <div class="modal-body" id="modalBody">
        <!-- Filled by JS -->
      </div>
      <div class="modal-footer">
        <button class="wa-update-btn" onclick="sendFromModal()">
          <i class="fab fa-whatsapp"></i> Send WhatsApp Update
        </button>
        <button data-bs-dismiss="modal" class="btn btn-outline-custom">Close</button>
      </div>
    </div>
  </div>
</div>

<div class="toast-container-custom" id="toastContainer"></div>

<script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.2/js/bootstrap.bundle.min.js"></script>
<script src="js/main.js"></script>
<script src="js/agent.js"></script>
</body>
</html>
