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
double pendingPayment = 0;

Connection statCon = null;
PreparedStatement statPs = null;
ResultSet statRs = null;

try{

    String customerEmail =
            session.getAttribute("customerEmail").toString();

    statCon = DBConnection.getConnection();

    statPs = statCon.prepareStatement(
        "SELECT * FROM blouse_orders WHERE customer_email=?"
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

        if(status.equalsIgnoreCase("Pending")
           || status.equalsIgnoreCase("In Progress")){

            activeOrders++;
        }

        if(status.equalsIgnoreCase("Ready")
           || status.equalsIgnoreCase("Delivered")){

            completedOrders++;
        }

        if(!status.equalsIgnoreCase("Delivered")){

            pendingPayment +=
                statRs.getDouble("price");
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
        Customer Dashboard | TailorCraft
    </title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@600;700;800&display=swap"
          rel="stylesheet">

    <link rel="stylesheet"
          href="css/style.css">

    <style>

        body{
            background:#0b0620;
            color:white;
        }

        .dashboard-section{
            padding-top:120px;
            padding-bottom:60px;
        }

        .welcome-card{
            background:rgba(255,255,255,0.05);
            border:1px solid rgba(255,255,255,0.08);
            backdrop-filter:blur(15px);
            border-radius:25px;
            padding:40px;
            margin-bottom:35px;
        }

        .welcome-title{
            font-family:'Playfair Display', serif;
            font-size:3rem;
            font-weight:700;
        }

        .welcome-subtitle{
            color:rgba(255,255,255,0.7);
        }

        .stats-card{
            background:rgba(255,255,255,0.05);
            border:1px solid rgba(255,255,255,0.08);
            border-radius:20px;
            padding:25px;
            text-align:center;
            height:100%;
            transition:.3s;
        }

        .stats-card:hover{
            transform:translateY(-5px);
        }

        .stats-icon{
            font-size:2rem;
            margin-bottom:10px;
            color:#FF6B9D;
        }

        .stats-number{
            font-size:2rem;
            font-weight:700;
        }

        .section-card{
            background:rgba(255,255,255,0.05);
            border:1px solid rgba(255,255,255,0.08);
            border-radius:25px;
            padding:30px;
            margin-top:30px;
        }

        .table{
            color:white;
        }

        .quick-btn{
            width:100%;
            padding:15px;
            border:none;
            border-radius:15px;
            margin-bottom:15px;
            background:linear-gradient(
                    135deg,
                    #FF6B9D,
                    #A855F7
            );
            color:white;
            font-weight:600;
            text-decoration:none;
            display:block;
            text-align:center;
        }

        .profile-item{
            margin-bottom:12px;
        }

    </style>

</head>

<body>

<%@include file="customer-dashboard-navbar.jsp" %>

<section class="dashboard-section">

    <div class="container">

        <!-- Welcome -->

        <div class="welcome-card">

            <h1 class="welcome-title">
                Welcome,
                <%=customerName%> 👋
            </h1>

            <p class="welcome-subtitle">
                Manage your tailoring orders and track progress in real time.
            </p>

        </div>

        <!-- Statistics -->

        <!-- Statistics -->

<div class="row g-4">

    <!-- Total Orders -->
    <div class="col-md-3">
        <div class="stats-card">

            <div class="stats-icon">
                <i class="fas fa-shopping-bag"></i>
            </div>

            <div class="stats-number">
                <%=totalOrders%>
            </div>

            <div>Total Orders</div>

        </div>
    </div>

    <!-- Active Orders -->
    <div class="col-md-3">
        <div class="stats-card">

            <div class="stats-icon">
                <i class="fas fa-clock"></i>
            </div>

            <div class="stats-number">
                <%=activeOrders%>
            </div>

            <div>Active Orders</div>

        </div>
    </div>

    <!-- Completed Orders -->
    <div class="col-md-3">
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

    <!-- Pending Payment -->
    <div class="col-md-3">
        <div class="stats-card">

            <div class="stats-icon">
                <i class="fas fa-wallet"></i>
            </div>

            <div class="stats-number">
                ₹<%=String.format("%.2f", pendingPayment)%>
            </div>

            <div>Pending Payment</div>

        </div>
    </div>

</div>
        <!-- Quick Actions -->

        <div class="section-card">

            <h3 class="mb-4">
                Quick Actions
            </h3>

            <div class="row">

                <div class="col-md-3">
                    <a href="designer-blouse.jsp"
                       class="quick-btn">
                        Browse Designs
                    </a>
                </div>

                <div class="col-md-3">
                    <a href="customer.jsp"
                       class="quick-btn">
                        New Order
                    </a>
                </div>

                <div class="col-md-3">
                    <a href="payment.jsp"
                       class="quick-btn">
                        Payment
                    </a>
                </div>

                <div class="col-md-3">
                    <a href="customer-orders.jsp"
   class="quick-btn">
    Track Orders
</a>
                </div>

            </div>

        </div>

        <!-- Recent Orders -->

        <!-- Recent Orders -->

<div class="section-card">

    <h3 class="mb-4">
        Recent Orders
    </h3>

    <table class="table">

        <thead>

        <tr>
            <th>Order ID</th>
            <th>Design</th>
            <th>Status</th>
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
                "SELECT * FROM blouse_orders WHERE customer_email=? ORDER BY order_id DESC LIMIT 5"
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
                }else{
                %>

                    <span class="badge bg-secondary">
                        <%=status%>
                    </span>

                <%
                }
                %>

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

        <!-- Profile -->

        <div class="section-card">

            <h3 class="mb-4">
                Profile Information
            </h3>

            <div class="profile-item">
                <strong>Name :</strong>
                <%=customerName%>
            </div>

            <div class="profile-item">
                <strong>Email :</strong>
                <%=session.getAttribute("customerEmail")%>
            </div>

        </div>

    </div>

</section>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>