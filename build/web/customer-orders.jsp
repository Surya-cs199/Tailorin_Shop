<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@page import="db.DBConnection"%>

<%
String customerName =
(String)session.getAttribute("customerName");

if(customerName == null){

    response.sendRedirect("customer-login.jsp");
    return;
}
%>
<%
int totalOrders = 0;
int activeOrders = 0;
int completedOrders = 0;
int pendingOrders = 0;

Connection statCon = null;
PreparedStatement statPs = null;
ResultSet statRs = null;

try{

    String customerEmail =
        (String)session.getAttribute("customerEmail");

    statCon = DBConnection.getConnection();

    statPs = statCon.prepareStatement(
        "SELECT order_status FROM blouse_orders WHERE customer_email=?"
    );

    statPs.setString(1, customerEmail);

    statRs = statPs.executeQuery();

    while(statRs.next()){

        totalOrders++;

        String status =
            statRs.getString("order_status");

        if(status == null){
            status = "Pending";
        }

        if(status.equalsIgnoreCase("Pending")){
            pendingOrders++;
        }

        if(status.equalsIgnoreCase("Pending")
           || status.equalsIgnoreCase("In Progress")){
            activeOrders++;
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
        if(statRs!=null) statRs.close();
        if(statPs!=null) statPs.close();
        if(statCon!=null) statCon.close();
    }catch(Exception ex){}
}
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>
    My Orders | TailorCraft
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

.orders-section{
    padding-top:120px;
    padding-bottom:60px;
}

.page-card{
    background:rgba(255,255,255,0.05);
    border:1px solid rgba(255,255,255,0.08);
    backdrop-filter:blur(15px);
    border-radius:25px;
    padding:35px;
    margin-bottom:30px;
}

.page-title{
    font-size:2.5rem;
    font-weight:700;
}

.page-subtitle{
    color:rgba(255,255,255,0.7);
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
    margin-bottom:10px;
    color:#FF6B9D;
}

.stats-number{
    font-size:2rem;
    font-weight:bold;
}

.orders-table{
    background:rgba(255,255,255,0.05);
    border-radius:25px;
    padding:25px;
    margin-top:30px;
}

.table{
    color:white;
}

.table thead{
    color:#FF6B9D;
}

.badge-status{
    padding:8px 15px;
    border-radius:20px;
}

</style>

</head>

<body>

<%@include file="customer-dashboard-navbar.jsp" %>

<section class="orders-section">

<div class="container">

    <!-- Header -->

    <div class="page-card">

        <h1 class="page-title">
            My Orders
        </h1>

        <p class="page-subtitle">
            View and track all your tailoring orders.
        </p>

    </div>

    <!-- Statistics -->

<div class="row g-4">

    <div class="col-md-3">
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

    <div class="col-md-3">
        <div class="stats-card">
            <div class="stats-icon">
                <i class="fas fa-scissors"></i>
            </div>
            <div class="stats-number">
                <%=activeOrders%>
            </div>
            <div>Active Orders</div>
        </div>
    </div>

    <div class="col-md-3">
        <div class="stats-card">
            <div class="stats-icon">
                <i class="fas fa-check-circle"></i>
            </div>
            <div class="stats-number">
                <%=completedOrders%>
            </div>
            <div>Completed</div>
        </div>
    </div>

    <div class="col-md-3">
        <div class="stats-card">
            <div class="stats-icon">
                <i class="fas fa-clock"></i>
            </div>
            <div class="stats-number">
                <%=pendingOrders%>
            </div>
            <div>Pending</div>
        </div>
    </div>

</div>

    <!-- Orders Table -->

    <div class="orders-table">

        <h3 class="mb-4">
            Recent Orders
        </h3>

        <table class="table table-hover">

    <thead>
        <tr>
            <th>Order ID</th>
            <th>Design</th>
            <th>Order Date</th>
            <th>Amount</th>
            <th>Status</th>
            <th>Action</th>
        </tr>
    </thead>

    <tbody>

    <%
    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try{

        String customerEmail =
                session.getAttribute("customerEmail").toString();

        con = DBConnection.getConnection();

        ps = con.prepareStatement(
            "SELECT * FROM blouse_orders WHERE customer_email=? ORDER BY order_id DESC"
        );

        ps.setString(1, customerEmail);

        rs = ps.executeQuery();

        while(rs.next()){
    %>

        <tr>

            <td>
                ORD<%=rs.getInt("order_id")%>
            </td>

            <td>
                <%=rs.getString("design_name")%>
            </td>

            <td>
                <%=rs.getTimestamp("order_date")%>
            </td>

            <td>
                ₹<%=rs.getDouble("price")%>
            </td>

            <td>

                <%
                String status =
        rs.getString("order_status");

if(status == null){
    status = "Pending";
}

if(status.equalsIgnoreCase("Pending")){
                %>

                    <span class="badge bg-warning text-dark">
                        Pending
                    </span>

                <%
                }else if(status.equalsIgnoreCase("In Progress")){
                %>

                    <span class="badge bg-primary">
                        In Progress
                    </span>

                <%
                }else if(status.equalsIgnoreCase("Ready")){
                %>

                    <span class="badge bg-success">
                        Ready
                    </span>

                <%
                }else if(status.equalsIgnoreCase("Delivered")){
                %>

                    <span class="badge bg-dark">
                        Delivered
                    </span>

                <%
                }else{
                %>

                    <span class="badge bg-secondary">
                        <%=status%>
                    </span>

                <%
                }
                %>

            </td>

            <td>
                <button class="btn btn-sm btn-outline-light">
                    View
                </button>
            </td>

        </tr>

    <%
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

    </tbody>

</table>
    </div>

</div>

</section>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>