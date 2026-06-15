<%@page import="java.sql.*"%>
<%@page import="db.DBConnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
String adminName =
(String)session.getAttribute("adminName");

if(adminName == null){

response.sendRedirect("admin-login.jsp");
return;

}
%>

<!DOCTYPE html>

<html>
<head>
<title>Admin Dashboard</title>

<link rel="stylesheet"
      href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.2/css/bootstrap.min.css"/>

<style>

    body{
        background:#0f172a;
        color:white;
        font-family:'Segoe UI',sans-serif;
    }

    .header{
        background:#1e293b;
        padding:20px;
        display:flex;
        justify-content:space-between;
        align-items:center;
    }

    .header h2{
        margin:0;
    }

    .logout-btn{
        background:#dc3545;
        color:white;
        text-decoration:none;
        padding:10px 20px;
        border-radius:8px;
    }

    .container-box{
        width:95%;
        margin:30px auto;
    }

    .card-box{
        background:#1e293b;
        padding:25px;
        border-radius:15px;
        margin-bottom:25px;
    }

    .form-control{
        margin-bottom:15px;
    }

    .btn-add{
        background:#a855f7;
        color:white;
        border:none;
        padding:12px 25px;
        border-radius:8px;
    }

    table{
        width:100%;
    }

    th{
        background:#334155;
    }

    td,th{
        padding:12px;
        border:1px solid #475569;
    }

</style>
</head>

<body>
    <%
String success = request.getParameter("success");
String error = request.getParameter("error");
%>

<% if(success != null){ %>

<div class="alert alert-success m-3">
    Agent Added Successfully
</div>

<% } %>

<% if(error != null){ %>

<div class="alert alert-danger m-3">
    Failed To Add Agent
</div>

<% } %>

<div class="header">

<div>
    <h2>ThreadCraft Admin Dashboard</h2>
    <p>
        Welcome,
        <%=adminName%>
    </p>
</div>

<div>
    <a href="AdminLogoutServlet"
       class="logout-btn">
        Logout
    </a>
</div>

</div>

<div class="container-box">

<div class="card-box">

    <h3>Add New Agent</h3>

    <form action="AddAgentServlet"
          method="post">

        <input
            type="text"
            name="full_name"
            class="form-control"
            placeholder="Full Name"
            required>

        <input
            type="email"
            name="email"
            class="form-control"
            placeholder="Email"
            required>

        <input
            type="password"
            name="password"
            class="form-control"
            placeholder="Password"
            required>

        <input
            type="text"
            name="mobile"
            class="form-control"
            placeholder="Mobile Number"
            required>

        <button
            type="submit"
            class="btn-add">

            Add Agent

        </button>

    </form>

</div>

<div class="card-box">

    <h3>Agent List</h3>

    <table>

        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Email</th>
            <th>Mobile</th>
        </tr>

        <%

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try{

            con = DBConnection.getConnection();

            ps = con.prepareStatement(
                "SELECT * FROM agents"
            );

            rs = ps.executeQuery();

            while(rs.next()){

        %>

        <tr>

            <td>
                <%=rs.getInt("agent_id")%>
            </td>

            <td>
                <%=rs.getString("full_name")%>
            </td>

            <td>
                <%=rs.getString("email")%>
            </td>

            <td>
                <%=rs.getString("mobile")%>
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

    </table>

</div>

</div>

</body>
</html>
