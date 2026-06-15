<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
String customerName =
(String)session.getAttribute("customerName");

if(customerName == null){
    response.sendRedirect("customer-login.jsp");
    return;
}
%>
<%@page import="java.sql.*"%>
<%@page import="db.DBConnection"%>

<%
String fullName = "";
String email = "";
String mobile = "";
String address = "";

double bust = 0;
double waist = 0;
double shoulder = 0;
double sleeve = 0;
double frontLength = 0;
double backLength = 0;

int totalOrders = 0;
int completedOrders = 0;
int pendingOrders = 0;

Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

try{

    String customerEmail =
        session.getAttribute("customerEmail").toString();

    con = DBConnection.getConnection();

    // Customer Information

    ps = con.prepareStatement(
        "SELECT * FROM customers WHERE email=?"
    );

    ps.setString(1, customerEmail);

    rs = ps.executeQuery();

    if(rs.next()){

        fullName = rs.getString("full_name");
        email = rs.getString("email");
        mobile = rs.getString("mobile");
        address = rs.getString("address");
    }

    rs.close();
    ps.close();

    // Customer Measurements

    ps = con.prepareStatement(
        "SELECT * FROM customer_measurements WHERE customer_email=?"
    );

    ps.setString(1, customerEmail);

    rs = ps.executeQuery();

    if(rs.next()){

        bust = rs.getDouble("bust");
        waist = rs.getDouble("waist");
        shoulder = rs.getDouble("shoulder");
        sleeve = rs.getDouble("sleeve");
        frontLength = rs.getDouble("front_length");
        backLength = rs.getDouble("back_length");
    }

    rs.close();
    ps.close();

    // Statistics

    ps = con.prepareStatement(
        "SELECT order_status FROM blouse_orders WHERE customer_email=?"
    );

    ps.setString(1, customerEmail);

    rs = ps.executeQuery();

    while(rs.next()){

        totalOrders++;

        String status =
            rs.getString("order_status");

        if(status == null){
            status = "Pending";
        }

        if(status.equalsIgnoreCase("Pending")
           || status.equalsIgnoreCase("In Progress")){

            pendingOrders++;
        }

        if(status.equalsIgnoreCase("Ready")
           || status.equalsIgnoreCase("Delivered")){

            completedOrders++;
        }
    }

}catch(Exception e){

    e.printStackTrace();

}finally{

    try{
        if(rs!=null) rs.close();
        if(ps!=null) ps.close();
        if(con!=null) con.close();
    }catch(Exception ex){}
}
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>
Customer Profile | TailorCraft
</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

<link rel="stylesheet"
      href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

<link rel="stylesheet"
      href="css/style.css">

<style>

body{
    background:#0b0620;
    color:white;
}

.profile-section{
    padding-top:120px;
    padding-bottom:60px;
}

.glass-card{
    background:rgba(255,255,255,0.05);
    border:1px solid rgba(255,255,255,0.08);
    backdrop-filter:blur(15px);
    border-radius:25px;
    padding:30px;
    margin-bottom:25px;
}

.profile-avatar{
    width:120px;
    height:120px;
    border-radius:50%;
    background:linear-gradient(135deg,#FF6B9D,#A855F7);
    display:flex;
    align-items:center;
    justify-content:center;
    font-size:3rem;
    margin:auto;
    color:white;
}

.profile-name{
    font-size:2rem;
    font-weight:700;
    margin-top:20px;
}

.profile-email{
    color:rgba(255,255,255,0.7);
}

.info-label{
    color:#FF6B9D;
    font-weight:600;
}

.info-value{
    color:white;
    margin-bottom:15px;
}

.stats-card{
    background:rgba(255,255,255,0.05);
    border-radius:20px;
    padding:25px;
    text-align:center;
    height:100%;
}

.stats-icon{
    font-size:2rem;
    color:#FF6B9D;
    margin-bottom:10px;
}

.stats-number{
    font-size:2rem;
    font-weight:bold;
}

.btn-profile{
    background:linear-gradient(135deg,#FF6B9D,#A855F7);
    border:none;
    color:white;
    padding:12px 25px;
    border-radius:12px;
}

</style>

</head>

<body>

<%@include file="customer-dashboard-navbar.jsp" %>

<section class="profile-section">

<div class="container">

<div class="row">

<div class="col-lg-4">

<div class="glass-card text-center">

<div class="profile-avatar">
<i class="fas fa-user"></i>
</div>

<h3 class="profile-name">
<%=fullName%>
</h3>

<p class="profile-email">
<%=email%>
</p>
<a href="edit-profile.jsp"
   class="btn-profile mt-3 text-decoration-none d-inline-block text-white">
   <i class="fas fa-pen me-2"></i>
   Edit Profile
</a>
</div>

</div>

<div class="col-lg-8">

<div class="glass-card">

<h3 class="mb-4">
Personal Information
</h3>

<div class="row">

<div class="col-md-6">
<div class="info-label">Full Name</div>
<div class="info-value"><%=fullName%></div>
</div>

<div class="col-md-6">
<div class="info-label">Email</div>
<div class="info-value">
<%=email%>
</div>
</div>

<div class="col-md-6">
<div class="info-label">Phone</div>
<div class="info-value">
<%=mobile%>
</div>
</div>

<div class="col-md-6">
<div class="info-label">Address</div>
<div class="info-value">
<%=address%>
</div>
</div>

</div>

</div>

<div class="glass-card">

<h3 class="mb-4">
Measurement Details
</h3>

<div class="row">

    <div class="col-md-3">
        <div class="info-label">Bust</div>
        <div class="info-value"><%=bust%></div>
    </div>

    <div class="col-md-3">
        <div class="info-label">Waist</div>
        <div class="info-value"><%=waist%></div>
    </div>

    <div class="col-md-3">
        <div class="info-label">Shoulder</div>
        <div class="info-value"><%=shoulder%></div>
    </div>

    <div class="col-md-3">
        <div class="info-label">Sleeve</div>
        <div class="info-value"><%=sleeve%></div>
    </div>

    <div class="col-md-3">
        <div class="info-label">Front Length</div>
        <div class="info-value"><%=frontLength%></div>
    </div>

    <div class="col-md-3">
        <div class="info-label">Back Length</div>
        <div class="info-value"><%=backLength%></div>
    </div>

</div>
<a href="update-measurements.jsp"
   class="btn-profile mt-3 text-decoration-none d-inline-block text-white">
   <i class="fas fa-ruler me-2"></i>
   Update Measurements
</a>

</div>

</div>

</div>

<div class="row mt-4">

<div class="col-md-4">

<div class="stats-card">

<div class="stats-icon">
<i class="fas fa-box"></i>
</div>

<div class="stats-number">
<%=totalOrders%>
</div>

<div>Total Orders</div>

</div>

</div>

<div class="col-md-4">

<div class="stats-card">

<div class="stats-icon">
<i class="fas fa-check-circle"></i>
</div>

<div class="stats-number">
<%=completedOrders%>
</div>

<div>Completed Orders</div>

</div>

</div>

<div class="col-md-4">

<div class="stats-card">

<div class="stats-icon">
<i class="fas fa-clock"></i>
</div>

<div class="stats-number">
<%=pendingOrders%>
</div>

<div>Pending Orders</div>

</div>

</div>

</div>

</div>

</section>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>