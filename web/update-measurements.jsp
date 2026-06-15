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

double bust = 0;
double waist = 0;
double shoulder = 0;
double sleeve = 0;
double frontLength = 0;
double backLength = 0;

Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

try{


String customerEmail =
    session.getAttribute("customerEmail").toString();

con = DBConnection.getConnection();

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
Update Measurements | TailorCraft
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

.measurement-section{
    padding-top:120px;
    padding-bottom:60px;
}

.glass-card{
    background:rgba(255,255,255,0.05);
    border:1px solid rgba(255,255,255,0.08);
    backdrop-filter:blur(15px);
    border-radius:25px;
    padding:35px;
}

.page-title{
    text-align:center;
    font-size:2rem;
    font-weight:700;
    margin-bottom:30px;
}

.form-label{
    color:#FF6B9D;
    font-weight:600;
}

.form-control{
    background:rgba(255,255,255,0.05);
    border:1px solid rgba(255,255,255,0.1);
    color:white;
}

.form-control:focus{
    background:rgba(255,255,255,0.08);
    color:white;
    border-color:#FF6B9D;
    box-shadow:none;
}

.btn-save{
    background:linear-gradient(
        135deg,
        #FF6B9D,
        #A855F7
    );
    border:none;
    color:white;
    padding:12px 30px;
    border-radius:12px;
}

.btn-save:hover{
    color:white;
}

</style>

</head>

<body>

<%@include file="customer-dashboard-navbar.jsp" %>

<section class="measurement-section">

<div class="container">

<div class="row justify-content-center">

<div class="col-lg-8">

<div class="glass-card">

<h2 class="page-title">
Update Measurements
</h2>

<form action="UpdateMeasurementsServlet"
      method="post">

<div class="row">

<div class="col-md-6 mb-3">

<label class="form-label">
Bust
</label>

<input type="number"
    step="0.01"
    name="bust"
    class="form-control"
    value="<%=bust%>"
    required>

</div>

<div class="col-md-6 mb-3">

<label class="form-label">
Waist
</label>

<input type="number"
    step="0.01"
    name="waist"
    class="form-control"
    value="<%=waist%>"
    required>

</div>

<div class="col-md-6 mb-3">

<label class="form-label">
Shoulder
</label>

<input type="number"
    step="0.01"
    name="shoulder"
    class="form-control"
    value="<%=shoulder%>"
    required>

</div>

<div class="col-md-6 mb-3">

<label class="form-label">
Sleeve
</label>

<input type="number"
    step="0.01"
    name="sleeve"
    class="form-control"
    value="<%=sleeve%>"
    required>

</div>

<div class="col-md-6 mb-3">

<label class="form-label">
Front Length
</label>

<input type="number"
    step="0.01"
    name="frontLength"
    class="form-control"
    value="<%=frontLength%>"
    required>

</div>

<div class="col-md-6 mb-3">

<label class="form-label">
Back Length
</label>

<input type="number"
    step="0.01"
    name="backLength"
    class="form-control"
    value="<%=backLength%>"
    required>

</div>

</div>

<div class="text-center mt-3">

<button type="submit"
     class="btn-save">

<i class="fas fa-save me-2"></i>
Save Measurements

</button>

<a href="customer-profile.jsp"
class="btn btn-secondary ms-2">

Cancel

</a>

</div>

</form>

</div>

</div>

</div>

</div>

</section>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>

</html>
