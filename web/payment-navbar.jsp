<%-- 
    Document   : payment-navbar
    Created on : 06-Jun-2026, 1:37:36 pm
    Author     : ragul
--%>

<%-- 
    Document   : navbar
    Created on : 06-Jun-2026, 1:10:28 pm
    Author     : ragul
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!-- ========== NAVBAR ========== -->
<nav class="navbar navbar-expand-lg fixed-top glass-nav" id="mainNav">
  <div class="container">
    <a class="navbar-brand brand-logo" href="index.html">
      <span class="logo-thread">Thread</span><span class="logo-craft">Craft</span>
      <span class="logo-needle">✂️</span>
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
