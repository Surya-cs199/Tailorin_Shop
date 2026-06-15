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

String fullName = "";
String email = "";
String mobile = "";
String address = "";

Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

try{

    String customerEmail =
        session.getAttribute("customerEmail").toString();

    con = DBConnection.getConnection();

    ps = con.prepareStatement(
        "SELECT * FROM customers WHERE email=?"
    );

    ps.setString(1, customerEmail);

    rs = ps.executeQuery();

    if(rs.next()){

        fullName =
            rs.getString("full_name");

        email =
            rs.getString("email");

        mobile =
            rs.getString("mobile");

        address =
            rs.getString("address");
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
Edit Profile | TailorCraft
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
    padding:35px;
}

.page-title{
    font-size:2rem;
    font-weight:700;
    margin-bottom:25px;
    text-align:center;
}

.form-label{
    color:#FF6B9D;
    font-weight:600;
}

.form-control{
    background:rgba(255,255,255,0.05);
    border:1px solid rgba(255,255,255,0.1);
    color:white;
    border-radius:12px;
}

.form-control:focus{
    background:rgba(255,255,255,0.08);
    color:white;
    border-color:#FF6B9D;
    box-shadow:none;
}

.form-control[readonly]{
    background:rgba(255,255,255,0.03);
    color:#ccc;
}

.btn-profile{
    background:linear-gradient(
        135deg,
        #FF6B9D,
        #A855F7
    );
    border:none;
    color:white;
    padding:12px 30px;
    border-radius:12px;
    font-weight:600;
}

.btn-profile:hover{
    color:white;
}

</style>

</head>

<body>

<%@include file="customer-dashboard-navbar.jsp" %>

<section class="profile-section">

<div class="container">

    <div class="row justify-content-center">

        <div class="col-lg-8">

            <div class="glass-card">

                <h2 class="page-title">
                    Edit Profile
                </h2>

                <form action="UpdateCustomerProfileServlet"
                      method="post">

                    <div class="mb-3">

                        <label class="form-label">
                            Full Name
                        </label>

                        <input type="text"
                               name="fullName"
                               class="form-control"
                               value="<%=fullName%>"
                               required>

                    </div>

                    <div class="mb-3">

                        <label class="form-label">
                            Email Address
                        </label>

                        <input type="email"
                               class="form-control"
                               value="<%=email%>"
                               readonly>

                    </div>

                    <div class="mb-3">

                        <label class="form-label">
                            Mobile Number
                        </label>

                        <input type="text"
                               name="mobile"
                               class="form-control"
                               value="<%=mobile%>"
                               required>

                    </div>

                    <div class="mb-4">

                        <label class="form-label">
                            Address
                        </label>

                        <textarea name="address"
                                  class="form-control"
                                  rows="4"
                                  required><%=address%></textarea>

                    </div>

                    <div class="text-center">

                        <button type="submit"
                                class="btn-profile">

                            <i class="fas fa-save me-2"></i>
                            Update Profile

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